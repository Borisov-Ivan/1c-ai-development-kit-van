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
  snapshot_recipe: 1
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
    debug.md: "c3df1494f784b3809b0857a36fe1bb231ab52e0f41be48943c0215b4e38263be"
    specs/rules-hygiene/spec.md: "d8f19c3daee2638dc4f0f71b7be15b54268b47a50edefd5320f85aa51a36bdd5"
    specs/change-series-roadmap/spec.md: "0e04a025a47a8bcaae1b58c6a9c432ef8ba521c6207fd721975ecde6e568dcfe"
    specs/kit-protocol-coherence/spec.md: "8c108b4745ba9bb1065b0dee341686136ad5b90dbc9a2f15cff08c07e7964754"
    tasks.md#normalized: 5c1c24f723a25f64d16a5fdaef715ca9ee102709007e3ff439c1a685953a4ff6
    debug.md#without-slice-gate: 69ab6e517ca5150ecf5a3b467ba79a80962102d2ccbc838b967495bec4987e5e
    design.md#axis: 4b27011704ef2029d75c6b1071fd826ef83e6261abffc78a2247e5ba1402319c
    design.md#chosen-variant: 8cb597bbc87b685b12237f3e4f79fedf5dff94a41d8e0337c03bbe3aea869f60
    proposal.md#why: 1296d131f83785fbd9a84db2112fb1ef9daa4cfc0f4b5fad3add48c117ffeef2
    specs/change-series-roadmap/spec.md#requirement:Проверка узла не выписывает второй расчёт статусов: 951e9ecb81ad613cd469395c25d0276f8cbf766fe8a0b66f6014b305050af32a
    specs/kit-protocol-coherence/spec.md#requirement:Копии следующего шага не задают свою пару: b37e00a15b6eea790817575ffb83d07f87452c0606bfabf8d27e5112ce571ab8
    specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу: 08693d9ea367ac727492b229af9b745928bfa87479e685d004d3cdeb65db1b12
    specs/kit-protocol-coherence/spec.md#requirement:Разбор чужого дефекта не требует сюжета подписи: 37fa6988a773d22aaa04f0b370b866c663cd730b415a2b52863d97a719561480
    specs/kit-protocol-coherence/spec.md#requirement:Создание заявки читает один источник: 2a1f23fc1659a64af15f67e79f8445d123e5215ddde7de3e8897e4d9fccf04f7
    specs/rules-hygiene/spec.md#requirement:Рабочий текст описывает действующий порядок: 4efdbfeb2a659f66ca288ea516799044c223d655f357a38560844719b6e3475b
    tasks.md#normalized: 5c1c24f723a25f64d16a5fdaef715ca9ee102709007e3ff439c1a685953a4ff6
    tasks.md#slice:S1: 0388a70964fcaf510960fed5ac9d6db16c4240a614281e9f571c772d603c5686
    tasks.md#slice:S2: daa107c624519f06e287e991a5e0d91985b958fbf4d9946d207224c214f7ae2a
    tasks.md#slice:S3: 49b93b51c0832db9d39a49bbd9d4b282b0b3583b8b8ae81af1b012f8283586db
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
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
    extend-1: d81bac424634a0bc8cd7f87bcf929301d95d22c41d8d67147b015645f318f40b
    extend-2: e4f71a8a0f9dc52d631d67b829f2ad0e5f773eda6e9faa59e63894656c6e4e64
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
