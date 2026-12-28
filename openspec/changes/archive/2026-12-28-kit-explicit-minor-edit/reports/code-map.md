# Карта правок: kit-explicit-minor-edit

# Срез S1 — Явная просьба восстанавливает названные файлы из git (2026-12-28)

- **S1.1** · правило записи XML · раздел хозяина узкого разрешения (created) — источник разрешения только слова текущего сообщения, без явной просьбы файлы выгрузки и дерево git не меняются. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc):17-31
- **S1.2** · правило записи XML · норма восстановления названных путей (created) — явная просьба восстановить названные пути из git не читается как сырая запись XML или кода. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc):33-41
- **S1.3** · диспетчер 1С · строки XML и BSL (modified) — сырой Write по-прежнему запрещён, восстановление названных путей по просьбе не есть Write и не есть правка кода. [`.cursor/rules/1c-agent-delegation.mdc`](.cursor/rules/1c-agent-delegation.mdc):11-15
- **S1.4** · роутер профилей · абзац MUST NOT (modified) — формулировка пользователя сама запрет записи не снимает, снимает только записанное узкое разрешение хозяина. [`.cursor/rules/model-adaptation.mdc`](.cursor/rules/model-adaptation.mdc):44
- **S1.5** · таблица остановок · строки нового объекта и Form/Template (modified) — создание объекта остаётся стопом без исключений, восстановление названных путей не читается как сырая запись. [`.cursor/rules/1c-halt-triggers.mdc`](.cursor/rules/1c-halt-triggers.mdc):39-40
- **S1.6** · запрет создания объектов · пол идентификатора конфигурации (created) — кит никогда не создаёт идентификатор, который должна сгенерировать конфигурация, даже при явной просьбе. [`.cursor/rules/1c-no-metadata-creation.mdc`](.cursor/rules/1c-no-metadata-creation.mdc):42-46
- **S1.7** · навык выполнения · ссылка на хозяина для restore (created) — выполнение не считает restore сырой правкой XML и не требует выгрузки конфигурации. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):343
- **S1.8** · FAQ кита · факт restore по просьбе (created) — по явной просьбе восстанавливаются только названные пути из git, без выгрузки конфигурации. [`.cursor/docs/faq-kit.md`](.cursor/docs/faq-kit.md):54
- **S1.9** · сверка текстов · хозяин и согласованные правила — источник разрешения только текущее сообщение, restore не читается как сырая запись, пол идентификатора держится.

# Срез S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов (2026-12-28)

- **S2.1** · правило режима формы и макета · абзацы схемы и макета (modified) — явная просьба правит файл в репозитории прежним инструментом и не требует выгрузки всей конфигурации. [`.cursor/rules/forms-mxl-mode-gate.mdc`](.cursor/rules/forms-mxl-mode-gate.mdc):160-164
- **S2.2** · навык схемы · точечная правка по просьбе (modified) — явная просьба правит названную схему прежним инструментом без выгрузки всей конфигурации. [`.cursor/skills/1c-skd/SKILL.md`](.cursor/skills/1c-skd/SKILL.md):10-16
- **S2.3** · навык макета · круг и просьба (modified) — явная просьба правит названный макет после побайтного круга без выгрузки всей конфигурации. [`.cursor/skills/1c-mxl/SKILL.md`](.cursor/skills/1c-mxl/SKILL.md):10-12
- **S2.4** · правило записи XML · строки схемы и макета (modified) — инструмент прежний, сырой Write нет, выгрузка всей конфигурации не требуется. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc):45-51
- **S2.5** · навык выполнения · строки макета и схемы (modified) — по явной просьбе правится один файл инструментом, выгрузка всей конфигурации не предлагается. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):334-335
- **S2.6** · FAQ кита · факты схемы и макета (modified) — поздняя явная просьба правит файл в репозитории без выгрузки всей конфигурации. [`.cursor/docs/faq-kit.md`](.cursor/docs/faq-kit.md):50-52
- **S2.7** · сверка текстов · схема и макет — путь инструмента прежний, сырой Write нет, полной сборки поверх живой схемы нет, побайтный круг макета на месте.

# Срез S3 — Отдельная просьба меняет названное существующее свойство объекта (2026-12-28)

- **S3.1** · навык свойств · блок модуля (created) — отдельная просьба меняет названное уже существующее свойство объекта инструментом, не сырым XML. [`.cursor/skills/1c-meta-props/SKILL.md`](.cursor/skills/1c-meta-props/SKILL.md):1-58
- **S3.2** · навык свойств · скрипт правки (created) — меняет названное уже существующее свойство в XML объекта, оркестратор файл руками не пишет. [`.cursor/skills/1c-meta-props/scripts/meta-props-edit.ps1`](.cursor/skills/1c-meta-props/scripts/meta-props-edit.ps1):1-360
- **S3.3** · навык свойств · сверка каталога — каталог форм узла уже записан, списка имён свойств навык не ждёт. [`.cursor/skills/1c-meta-props/SKILL.md`](.cursor/skills/1c-meta-props/SKILL.md):38-54
- **S3.4** · запрет создания объектов · узкое исключение свойства (modified) — отдельная просьба меняет названное свойство через навык, создание и идентификатор закрыты. [`.cursor/rules/1c-no-metadata-creation.mdc`](.cursor/rules/1c-no-metadata-creation.mdc):52
- **S3.5** · правило режима · граница «напрямую» (modified) — форма, макет или схема напрямую свойство объекта не открывают; синоним — пример. [`.cursor/rules/forms-mxl-mode-gate.mdc`](.cursor/rules/forms-mxl-mode-gate.mdc):149
- **S3.6** · правило записи XML · исключение свойства (modified) — XML существующего объекта для названного свойства меняет только узкий навык, сырой Write запрещён. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc):45-53
- **S3.7** · навык выполнения · ссылка на навык свойств (modified) — отдельная просьба не ведёт в паузу на выгрузку тысяч файлов. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):336
- **S3.8** · ADR-0030 · инвариант 6 (modified) — просьба «напрямую» не открывает свойство объекта, реквизит и состав; названное свойство открывает отдельная просьба. [`openspec/adrs/ADR-0030-user-words-change-recorded-delivery.md`](openspec/adrs/ADR-0030-user-words-change-recorded-delivery.md):15
- **S3.9** · FAQ кита · факт названного свойства (modified) — отдельная просьба меняет свойство без выгрузки тысяч файлов, неизвестная запись не обещана. [`.cursor/docs/faq-kit.md`](.cursor/docs/faq-kit.md):56
- **S3.10** · сверка текстов · свойство объекта — сырой XML не пишется, отсутствующее свойство не создаётся, синоним остаётся примером, restore и схема с макетом на месте.
