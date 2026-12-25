---
verify_mode: pre-apply
change: kit-skill-collapse
date: 2026-12-25
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 2
  accepted_tasks: []
  closed_decisions: []
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-25T12:54:28"
    design.md: "2026-12-25T12:54:28"
    tasks.md: "2026-12-25T12:55:46"
    debug.md: "2026-12-25T12:55:52"
    specs/rules-hygiene/spec.md: "2026-12-25T12:15:57"
    specs/change-series-roadmap/spec.md: "2026-12-25T12:54:12"
    specs/kit-protocol-coherence/spec.md: "2026-12-25T12:54:12"
  last_challenge_at: "2026-12-25T13:10:00"
  artifact_hashes:
    proposal.md: "b690c0513a7d152ab2311ef28f7300e833783fb7546d95a90472430e135343ab"
    design.md: "6ce4a55849d0f663f666519488861b51ac508b5f5020135aca5610ecf595ef64"
    tasks.md: "5c1c24f723a25f64d16a5fdaef715ca9ee102709007e3ff439c1a685953a4ff6"
    tasks.md#normalized: "5c1c24f723a25f64d16a5fdaef715ca9ee102709007e3ff439c1a685953a4ff6"
    debug.md: "c3df1494f784b3809b0857a36fe1bb231ab52e0f41be48943c0215b4e38263be"
    debug.md#without-slice-gate: "c3df1494f784b3809b0857a36fe1bb231ab52e0f41be48943c0215b4e38263be"
    design.md#axis: "75d0b267c537294cf4489b9190e03ba0949e3c8fb995d2dade7644ed502ebabc"
    design.md#chosen-variant: "1d7cc6be3643b2446719da1584fbd84be2f8a266e3a14f0e970705405fc3c5d0"
    proposal.md#why: "1296d131f83785fbd9a84db2112fb1ef9daa4cfc0f4b5fad3add48c117ffeef2"
    specs/rules-hygiene/spec.md: "d8f19c3daee2638dc4f0f71b7be15b54268b47a50edefd5320f85aa51a36bdd5"
    specs/change-series-roadmap/spec.md: "0e04a025a47a8bcaae1b58c6a9c432ef8ba521c6207fd721975ecde6e568dcfe"
    specs/kit-protocol-coherence/spec.md: "8c108b4745ba9bb1065b0dee341686136ad5b90dbc9a2f15cff08c07e7964754"
  series_fingerprint:
    series: kit-coherence
    node: 2
    name: kit-skill-collapse
    dependencies: [1]
    dependency_closed: {1: true}
    manual_exception: none
    duplicate_nodes: []
  external_contract_digest: "none"
  decision_fingerprints: {}
  rules_versions: {}
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: repair-2
    slice-gate-markers: repair-2
    user-task-contract: repair-2
    external-validity: repair-2
    scenario-coverage: repair-2
    code-truth: repair-2
    precedent-regression: modified-requirement
    loop-detection: repair-2
    problem-solution-trace: repair-2
    design-challenge: axis-changed
  extend_fingerprints:
    "2026-12-25": "d12231018c6c765b099abdd482b0e1db6d79c1a12ddd65047135544cc3d0ab3b"
    "2026-12-25-2": "62ae5ff9d380b7d71db0b212af7ddf80e2068f049011b981af4c4cc4e4da227a"
  promise_unchanged: []
---

## Резюме для разработчика

kit-skill-collapse — apply пока нельзя: не удалось автоматически дописать постановку за 2 итерации.

Просмотр состояния ещё не называет шаг, когда границу правки провести нельзя у снимка, где суммы узлов уже есть. Если рабочие задачи закрыты, а срез ждёт приёмки, текущая формулировка ведёт на закрытие заявки вместо сдачи среза. Продолжение заявки без списка задач вносит найденную причину в требования, но старый отчёт разбора решения эту повторную проверку закрывает сам, а находка из журнала без блока в чате вносится без короткого подтверждения.

**Следующий шаг:** опишите в чате, как поступить, или `/opsx:extend kit-skill-collapse`.

