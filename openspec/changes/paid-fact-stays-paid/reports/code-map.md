# Срез S1 — Обещание не создаёт повторный артефакт (2026-12-17)

- **S1.1** · принципы рабочего процесса · раздел «Принципы» (modified) — одна норма: фраза требует работу только по ещё не записанному факту. [`.cursor/rules/sdd-workflow.mdc`](../../../../.cursor/rules/sdd-workflow.mdc):79
- **S1.2** · команда реализации · первое сообщение (modified) — продолжение той же команды инструкцию заново не читает. [`.cursor/commands/opsx-apply.md`](../../../../.cursor/commands/opsx-apply.md):12
- **S1.3** · правило входа · исключение продолжения (modified) — уже прочитанная инструкция не задаёт второй исход. [`.cursor/rules/command-skill-gate.mdc`](../../../../.cursor/rules/command-skill-gate.mdc):13-22
- **S1.4** · проверка заявки · закрытие при совпавших узлах (modified) — на закрытии новый файл проверки не создаётся; отдельный запуск при смене режима отчёт пишет. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):189
- **S1.5** · сдача · сохранение отчёта проверки (modified) — при тех же узлах новый файл отчёта не задаётся. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):389
- **S1.6** · передача среза · первая сдача и повтор (modified) — повтор без нового ответа не пишет вторую запись ожидания и второй файл сдачи. [`.cursor/rules/vertical-slices.mdc`](../../../../.cursor/rules/vertical-slices.mdc):176
- **S1.7** · стиль сдачи · слот карты файла (modified) — сводка появляется в уже записанном файле один раз, когда сдача стала финальным тестом. [`.cursor/docs/opsx-output-style.md`](../../../../.cursor/docs/opsx-output-style.md):497
- **S1.8** · сдача · запись файла сдачи (modified) — повтор без нового ответа файл не пишет; сводка в уже записанный файл кладётся один раз. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):434
- **S1.9** · ревью · проверка расширения (modified) — то же равенство после совпадения второй раз не судится. [`.cursor/skills/review/SKILL.md`](../../../../.cursor/skills/review/SKILL.md):627
- **S1.10** · запись кода · передача «совпадает» (modified) — запись равенства не открывает то же суждение снова. [`.cursor/rules/1c-writer-pipeline.mdc`](../../../../.cursor/rules/1c-writer-pipeline.mdc):325
- **S1.11** · пол обязательного ревью (modified) — пол не открывает равенство, уже записанное сверкой. [`.cursor/rules/1c-halt-triggers.mdc`](../../../../.cursor/rules/1c-halt-triggers.mdc):17
- **S1.12** · диспетчер правки (modified) — обязательный ревьюер не судит то же равенство второй раз. [`.cursor/rules/1c-agent-delegation.mdc`](../../../../.cursor/rules/1c-agent-delegation.mdc):11

# Срез S2 — Сравниваемая строка несёт один текст (2026-12-17)

- **S2.1** · канон пометки · конец процедуры (modified) — строка конца сравниваемого метода равна исходной, пометка стоит внутри блока вставки. [`.cursor/docs/marker-canon.md`](../../../../.cursor/docs/marker-canon.md):111
- **S2.2** · канон пометки · прежние сценарии (modified) — хвост вне сравниваемого текста и пара новой процедуры остались. [`.cursor/docs/marker-canon.md`](../../../../.cursor/docs/marker-canon.md):115-125
- **S2.3** · писатель · удаление и конец метода (modified) — пометка перед блоком удаления снята, конец сравниваемого метода хвост не несёт. [`.cursor/agents/onec-code-writer.md`](../../../../.cursor/agents/onec-code-writer.md):104
- **S2.4** · заготовка оформления · три ссылки на канон (modified) — пересказ хвоста в строке конца снят. [`.cursor/skills/1c-agent-patterns/writer.md`](../../../../.cursor/skills/1c-agent-patterns/writer.md):46
- **S2.5** · сдача · абзац размещения (modified) — абзац ссылается на канон и вторую процедуру не держит. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):141
- **S2.6** · сверка перехвата · комментарий в сравниваемом теле (modified) — комментарий останавливает запись, строка конца образца голая. [`.cursor/skills/1c-extensions/SKILL.md`](../../../../.cursor/skills/1c-extensions/SKILL.md):96
- **S2.7** · сравнение кода вне директив (modified) — комментарий в сравниваемом теле возвращает правку писателю. [`.cursor/rules/1c-writer-pipeline.mdc`](../../../../.cursor/rules/1c-writer-pipeline.mdc):324
- **S2.8** · сверка перехвата · проверка текста (modified) — комментарий назван расхождением, хвоста на строке конца образца нет. [`.cursor/skills/1c-extensions/SKILL.md`](../../../../.cursor/skills/1c-extensions/SKILL.md):160
- **S2.9** · сравнение кода · проверка текста (modified) — шаг сравнения не вычитает комментарий из сравниваемого тела. [`.cursor/rules/1c-writer-pipeline.mdc`](../../../../.cursor/rules/1c-writer-pipeline.mdc):324

# Срез S3 — Старшее усилие гаснет с контрактом (2026-12-17)

- **S3.1** · перечень усилия · голый перехват (modified) — перехват включает старшее усилие, только пока место не одно или состав вызова неизвестен. [`.cursor/rules/model-selection.mdc`](../../../../.cursor/rules/model-selection.mdc):186
- **S3.2** · контроль нескольких срезов (modified) — заявка из нескольких срезов по-прежнему идёт старшей моделью, даже если в запуск попал один срез. [`.cursor/rules/model-selection.mdc`](../../../../.cursor/rules/model-selection.mdc):170
