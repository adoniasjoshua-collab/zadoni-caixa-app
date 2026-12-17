-- Ajustes apontados pelo verificador de segurança do Supabase.

-- 1) rls_auto_enable() é criada pelo Supabase quando a opção de RLS automático
--    está ligada no projeto. Ninguém de fora precisa executá-la.
--    O bloco só roda se a função existir (no banco local ela pode não existir).
do $$
begin
  if to_regprocedure('public.rls_auto_enable()') is not null then
    revoke execute on function public.rls_auto_enable() from public, anon, authenticated;
  end if;
end $$;

-- 2) Desempenho do RLS: (select auth.uid()) é avaliado uma vez por consulta,
--    e não uma vez por linha.
alter policy "autorizado vê o próprio cadastro" on usuarios_autorizados
  using (user_id = (select auth.uid()));

alter policy "painel lê pedidos" on pedidos
  using (exists (select 1 from usuarios_autorizados u where u.user_id = (select auth.uid())));

alter policy "painel lê movimentos" on movimentos
  using (exists (select 1 from usuarios_autorizados u where u.user_id = (select auth.uid())));
