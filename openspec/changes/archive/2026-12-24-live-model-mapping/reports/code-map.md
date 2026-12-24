# Срез S1 — Живой список, 3.1 Pro и просьба включить модель (2026-12-24)

- **S1.1** · правило назначения · блок модуля — обычная проверка целится в `gemini-3.1-pro`, если имя целиком есть в текущем списке, иначе в Hydrogen на среднем усилии. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):90-90
- **S1.2** · правило назначения · блок модуля — цель проверки считается заново: сначала Gemini 3.1 Pro, затем Hydrogen на среднем усилии. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):97-97
- **S1.2** · правило назначения · блок модуля — строка «Ревью кода» не уводит вызов без модели, пока запас Hydrogen ещё есть. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):114-114
- **S1.3** · правило назначения · блок модуля — Composer передаётся только если имя есть в текущем списке. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):91-91
- **S1.3** · правило назначения · блок модуля — упрощение больше не обещает безусловный Composer. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):139-139
- **S1.4** · правило назначения · блок модуля — самосверка читает список этой сессии и берёт цель проверки по порядку цель, затем запас. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):141-149
- **S1.5** · правило назначения · блок модуля — вместо совета обновить таблицу одна строка просит включить недостающую модель один раз за чат. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):148-148
- **S1.6** · правило назначения · блок модуля — из ячейки обычного разбора убрана иллюстрация версии, средний хвост считается из текущего списка. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):187-187
- **S1.7** · правило назначения · блок модуля — запас Hydrogen выбирается до вызова, сбой уже ушедшей проверки на 3.1 Pro не переводит следующий шаг на Hydrogen. [`.cursor/rules/model-selection.mdc`](.cursor/rules/model-selection.mdc):173-176
- **S1.8** · пример упрощения · блок модуля — пример ссылается на строку роли упрощения и не держит имя Composer. [`.cursor/skills/1c-agent-patterns/simplifier.md`](.cursor/skills/1c-agent-patterns/simplifier.md):13-13
- **S1.9** · пример проверки · блок модуля — три примера уже ссылались на строку роли проверки, литерала слага не было, файл не менялся.
- **S1.10** · чеклист вызова · блок модуля — слаг считается перед каждым вызовом, свой перечень моделей файл не заводит. [`.cursor/rules/tool-name-guard.mdc`](.cursor/rules/tool-name-guard.mdc):63-71
- **S1.11** · сверка по тексту · блок модуля — прежние сценарии архитектора, чата, сверки срезов и готовности задач читаются из тех же четырёх файлов.
