# Срез S1 — Разбор подсказывает серию (2026-12-23)

- **S1.1** · навык разбора · блок «Подсказка серии» (modified) — по тексту задачи и после исследования разбор подсказывает серию, даже если серию явно не просят. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):90-102
- **S1.1** · профиль вопроса · блок «Постановка фичи» (modified) — перед перенаправлением на создание заявки проверяются те же признаки подсказки серии. [`.cursor/skills/openspec-explore/profiles/question.md`](.cursor/skills/openspec-explore/profiles/question.md):36-36
- **S1.2** · навык разбора · блок «Подсказка серии» и абзац «Карта серии» (modified) — подсказка папку не пишет, запись остаётся отдельным подтверждением. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):19-19
- **S1.2** · навык разбора · блок «Подсказка серии» (modified) — согласие на подсказку считается просьбой завести серию; одно «да» папку не создаёт. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):104-108
- **S1.3** · навык разбора · блок «Подсказка серии» (modified) — отказ от серии и работа из одной заявки оставляют постановку одной заявки. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):110-112
- **S1.4** · навык разбора · блок «Бриф узла серии» (modified) — исследование по ссылке на серию и номер читает бриф и на этом заходе серию не подсказывает. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):60-60

# Срез S2 — Проверка узла не пускает раньше времени (2026-12-23)

- **S2.1** · навык проверки · блок «Узел серии» (modified) — прямая проверка ищет текущее имя папки во всех сериях и при одном совпадении читает очередь, решения и зависимости. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):70-80
- **S2.2** · навык проверки · блок «Узел серии» (modified) — заявка вне серии и проект без папок серий проверяются как сейчас. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):76-76
- **S2.3** · навык проверки · блок «Узел серии» (modified) — повтор имени называет узлы, серии и номера, серию не спрашивает и разработку не разрешает. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):78-78
- **S2.4** · навык проверки · блок «Узел серии» (modified) — статусы считаются тем же правилом, что просмотр без имени. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):82-82
- **S2.5** · навык проверки · блок «Узел серии» (modified) — проверка учитывает номер, цель, зависимости, статусы связанных узлов и расхождения карты без правки файла. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):84-84
- **S2.6** · навык проверки · блок «Узел серии» (modified) — пока шаг нельзя начинать, разработка не разрешается. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):86-88
- **S2.7** · шаблон первой строки · абзац ожидания шага (modified) — первая строка называет шаг, которого ждут, и разработку не предлагает. [`.cursor/skills/openspec-verify-change/templates/verdict-card.md`](.cursor/skills/openspec-verify-change/templates/verdict-card.md):21-21
- **S2.7** · шаблон чата · абзац совпадения узлов (modified) — тихий повтор при запрете серии разработку не предлагает. [`.cursor/skills/openspec-verify-change/templates/chat-summary.md`](.cursor/skills/openspec-verify-change/templates/chat-summary.md):27-27
- **S2.7** · шаблон чата · вариант ответа (modified) — при одном совпадении видны карта, статусы и связанные узлы. [`.cursor/skills/openspec-verify-change/templates/chat-summary.md`](.cursor/skills/openspec-verify-change/templates/chat-summary.md):68-68
- **S2.7** · шаблон резюме · первая строка (modified) — ожидание шага и повтор имени меняют первую строку резюме. [`.cursor/skills/openspec-verify-change/templates/executive-summary.md`](.cursor/skills/openspec-verify-change/templates/executive-summary.md):23-25
- **S2.7** · правило ответа проверки · таблица следующего шага (modified) — ожидание шага и повтор имени не предлагают разработку. [`.cursor/rules/verify-user-communication.mdc`](.cursor/rules/verify-user-communication.mdc):30-31
- **S2.7** · стиль ответа проверки · строка verify (modified) — место шага и запрет старта видны в итоге проверки. [`.cursor/docs/opsx-output-style.md`](.cursor/docs/opsx-output-style.md):168-168
- **S2.8** · навык проверки · блок «Узел серии» (modified) — карта серии не входит в узлы обязательства, отпечаток сверяется до тихого повтора. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):90-96
- **S2.8** · шапка отчёта · поле отпечатка серии (modified) — в снимке хранится отпечаток серии отдельно от узлов обязательства. [`.cursor/skills/openspec-verify-change/templates/report-header.md`](.cursor/skills/openspec-verify-change/templates/report-header.md):56-57
- **S2.8** · навык проверки · тихий повтор (modified) — отпечаток серии сверяется до тихого повтора, пока есть открытая рабочая задача. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):224-224
- **S2.10** · навык проверки · блок «Узел серии» и таблица глубины (modified) — запрет серии не снимается исходом «проверка не требуется» и согласием на риск. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):98-98
- **S2.10** · навык проверки · ввод таблицы глубины (modified) — запрет серии читается раньше класса замены значения. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):115-115
- **S2.10** · навык проверки · строка замены значения (modified) — короткий проход у заявки-узла дополнительно сверяет серию. [`.cursor/skills/openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):126-126

# Срез S3 — Одно имя — одна серия (2026-12-23)

- **S3.1** · навык разбора · блок «Карта серии: узлы и брифы» (modified) — одно текущее имя принадлежит одному узлу во всех сериях; занятое имя не записывают и предлагают другое свободное. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):357-359
- **S3.1** · навык разбора · блок «Бриф узла серии» (modified) — исследование шага читает имя папки из очереди и называет его в команде создания. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):60-60
- **S3.2** · навык создания · поиск имени до каталога (modified) — имя ищут до создания каталога; занятое чужое имя не записывают; повтор больше чем у одного узла каталог не создаёт. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):173-183
- **S3.2** · навык создания · обновление имени узла (modified) — имя обновляют, только пока оно свободно во всех сериях. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):200-200