Постановка уже собрана вокруг одного текста следующего шага, просмотра без записи сумм и без вопроса о границе, и рабочих текстов без журнала прошлого. Узел 2 серии `kit-coherence` в очереди готов к старту: узел 1 закрыт, узлы 3 и 4 ждут. Этот прогон старт не открывает.

## Что доработать в постановке

### Рекомендации

- Просмотр: вопрос о границе не задаётся. На вход разработки шаг ведёт, когда старый снимок без сумм и файлы разошлись, либо когда узел из снимка исчез, раздвоился или не находится. На закрытие — только когда нет ни открытых рабочих задач, ни открытых приёмок. Иначе остаётся сдача среза.
- Продолжение создания: отчёт разбора решения, написанный до внесения находки, повторную проверку не закрывает. Порядок правки остаётся у создания. Находка без блока в чате вносится после короткого подтверждения; гипотеза — с пометкой.

Равноправной развилки нет. Лимит автоматической дописки исчерпан, поэтому эти пункты остаются человеку.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются тексты комплекта.

**Точки изменения:** навыки исследования, создания, проверки, разработки, просмотра, дописывания и закрытия; стиль вывода; короткий и полный бюджет чата; постоянный протокол сессии; индекс комплекта.

**Что сохраняется:** хозяева цикла, глубины и старта; команда создания рядом с блоком; напоминание без отчёта раз за диалог; вопрос закрытия без отчёта; повтор приёмки тем же полным сообщением; файл журнала агентов на диске; поставка, паспорт и словари.

**Связанные ADR / KB / архив:** ADR-0017, ADR-0021, ADR-0022, ADR-0026, ADR-0042, ADR-0043, ADR-0044, ADR-0033…ADR-0038. Индекса знаний нет.

### К сведению

- Постоянный контекст сейчас около 26 КБ при потолке 34 КБ.
- Архивных каталогов по тем же группам требований больше десяти; явной отмены прежнего договора нет, в решении есть таблица последствий.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три маркера среза на месте. `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-25-4.md`. Критерии 8b, 10, 11 — OK. WARNING: неясная граница просмотра сужена до старого снимка; «нет открытых рабочих задач → закрытие» спорит с открытой приёмкой. External validity: секции реестра нет, событий из закрытого перечня нет — PASS. User Task Contract: none. Code-truth: имён процедур 1С нет, `openspec/project.md` нет. Precedent: MODIFIED «Создание заявки читает один источник» при архивном ADDED; Blast Radius заполнен, старые исходы сохранены — INFO `precedent-documented`. Бюджет архивов > 10 — INFO `precedent-audit-budget-exceeded`. Серия `kit-coherence` узел 2, зависимость 1 закрыта (`2026-12-25-kit-route-owner`).
- **Layer 2.5 (Loop Detection):** PASS. Записей приёмки среза нет. TopicReopen приёмки 0.
- **Layer 3 (Problem-Solution Trace):** PASS. У каждого требования есть сценарий, сценарии названы в срезах. Implementation-leak в THEN нет.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-25-3.md`. Trigger: axis hash changed. Classifier: G10, G13, G9, G14 — `implementation_invariant`, равноправной развилки нет. `repair_attempt` уже 2 → Repair Loop не продолжается.
- **Layer 5 (Implementation Readiness):** PASS. Триггер рискованных задач не сработал. Ручных маркеров конфигуратора нет.

### Каскад дельты

- **verify_depth:** full.
- **repair_attempt:** 2.
- **reused:** none.
- **escalated:** quality-control и design-challenge.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Classifier: repair, не decision. Лимит двух автоматических дописок исчерпан. Открытые темы G10, G13, G9, G14 остаются в «Что доработать».

## Источники

- `reports/quality-control-2026-12-25-4.md`
- `reports/design-challenge-2026-12-25-3.md`
- `reports/verification-2026-12-25.md`
- Алерты: `slice-completeness`, `rework-risk`, `implementation_invariant`, `precedent-documented`, `precedent-audit-budget-exceeded`
