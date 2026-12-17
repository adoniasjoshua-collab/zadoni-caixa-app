# CLAUDE.md — Zadoni Caixa

Siga este arquivo em todas as tarefas deste projeto.

## Projeto

- **Zadoni Caixa**: controle financeiro da **Zadoni Presentes** (floricultura e cestas, Canaã dos Carajás-PA).
- Dono: **Adonias**. Sócia: **Zaine**.

## Stack

- **Supabase**: Postgres, Auth, Edge Functions (Deno), pg_cron.
- **Telegram Bot API**: canal principal com o usuário.
- **API do Claude**: modelo `claude-haiku-5-5`.
- **Painel**: React + Vite.
- **Não usar Make** (nem outras plataformas de automação no lugar do Supabase).

## Fuso horário

- Fuso do negócio: **America/Belem (UTC-3)**, sem horário de verão.
- **pg_cron roda em UTC.** Converta sempre: horário de Belém + 3h = UTC.
  Ex.: 08:00 em Belém → `0 11 * * *` no cron.
- Datas de "hoje", fechamento do dia e relatórios devem ser calculadas em America/Belem, não em UTC.

## Banco de dados

- Tabelas: `pedidos`, `movimentos`, `rascunhos`, `telegram_autorizados`, `usuarios_autorizados`.
- View: `resumo_diario`.
- **RLS sempre ligado** em todas as tabelas, inclusive nas novas.

## Regras obrigatórias

1. **Nunca gravar sem confirmação do usuário.** Dados interpretados (ex.: mensagem do Telegram) vão para `rascunhos`; só viram `pedidos`/`movimentos` depois que o usuário confirmar.
2. **RLS sempre ligado.** Nenhuma tabela sem RLS e sem policy.
3. **Segredos só em variáveis de ambiente ou Supabase secrets.** Nenhum token, chave ou senha no código, em exemplos commitados ou no git. Manter `.env` no `.gitignore`.
4. **Mensagens ao usuário em português do Brasil, curtas.**
5. **Não fazer deploy nem publicar nada sem aprovação explícita do Adonias** (Edge Functions, migrações no banco remoto, webhook do Telegram, painel, etc.).
6. **Não usar Make.**

## Forma de trabalhar

- **Antes de cada etapa**: listar o que vai mudar (arquivos, tabelas, policies, funções, cron) e **esperar aprovação**.
- **Ao terminar cada etapa**: dizer **como testar** (passos concretos e o resultado esperado).
