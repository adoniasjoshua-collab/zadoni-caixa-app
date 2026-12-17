create type tipo_mov as enum ('entrada', 'saida');
create type pf_pj as enum ('PF', 'PJ');
create type status_entrega as enum ('aguardando_sinal','em_producao','pronto','entregue','cancelado');

create table pedidos (
  id bigint generated always as identity primary key,
  criado_em timestamptz not null default now(),
  data date not null default (now() at time zone 'America/Belem')::date,
  cliente text not null,
  telefone text,
  origem text,
  produto text not null,
  valor numeric(10,2) not null check (valor >= 0),
  pago numeric(10,2) not null default 0,
  custo numeric(10,2) not null default 0,
  status_entrega status_entrega not null default 'aguardando_sinal',
  data_entrega timestamptz,
  lancado_por text,
  observacao text
);

create table movimentos (
  id bigint generated always as identity primary key,
  criado_em timestamptz not null default now(),
  data date not null default (now() at time zone 'America/Belem')::date,
  tipo tipo_mov not null,
  valor numeric(10,2) not null check (valor > 0),
  forma text,
  pf_pj pf_pj not null,
  categoria text not null,
  descricao text,
  pedido_id bigint references pedidos(id),
  lancado_por text,
  fonte text not null default 'telegram'
);

create table telegram_autorizados (
  chat_id bigint primary key,
  nome text not null
);

create table rascunhos (
  chat_id bigint primary key,
  dados jsonb not null,
  criado_em timestamptz not null default now()
);

create table usuarios_autorizados (
  user_id uuid primary key references auth.users(id) on delete cascade
);

alter table pedidos enable row level security;
alter table movimentos enable row level security;
alter table telegram_autorizados enable row level security;
alter table rascunhos enable row level security;
alter table usuarios_autorizados enable row level security;

create policy "autorizado vê o próprio cadastro" on usuarios_autorizados for select to authenticated
  using (user_id = auth.uid());
create policy "painel lê pedidos" on pedidos for select to authenticated
  using (exists (select 1 from usuarios_autorizados u where u.user_id = auth.uid()));
create policy "painel lê movimentos" on movimentos for select to authenticated
  using (exists (select 1 from usuarios_autorizados u where u.user_id = auth.uid()));

create view resumo_diario with (security_invoker = true) as
select data,
  sum(case when tipo = 'entrada' then valor else 0 end) as entradas,
  sum(case when tipo = 'saida' then valor else 0 end) as saidas,
  sum(case when tipo = 'entrada' then valor else -valor end) as saldo
from movimentos
group by data;
