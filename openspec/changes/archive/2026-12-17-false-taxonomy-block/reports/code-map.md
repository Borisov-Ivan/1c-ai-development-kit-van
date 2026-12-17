# Срез S1 — Живой словарь не блокирует первую запись (2026-12-17)

- **S1.1** · инструкция закрытия заявки · условие строки — живой файл словаря не включает состояние «нет таксономии». [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):264
- **S1.2** · инструкция закрытия заявки · чтение списка — отсутствующий список не называется словарём; при файлах фактов без списка факт не пишется, пересборка предлагается в итоге закрытия. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):64-71
- **S1.3** · инструкция закрытия заявки · сохранение после согласия — сначала файл факта, затем список; уже закрытые заявки не переносятся. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):269
- **S1.4** · инструкция добавления факта · отказ до записи — пустой список без файлов фактов пропускает первый факт. [`.cursor/skills/openspec-knowledge-add/SKILL.md`](.cursor/skills/openspec-knowledge-add/SKILL.md):108-112
- **S1.5** · правило списка · отсутствующий список — чтение не называет его словарём. [`.cursor/rules/knowledge-format.mdc`](.cursor/rules/knowledge-format.mdc):286-288
