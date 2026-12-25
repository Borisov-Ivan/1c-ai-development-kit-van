# Срез S1 — Старт после первой проверки (2026-12-25)

- **S1.1** · правило рабочего процесса · блок — у порядка цикла, глубины проверки и старта осталось по одному хозяину. [`.cursor/rules/sdd-workflow.mdc`](../../../../.cursor/rules/sdd-workflow.mdc):21-31
- **S1.2** · выбор маршрута · блок — полный цикл указывает на правило рабочего процесса. [`.cursor/rules/task-triage.mdc`](../../../../.cursor/rules/task-triage.mdc):23-23
- **S1.3** · диспетчер · блок — безусловная подсказка сразу начать разработку заменена ссылкой на вход. [`.cursor/rules/1c-agent-delegation.mdc`](../../../../.cursor/rules/1c-agent-delegation.mdc):13-13
- **S1.4** · таблица остановок · блок — та же подсказка заменена ссылкой на вход. [`.cursor/rules/1c-halt-triggers.mdc`](../../../../.cursor/rules/1c-halt-triggers.mdc):54-54
- **S1.5** · навык разработки · блок — отсутствие отчёта читается раньше вопросов об авторе. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):47-55
- **S1.6** · навык разработки · блок — без отчёта одно напоминание за диалог, до ответа задачи не начинаются. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):87-101
- **S1.8** · навык разработки · блок — после разрешившей проверки следующий срез при тех же условиях новую проверку не требует. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):119-121
- **S1.9** · навык разработки · блок — общий абзац «можно вызвать в любой момент» снят.
- **S1.10** · правило разбора · блок — строка входа ссылается на хозяина старта. [`.cursor/rules/architect-gate.mdc`](../../../../.cursor/rules/architect-gate.mdc):118-118
- **S1.11** · снимок состояния · блок — без отчёта то же напоминание, что у входа, и второй раз в том же диалоге выходы не повторяются. [`.cursor/skills/openspec-status/SKILL.md`](../../../../.cursor/skills/openspec-status/SKILL.md):89-93
- **S1.12** · навык проверки · блок — прогон со слоями оставляет отчёт при любом итоге. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):20-20
- **S1.13** · навык проверки · блок — первая проверка заявки остаётся полным проходом. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):122-122
- **S1.14** · сверка текстов · блок — прежние исходы старта на месте, объяснение человеку обычными словами.
- **S1.15** · сверка поиском · блок — «продолжить» без отчёта только как выход одного напоминания.
- **S1.16** · навык разработки · блок — на конце среза без отчёта проверка сама не запускается, карточка несёт одно предложение. [`.cursor/skills/openspec-apply-change/SKILL.md`](../../../../.cursor/skills/openspec-apply-change/SKILL.md):407-408

# Срез S2 — Архив спрашивает, повторы короче (2026-12-25)

- **S2.1** · навык архива · блок — без отчёта закрытие спрашивает подтверждение и само проверку не запускает. [`.cursor/skills/openspec-archive-change/SKILL.md`](../../../../.cursor/skills/openspec-archive-change/SKILL.md):48-48
- **S2.2** · навык архива · блок — отказ пишется в тот же раздел следа, и только после записи закрытие продолжается. [`.cursor/skills/openspec-archive-change/SKILL.md`](../../../../.cursor/skills/openspec-archive-change/SKILL.md):48-48
- **S2.3** · навык архива · блок — при уже существующем отчёте и тех же условиях новая проверка не начинается. [`.cursor/skills/openspec-archive-change/SKILL.md`](../../../../.cursor/skills/openspec-archive-change/SKILL.md):57-57
- **S2.4** · навык проверки · блок — на первой проверке сверка с прошлым договором выполняется всегда, на повторе берётся из кэша. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):326-326
- **S2.5** · навык проверки · блок — повтор при тех же условиях читает действующую таблицу и полный разбор сам не назначает. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):120-120
- **S2.6** · сверка с прошлым договором · блок — вход разработки читает итог проверки и своего стопа в обход не держит. [`.cursor/rules/precedent-regression-gate.mdc`](../../../../.cursor/rules/precedent-regression-gate.mdc):52-52
- **S2.7** · навык дописки · блок — следующий шаг берётся из таблицы глубины, автоматическая дописка сама полную проверку не назначает. [`.cursor/skills/openspec-extend-change/SKILL.md`](../../../../.cursor/skills/openspec-extend-change/SKILL.md):463-463
- **S2.8** · общение проверки · блок — после решения человека следующий шаг читается по таблице глубины. [`.cursor/rules/verify-user-communication.mdc`](../../../../.cursor/rules/verify-user-communication.mdc):95-95
- **S2.9** · команда проверки · блок — у команды два режима, глубину выбирает навык. [`.cursor/commands/opsx-verify.md`](../../../../.cursor/commands/opsx-verify.md):7-7
- **S2.10** · снимок состояния · блок — когда срезы приняты, снимок ведёт в архив и не обещает отдельную проверку перед закрытием. [`.cursor/skills/openspec-status/SKILL.md`](../../../../.cursor/skills/openspec-status/SKILL.md):112-112
- **S2.11** · пакетный архив · блок — пакет запускает тот же протокол, своей ветки «отчёта нет» нет. [`.cursor/skills/openspec-bulk-archive-change/SKILL.md`](../../../../.cursor/skills/openspec-bulk-archive-change/SKILL.md):16-16
- **S2.12** · сверка архива · блок — принудительное закрытие вопрос об отсутствии отчёта не снимает, ветки запрета последней проверки нет.
- **S2.13** · навык проверки · блок — короткий повтор той же темы читается раньше смены оси, даже если уточнение записано в контракт или сценарий. [`.cursor/skills/openspec-verify-change/SKILL.md`](../../../../.cursor/skills/openspec-verify-change/SKILL.md):115-115

# Срез S3 — Сбой разбора останавливает создание (2026-12-25)

- **S3.1** · навык создания · блок — после двух сбоев разбора решения создание останавливается, самодельный разбор не пишется. [`.cursor/skills/openspec-new-change/SKILL.md`](../../../../.cursor/skills/openspec-new-change/SKILL.md):385-385
- **S3.2** · навык создания · блок — после сбоя вызова нарезки самодельный раздел срезов не появляется, создание останавливается. [`.cursor/skills/openspec-new-change/SKILL.md`](../../../../.cursor/skills/openspec-new-change/SKILL.md):434-434
- **S3.3** · навык создания · блок — после сбоя вызова нарезки список задач не пишется, второго вызова нет. [`.cursor/skills/openspec-new-change/SKILL.md`](../../../../.cursor/skills/openspec-new-change/SKILL.md):289-289
- **S3.4** · навык создания · блок — явный пропуск разбора оставляет след и первую проверку не снимает. [`.cursor/skills/openspec-new-change/SKILL.md`](../../../../.cursor/skills/openspec-new-change/SKILL.md):392-392
- **S3.5** · правило разбора · блок — создание заявки входит в область правила, строка входа разработки не переписана. [`.cursor/rules/architect-gate.mdc`](../../../../.cursor/rules/architect-gate.mdc):9-11
- **S3.6** · правило разбора · блок — самодельный отчёт разбор не закрывает, без сохранённого файла после полной цепочки дальше не идут. [`.cursor/rules/architect-gate.mdc`](../../../../.cursor/rules/architect-gate.mdc):101-101
- **S3.7** · сверка текстов · блок — следующий шаг создания по-прежнему проверка, абзац цепочки и имя запасного файла не менялись.
