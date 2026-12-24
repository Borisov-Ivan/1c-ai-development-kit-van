# Debug

## Verify decision ledger

```yaml
closed_decisions:
  - id: no-question-disputed-not-saved
    summary: "При закрытии вопроса о фактах нет. Бесспорные факты сохраняются. Спорный факт не сохраняется и не спрашивается. Спор остаётся по записанным признакам: замена факта, записанного до этого закрытия, или тот же якорь без покрытия, либо расхождение двух отчётов этой заявки. Отдельная запись и повторное извлечение по-прежнему ждут согласия."
    closed_at: "2026-12-24"
    source: verify-user-answer
    confirmed_by: user
    premise: {claim: "Закрытие сейчас спрашивает согласие, когда кандидаты есть", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:268"}
  - id: stale-anchor-not-saved
    summary: "Если эта заявка правила файл якоря и текущий текст якоря вывод факта не подтверждает, факт не сохраняется и не спрашивается."
    closed_at: "2026-12-24"
    source: verify-user-answer
    confirmed_by: user
    premise: {claim: "Закрытие не проводит новое обследование кода; проверка якоря смотрит текущий текст", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:258"}
  - id: command-follows-view
    summary: "Команда разбора после закрытия следует правилу просмотра: наименьший номер среди всех шагов, которые можно начинать, даже если шаг был открыт раньше. Карточка называет шаги, открытые этим закрытием. Команды нет, только если таких шагов в серии нет."
    closed_at: "2026-12-24"
    source: verify-user-answer
    confirmed_by: user
    premise: {claim: "Просмотр называет следующим узел с наименьшим номером среди тех, которые можно начинать", anchor: ".cursor/skills/openspec-status/SKILL.md:28"}
  - id: packet-writes-queue-once
    summary: "После всех переносов пакетное закрытие один раз обновляет очередь каждой затронутой серии и карточку серии не печатает. Если одно имя стоит в нескольких сериях, пакет очередь не пишет и говорит об этом одной строкой."
    closed_at: "2026-12-24"
    source: verify-user-answer
    confirmed_by: user
    premise: {claim: "Навык закрытия ограничивает карту одиночным закрытием; пакет выполняет полный протокол одиночного закрытия", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:315"}
refuted_premises: []
open_decision_id: null
decision_round: 1
decision_round_max: 2
verify_depth: full
assumptions_accepted: []
open_known_questions: []
```

## Extend — 2026-12-24

- Источник: `--from-verify` `reports/verification-2026-12-24.md`
- Темы: G1 / `no-question-disputed-not-saved`; G2 / `stale-anchor-not-saved`; G3 / `command-follows-view`; G4 / `packet-writes-queue-once`
- Disposition: accepted
- Architect Gate: `reports/architecture-extend-coherence-2026-12-24.md`
- Что изменено:
  - `proposal.md`: Результат; What Changes п. 1–5; Modified Capabilities; Impact; Scope; Acceptance Criteria п. 2, 5, 6; Decisions
  - `design.md`: Context; Goals; Decision 1; Decision 2; Decision 3; Existing Mechanisms; Design Rationale; Behavior Contract; Implementation Options; Blast Radius; Slices; Покрытие Scenarios; Чеклист приёмки; Risks; Решения verify (зафиксировано)
  - `specs/knowledge-fact-recording/spec.md`: Requirement «Закрытие сохраняет бесспорные факты без вопроса» и Scenario «Факт, который изменённый файл не подтверждает, не пишется»; Requirement «Спорный факт при закрытии не пишется и не спрашивается» и Scenario «Спорный факт при закрытии не сохраняется»; Requirement «Отдельная запись факта сохраняет согласие» и Scenario «Повторное извлечение из закрытой заявки спрашивает согласие»
  - `specs/change-series-roadmap/spec.md`: RENAMED «Закрытие и смена имени папки карту молча не меняют» → «Закрытие записывает состояние шагов в очередь, смена имени папки карту не меняет»; Requirement «Просмотр серии считает статусы по папкам» и Scenario «Расхождение записи и папок показывает папки»; Requirement «Закрытие и смена имени папки карту молча не меняют» и Scenario «После закрытия видны ставшие доступными узлы», «Закрытие шага серии записывает очередь», «Закрытие при том же имени в нескольких сериях сначала называет серии», «Пакетное закрытие обновляет очередь каждой серии», «Пакет при имени в нескольких сериях очередь не трогает»; Requirement «Краткий старт показывает полный порядок работы с серией» и Scenario «Большая задача идёт по шагам после появления карты»; Requirement «Узлы карты меняются только после подтверждения» и Scenario «Запись состояния шага правкой узла не считается»; Requirement «Пользовательский порядок не обещает лишних шагов карты» и Scenario «Реализация, обзор и пакетное закрытие карту не ведут»; Requirement «Команда разбора следующего шага ждёт согласия» и Scenario «Без доступных шагов команды нет», «Команда ведёт на шаг, доступный до закрытия»
  - `tasks.md`: S1.1, S1.2, S1.3, S1.4, S1.5, S1.6, S1.7, S1.8, S1.9, S1.10, S1.11, S1.accept; S2.1, S2.2, S2.3, S2.4, S2.5, S2.6, S2.7, S2.8, S2.9, S2.10, S2.11, S2.12, S2.accept; заголовки связи со spec обоих срезов
  - `reports/architecture-2026-12-24-archive-close-card.md`: помечен заменённым в части совета не писать очередь
