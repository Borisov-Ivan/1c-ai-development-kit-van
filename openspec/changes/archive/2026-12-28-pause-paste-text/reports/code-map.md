# Карта правок — pause-paste-text

# Срез S1 — Полный текст для вставки на паузе ручной правки (2026-12-28)

- **S1.1** · каркас файла паузы · шаги схемы и полный текст (modified) — в разделе «Что создать в Конфигураторе» запрос заменяют целиком. [`.cursor/skills/openspec-apply-change/templates/pause-wait-file.md`](.cursor/skills/openspec-apply-change/templates/pause-wait-file.md)
- **S1.2** · каркас файла паузы · длина, один блок и отсутствие текста (modified) — файл не режет запрос и не выдумывает его. [`.cursor/skills/openspec-apply-change/templates/pause-wait-file.md`](.cursor/skills/openspec-apply-change/templates/pause-wait-file.md)
- **S1.3** · карточка чата паузы · слот полного текста (modified) — из чата копируют тот же запрос, что из файла. [`.cursor/skills/openspec-apply-change/templates/pause-wait-chat.md`](.cursor/skills/openspec-apply-change/templates/pause-wait-chat.md)
- **S1.4** · бюджет чата · полный текст вне потолка (modified) — запрос не сжимают до обрывка. [`.cursor/rules/chat-output-budget-full.mdc`](.cursor/rules/chat-output-budget-full.mdc)
- **S1.5** · краткий бюджет чата · строка паузы (modified) — в чате список и полный текст. [`.cursor/rules/chat-output-budget.mdc`](.cursor/rules/chat-output-budget.mdc)
- **S1.6** · стиль вывода · строка паузы, эталон и слот файла (modified) — стиль требует полный текст в чате и шаги схемы в файле. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md)
- **S1.7** · навык выполнения · сборка паузы (modified) — чат и файл кладут полный текст, ручная схема без просьбы не меняется. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md)
- **S1.8** · инструкция ручной правки · образец схемы (modified) — названы открытие владельца, схемы и запроса набора. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc)
- **S1.9** · стоп создания объектов · правка текста схемы (modified) — в чате фраза и полный блок, создание объекта остаётся стопом. [`.cursor/rules/1c-no-metadata-creation.mdc`](.cursor/rules/1c-no-metadata-creation.mdc)
- **S1.10** · граница чата и файла · уточнение (modified) — полный текст редактора на паузе в чат допускается, таблицы нет. [`openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md`](openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md)
- **S1.11** · приёмка изолированного чата · строка E4 (modified) — при правке запроса в первом сообщении есть полный блок. [`.cursor/docs/ux-acceptance-isolated-chat.md`](.cursor/docs/ux-acceptance-isolated-chat.md)
- **S1.12** · словарь чата · строка паузы (modified) — полный текст в том же сообщении не считается провалом короткого чата. [`.cursor/docs/chat-lexicon.md`](.cursor/docs/chat-lexicon.md)
- **S1.13** · сверка текстов · правила паузы (modified) — оба канала несут фразу и полный текст, регрессии паузы держатся.
