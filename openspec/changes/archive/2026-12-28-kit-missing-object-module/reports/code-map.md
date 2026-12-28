# Карта правок: kit-missing-object-module

# Срез S1 — Пустой модуль у уже выгруженного владельца (2026-12-28)

- **S1.1** · правило записи XML · раздел хозяина и отсутствующий файл модуля (modified) — выполнение заявки или явная просьба открывают только отсутствующий файл модуля уже выгруженного владельца, XML и реестр версий не пишутся. [`.cursor/rules/1c-xml-write-guard.mdc`](.cursor/rules/1c-xml-write-guard.mdc):21-51
- **S1.2** · запрет создания объектов · узкое исключение пустого модуля (modified) — пустой канонический файл у уже выгруженного владельца появляется без полной выгрузки, новый объект остаётся стопом. [`.cursor/rules/1c-no-metadata-creation.mdc`](.cursor/rules/1c-no-metadata-creation.mdc):21-23
- **S1.3** · диспетчер 1С · абзац пустого модуля (modified) — пустой файл пишет узкий навык, оркестратор `.bsl` не пишет, исполнитель кода наполняет уже появившийся файл. [`.cursor/rules/1c-agent-delegation.mdc`](.cursor/rules/1c-agent-delegation.mdc):13-17
- **S1.4** · таблица остановок · строка нового объекта и запрет выполнения (modified) — отсутствие файла модуля у существующего владельца не читается как создание объекта. [`.cursor/rules/1c-halt-triggers.mdc`](.cursor/rules/1c-halt-triggers.mdc):39
- **S1.5** · утилитарные исполнители · запрет создавать модуль (modified) — утилиты пустой модуль не создают, файл пишет только узкий навык. [`.cursor/rules/1c-utility-agents.mdc`](.cursor/rules/1c-utility-agents.mdc):21
- **S1.6** · узкий навык · блок модуля (created) — пустой канонический файл модуля у уже выгруженного владельца без правки XML и реестра версий. [`.cursor/skills/1c-missing-module/SKILL.md`](.cursor/skills/1c-missing-module/SKILL.md):1-67
- **S1.7** · узкий навык · скрипт записи (created) — пишет пустой канонический файл без метки кодировки и не затирает существующий модуль. [`.cursor/skills/1c-missing-module/scripts/missing-module-create.ps1`](.cursor/skills/1c-missing-module/scripts/missing-module-create.ps1):1-345
- **S1.8** · контракт исполнителя кода · наполнение существующего файла (modified) — исполнитель кода файл и папку не создаёт и наполняет уже появившийся модуль. [`.cursor/agents/onec-code-writer.md`](.cursor/agents/onec-code-writer.md):239-243
- **S1.9** · навык выполнения · ход отсутствующего модуля (modified) — задача про модуль существующего владельца вызывает узкий навык до наполнителя и не требует полной выгрузки. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):332-333
- **S1.10** · ADR-0054 · инвариант явной просьбы (modified) — на выполнении отсутствующий модуль уже выгруженного владельца появляется без отдельной фразы. [`openspec/adrs/ADR-0054-explicit-request-opens-only-named-narrow-gates.md`](openspec/adrs/ADR-0054-explicit-request-opens-only-named-narrow-gates.md):9
- **S1.11** · модуль менеджера `ТестовыйСправочник` · функция `ИмяСправочника` (created) — на фикстуре появившийся модуль наполнен процедурой, описание справочника и реестр версий как были. [`temp/fixtures/kit-missing-object-module/Catalogs/ТестовыйСправочник/Ext/ManagerModule.bsl`](temp/fixtures/kit-missing-object-module/Catalogs/ТестовыйСправочник/Ext/ManagerModule.bsl):9-13
- **S1.12** · сверка текстов · правила, навык, контракт и ход выполнения — пустой файл пишет только узкий навык, закрытые калитки держатся.

## Explain scope (handoff)

- source: apply
- change: kit-missing-object-module
- focus: slice-S1
- files:
  - path: temp/fixtures/kit-missing-object-module/Catalogs/ТестовыйСправочник/Ext/ManagerModule.bsl
    procedures: [ИмяСправочника]
- report: openspec/changes/kit-missing-object-module/reports/code-map.md