- Следующий шаг: полная проверка `/opsx:verify archive-close-card`

## Extend Coherence Audit — 2026-12-24

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-24.md`
- Решение пользователя: accepted recommendations — записаны четыре закрытых правила и правки без отдельного вопроса
- Несогласие аудита: определение спорного факта не сужалось до замены по сверке дублей; действует записанный текст design, совместимый факт с признаком спора при закрытии не сохраняется и не спрашивается

## Extend — 2026-12-24 — repair

- Источник: `--from-verify` `reports/verification-2026-12-24-2.md`, repair-from-verify
- Темы: G1 / тот же якорь; G2 / список изменённых файлов; G3 / карточка называет шаг команды; G8 / лимит одной строки; G9 / заголовок переименованного требования; G10 / заголовки обоих шагов и запись пропуска; W1 / `delta-rename-header-mismatch`; W2 / `undeclared-dependency`
- Disposition: accepted
- Architect Gate: не требовался
- Что изменено:
  - `proposal.md`: Impact; Scope п. 17–18
  - `design.md`: Decision 1; Decision 3; Behavior Contract; Blast Radius не менялся; Slices Primary S2; Покрытие Scenarios; Чеклист приёмки; Risks; Решения verify (якоря предпосылок)
  - `specs/knowledge-fact-recording/spec.md`: Requirement «Закрытие сохраняет бесспорные факты без вопроса»; Requirement «Спорный факт при закрытии не пишется и не спрашивается» и Scenario «Факт о другой процедуре того же модуля сохраняется»
  - `specs/change-series-roadmap/spec.md`: MODIFIED header «Закрытие записывает состояние шагов в очередь, смена имени папки карту не меняет»; Requirement «Карточка закрытия шага серии называет закрытый и доступный шаг»; Scenario «Открылся один шаг, а команда ведёт на другой»; Scenario «Команда ведёт на шаг, доступный до закрытия»
  - `tasks.md`: S1.2, S1.3, S1.5, S1.accept; S2 связь со spec, S2.3, S2.4, S2.5, S2.9, S2.11, S2.12, S2.accept
  - `debug.md`: якорь предпосылки `stale-anchor-not-saved`
- Закрытые решения не менялись. Сверка якоря каждого факта не введена.
- Следующий шаг: полная проверка `/opsx:verify archive-close-card`
## Slice Gate Decisions

### Slice S1 — Факты без вопроса (2026-12-24)
Срез: S1 — Факты без вопроса
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-24.md

### Slice S1 — Факты без вопроса (2026-12-24)
Срез: S1 — Факты без вопроса
Решение: отложено до финального теста
Обоснование: пользователь отложил приёмку
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-24.md

### Slice S2 — Карточка и актуализация серии (2026-12-24)
Срез: S2 — Карточка и актуализация серии
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Это финальный тест: открытых рабочих задач нет, приёмка среза «Факты без вопроса» остаётся открытой.
Изменения tasks: S2.1–S2.12 отмечены [x]; S2.accept остаётся [ ]; S1.accept остаётся [ ]
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-24.md

### Slice S1 — Факты без вопроса (2026-12-24)
Срез: S1 — Факты без вопроса
Решение: принят
Обоснование: ответ 1 на финальном тесте; основной тест среза был на карточке
Изменения tasks: S1.accept отмечен [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-24.md

### Slice S2 — Карточка и актуализация серии (2026-12-24)
Срез: S2 — Карточка и актуализация серии
Решение: принят
Обоснование: ответ 1 на финальном тесте; без замечаний
Изменения tasks: S2.accept отмечен [x]
Связанный отчёт: reports/slice-acceptance-S2-2026-12-24.md
