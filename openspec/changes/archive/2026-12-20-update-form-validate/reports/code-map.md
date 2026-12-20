# Срез S1 — Проверка выгруженной формы ловит ошибки (2026-12-20)

- **S1.1** · навык проверки формы · скрипт `form-validate.ps1` (modified) — скрипт заменён копией эталона v1.45, чтобы проверка запускалась в Windows PowerShell 5.1 и ловила ошибки имён, типов, расширения и модуля. [`.cursor/skills/1c-forms/validate/scripts/form-validate.ps1`](../../../../.cursor/skills/1c-forms/validate/scripts/form-validate.ps1):1-2
- **S1.2** · навык проверки формы · сверка копии (modified) — копия совпала с эталоном по SHA-256, размеру и метке кодировки. [`.cursor/skills/1c-forms/validate/scripts/form-validate.ps1`](../../../../.cursor/skills/1c-forms/validate/scripts/form-validate.ps1):1-2
- **S1.3** · навык проверки формы · уведомление о лицензии (created) — рядом с копией лежит источник и полный текст MIT. [`.cursor/skills/1c-forms/validate/NOTICE.md`](../../../../.cursor/skills/1c-forms/validate/NOTICE.md):1-43
- **S1.4** · навык проверки формы · текст навыка (modified) — навык описывает вызов, параметры, краткий успех по умолчанию и полный список проверок эталона. [`.cursor/skills/1c-forms/validate/SKILL.md`](../../../../.cursor/skills/1c-forms/validate/SKILL.md):79-88
- **S1.5** · навык проверки формы · когда вызывать и что делать при ошибках (modified) — проверка идёт после выгрузки и после автоматической правки; навык не обещает ручную правку `Form.xml`. [`.cursor/skills/1c-forms/validate/SKILL.md`](../../../../.cursor/skills/1c-forms/validate/SKILL.md):91-101
- **S1.6** · навык проверки формы · сверка навыка со скриптом (modified) — пустое действие команды остаётся предупреждением, навык не обещает старый подробный вывод. [`.cursor/skills/1c-forms/validate/scripts/form-validate.ps1`](../../../../.cursor/skills/1c-forms/validate/scripts/form-validate.ps1):831

Кода модулей 1С в срезе нет.

# Срез S2 — Явная просьба меняет поставку формы и сразу правит файл (2026-12-20)

