-- Placeholders: troque pelos chat_id reais do Telegram.
insert into telegram_autorizados (chat_id, nome) values
  (111111111, 'Adonias'),
  (222222222, 'Zaine')
on conflict (chat_id) do nothing;
