# Срез S1 — Сводка переноса на финальном тесте (2026-12-07)

- **S1.1** · текст сдачи · абзац «Сводка переноса на финальном тесте» (modified) — правило, где на финальном тесте стоит сводка «Что переносить» и где её нет. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):411-423
- **S1.2** · текст сдачи · состав сводки (modified) — стороны, процедуры, формы, макеты, объекты и пункт удаления в том же абзаце. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):419-423
- **S1.3** · текст сдачи · оговорки потолка (modified) — финальный тест не требует короткую карту и не печатает два списка. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):132-132
- **S1.4** · бюджет чата · подраздел сводки (modified) — сводка финального теста печатается целиком. [`.cursor/rules/chat-output-budget-full.mdc`](.cursor/rules/chat-output-budget-full.mdc):65-67
- **S1.5** · бюджет чата · исключения сдачи (modified) — ни одно место не требует карту из пяти пунктов на финальном тесте. [`.cursor/rules/chat-output-budget-full.mdc`](.cursor/rules/chat-output-budget-full.mdc):36-59
- **S1.6** · скилл реализации · строки карты (modified) — в карту среза входят форма, макет, объект, блок модуля и настройка в базе. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):343-355
- **S1.7** · скилл реализации · место сводки (modified) — на финальном тесте сводка стоит вместо карты до пяти пунктов. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):369-371
- **S1.8** · скилл реализации · состав карточки (modified) — финальная карточка без карты и промежуточная без сводки не собираются заново. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):235-235
- **S1.9** · правило срезов · конечная карточка пакета (modified) — пакетный финал ссылается на ту же сводку. [`.cursor/rules/vertical-slices.mdc`](.cursor/rules/vertical-slices.mdc):195-195
- **S1.10** · опорное решение · пункт 6 (modified) — сводка финального теста выходит за потолок короткой сдачи. [`openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md`](openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md):26-26
- **S1.12** · сверка символов · действие «удалено» (modified) — отсутствие заголовка закрывает задачу удаления. [`.cursor/rules/code-truth-gate.mdc`](.cursor/rules/code-truth-gate.mdc):35-44
- **S1.11** · сверка текстов (modified) — полное правило сводки осталось в одном абзаце текста сдачи.

Кода модулей в срезе нет. Секция охвата разбора не заводится.

# Срез S2 — Правки перед выкладкой попадают в сводку (2026-12-07)

- **S2.1** · шаг устранения · запись в карту (modified) — правка дописывается блоком с датой в конец карты, не обходом файлов. [`.cursor/skills/review/SKILL.md`](.cursor/skills/review/SKILL.md):632-640
- **S2.2** · итог шага · список в чате и в отчёте (modified) — тот же список печатается целиком, файл сдачи финального теста не переписывается. [`.cursor/skills/review/SKILL.md`](.cursor/skills/review/SKILL.md):646-658
- **S2.3** · текст сдачи · пункт 12 абзаца сводки (modified) — хозяин правила называет итог шага после финального теста. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):424-424
- **S2.4** · бюджет чата · исключение итога шага (modified) — список не входит в одну строку и в потолок семи пунктов. [`.cursor/rules/chat-output-budget-full.mdc`](.cursor/rules/chat-output-budget-full.mdc):69-69 и [`.cursor/rules/chat-output-budget.mdc`](.cursor/rules/chat-output-budget.mdc):14-14
- **S2.5** · опорное решение · пункт 6 (modified) — итог шага выходит за потолок короткой сдачи так же, как сводка финального теста. [`openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md`](openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md):26-26
- **S2.6** · сверка потолков (modified) — длина не заменяет список строкой с путём и не уводит его в отчёт. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):132-132

Кода модулей в срезе нет. Секция охвата разбора не заводится.

# Срез S3 — Нарезка при создании заявки без вопроса (2026-12-07)

- **S3.1** · шаг нарезки · перечень без вопроса (modified) — перечень срезов показывается, вопроса нет, ход идёт к списку задач. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):384-393
- **S3.2** · негодная нарезка · одна пересборка и остановка сообщением (modified) — три кнопки не предлагаются. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):394-400
- **S3.2** · правило требований · остановка сообщением (modified) — опора на кнопку принятия нарезки снята, правило нарезки не скопировано. [`.cursor/rules/openspec-specs-gate.mdc`](.cursor/rules/openspec-specs-gate.mdc):58-58

Кода модулей в срезе нет. Секция охвата разбора не заводится.

# Срез S4 — Карточка в сообщении с кнопками (2026-12-07)

- **S4.1** · скилл реализации · повторный запуск (modified) — повторный запуск печатает ту же карточку и затем форму, карту и файл сдачи не пишет. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):164-164
- **S4.2** · текст сдачи · заголовок набора ответов (modified) — заголовок формы равен фразе места, она первая строка сообщения. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):428-428
- **S4.3** · правило срезов · повтор перед формой (modified) — повторный запуск печатает ту же карточку перед формой, файл сдачи её не заменяет. [`.cursor/rules/vertical-slices.mdc`](.cursor/rules/vertical-slices.mdc):182-202
- **S4.4** · бюджет чата · повтор как та же сдача (modified) — карточку с шагами не сжимают в одну строку и не принимают за снимок. [`.cursor/rules/chat-output-budget.mdc`](.cursor/rules/chat-output-budget.mdc):14-14 и [`.cursor/rules/chat-output-budget-full.mdc`](.cursor/rules/chat-output-budget-full.mdc):36-71
- **S4.5** · сверка прежних фраз сдачи (modified) — основной тест, тесты ещё не принятых срезов, пустой блок и полный перечень в файле сдачи на месте. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):409-409

Кода модулей в срезе нет. Секция охвата разбора не заводится.
