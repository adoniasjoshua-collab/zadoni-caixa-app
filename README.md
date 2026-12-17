# Zadoni Caixa

Controle financeiro da Zadoni Presentes (floricultura e cestas, Canaã dos Carajás-PA).

Stack: Supabase (Postgres, Auth, Edge Functions, pg_cron), bot do Telegram, API do Claude e painel em React + Vite.

## Estrutura

```
supabase/
  config.toml                 configuração do Supabase local
  migrations/                 migrações SQL do banco
  functions/
    telegram-webhook/         Edge Function que recebe mensagens do bot
    resumo-diario/            Edge Function do resumo diário
web/                          painel (React + Vite)
.env.example                  variáveis necessárias, sem valores
```

## Configuração

1. Copie `.env.example` para `.env` e preencha os valores. O `.env` não vai para o git.
2. Conecte o projeto ao Supabase:

```bash
supabase login
supabase link --project-ref <ID_DO_PROJETO>
```

O `<ID_DO_PROJETO>` aparece na URL do painel do Supabase: `https://supabase.com/dashboard/project/<ID_DO_PROJETO>`.

## Banco de dados

Aplicar as migrações no projeto remoto:

```bash
supabase db push
```

Só rode `db push` depois de revisar as migrações. Ele altera o banco de produção.

## Painel

```bash
cd web
npm install
npm run dev
```