- **S2.1–S2.2** · навык правки формы · скрипт `form-edit.ps1` (modified) — копия эталона v1.60 совпала по SHA-256, размеру и метке кодировки. [`.cursor/skills/1c-forms/edit/scripts/form-edit.ps1`](../../../../.cursor/skills/1c-forms/edit/scripts/form-edit.ps1):1-2
- **S2.3** · навык правки формы · сверка вызова (modified) — вызов `-FormPath` / `-JsonPath`, помощник `DevEnv.ps1` только при наличии файла, защита поддержки по `ParentConfigurations.bin`. [`.cursor/skills/1c-forms/edit/scripts/form-edit.ps1`](../../../../.cursor/skills/1c-forms/edit/scripts/form-edit.ps1):13-19
- **S2.4** · навык правки формы · уведомление о лицензии (created) — источник, база `29a3a9e` и полный текст MIT. [`.cursor/skills/1c-forms/edit/NOTICE.md`](../../../../.cursor/skills/1c-forms/edit/NOTICE.md):1-20
- **S2.5** · навык правки формы · текст навыка (modified) — добавление, снятие и смена свойств; неумеемое уходит человеку в том же ответе. [`.cursor/skills/1c-forms/edit/SKILL.md`](../../../../.cursor/skills/1c-forms/edit/SKILL.md):64-76
- **S2.6–S2.9** · правило режима формы · смена поставки (modified) — явная просьба меняет ручную и программную поставку; без просьбы режим не меняется. [`.cursor/rules/forms-mxl-mode-gate.mdc`](../../../../.cursor/rules/forms-mxl-mode-gate.mdc):129-149
- **S2.10–S2.11** · выполнение заявки · ссылки на смену (modified) — задача распределяется по режиму; просьба на сдаче не ведёт к дописке. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):149
- **S2.12** · проверка заявки · пометка пользователя (modified) — слово «Конфигуратор» после смены режима не считается дефектом. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):236
- **S2.13** · запрет метаданных · граница просьбы (modified) — просьба «напрямую» не вызывает заготовку и удаление формы. [`.cursor/rules/1c-no-metadata-creation.mdc`](../../../../.cursor/rules/1c-no-metadata-creation.mdc):44
- **S2.14** · справка · поздняя просьба (modified) — человек знает, что смена на автоматическую поставку принимается. [`.cursor/docs/faq-kit.md`](../../../../.cursor/docs/faq-kit.md):34
- **S2.16–S2.20** · навык сборки формы · скрипт, пресет, лицензия и текст (modified) — сборка v1.244, запрет `-FromObject` и сборки поверх живой формы. [`.cursor/skills/1c-forms/compile/SKILL.md`](../../../../.cursor/skills/1c-forms/compile/SKILL.md):10-16
- **S2.21–S2.24** · навык сведений о форме · скрипт, лицензия и текст (modified) — сведения только читают файл формы. [`.cursor/skills/1c-forms/info/SKILL.md`](../../../../.cursor/skills/1c-forms/info/SKILL.md):56
- **S2.25–S2.28** · навык разбора формы · скрипт, лицензия и текст (created) — разбор пишет черновик и не пишет `Form.xml`. [`.cursor/skills/1c-forms/decompile/SKILL.md`](../../../../.cursor/skills/1c-forms/decompile/SKILL.md):7-10
- **S2.29–S2.30** · обзор навыков формы · состав (modified) — обзор называет сборку, сведения и разбор рядом с проверкой и правкой. [`.cursor/skills/1c-forms/SKILL.md`](../../../../.cursor/skills/1c-forms/SKILL.md):30-37

Кода модулей 1С в срезе нет.

# Срез S3 — Раскладка на модели чата, дописка и закрытие на среднем усилии (2026-12-20)

- **S3.1–S3.3** · правило выбора модели · таблица шагов (modified) — раскладка идёт без отдельной модели, проверка расползания и отбор правил — на среднем усилии. [`.cursor/rules/model-selection.mdc`](../../../../.cursor/rules/model-selection.mdc):194-196

Кода модулей 1С в срезе нет.

# Срез S4 — Явная просьба правит макет инструментами эталона (2026-12-20)

- **S4.1–S4.12** · навыки макета · скрипты и тексты (modified) — сборка, разбор, сведения, проверка и отрисовка совпали с эталоном. [`.cursor/skills/1c-mxl/SKILL.md`](../../../../.cursor/skills/1c-mxl/SKILL.md):24-30
- **S4.13** · правило макета · явная просьба и побайтный круг (modified) — макет правится, только если обратная сборка вернула тот же файл. [`.cursor/rules/forms-mxl-mode-gate.mdc`](../../../../.cursor/rules/forms-mxl-mode-gate.mdc):160-162

Кода модулей 1С в срезе нет.

# Срез S5 — Явная просьба правит схему компоновки (2026-12-20)

- **S5.1–S5.13** · навык схемы компоновки · скрипты и тексты (created) — точечная правка, затем проверка; полная сборка поверх живой схемы не применяется. [`.cursor/skills/1c-skd/SKILL.md`](../../../../.cursor/skills/1c-skd/SKILL.md):8-16
- **S5.14–S5.16** · правило схемы · явная просьба (modified) — без просьбы схема остаётся ручной. [`.cursor/rules/forms-mxl-mode-gate.mdc`](../../../../.cursor/rules/forms-mxl-mode-gate.mdc):164
- **S5.18** · точечная правка · сверка файла (modified) — на копии схемы изменилась одна строка заголовка поля. [`.cursor/skills/1c-skd/edit/scripts/skd-edit.ps1`](../../../../.cursor/skills/1c-skd/edit/scripts/skd-edit.ps1):4037-4092

Кода модулей 1С в срезе нет.
