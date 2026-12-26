---
verify_mode: pre-apply
change: kit-skill-collapse
date: 2026-12-26
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  snapshot_recipe: 1
  acceptance_loop_max: 3
  repair_attempt: 0
  closure_rounds: []
  accepted_tasks: []
  closed_decisions: []
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - G10
    - G15
  artifacts_mtime:
    proposal.md: "2026-12-26T09:19:23"
    design.md: "2026-12-26T09:20:15"
    tasks.md: "2026-12-26T09:19:49"
    debug.md: "2026-12-26T09:20:20"
    specs/change-series-roadmap/spec.md: "2026-12-25T12:54:12"
    specs/kit-protocol-coherence/spec.md: "2026-12-26T09:20:14"
    specs/rules-hygiene/spec.md: "2026-12-25T12:15:57"
  last_challenge_at: "2026-12-26T09:26:00"
  artifact_hashes:
    proposal.md: 57fa48ac9d419cc4e21743a5d321ae1072c66873214ba5bd761492fe7b66f48a
    design.md: 4841bcadd7677331b56fab699ce9c8bc96a1418bd9158f712029b4dd51c76316
    tasks.md: 7099bc3a17bc8714e83c383cc13630bacb687228703b8f089524f1f158638857
    debug.md: 5e6ab548b20fdc8c3b327db32af9010a5eddf318eac9c512e0b2cb7f2cab8585
    debug.md#without-slice-gate: 664396f86d2627b946ce5fef7ebed1217ea492c36385a1f98fd8f987a3fc6567
    tasks.md#normalized: 7099bc3a17bc8714e83c383cc13630bacb687228703b8f089524f1f158638857
    specs/change-series-roadmap/spec.md: 0e04a025a47a8bcaae1b58c6a9c432ef8ba521c6207fd721975ecde6e568dcfe
    specs/kit-protocol-coherence/spec.md: c25c8bbff6e67cddf51fb55f81c67801f2b87cc6164f9a687e9c9593ea9722e9
    specs/rules-hygiene/spec.md: d8f19c3daee2638dc4f0f71b7be15b54268b47a50edefd5320f85aa51a36bdd5
    design.md#axis: 7632ea6704f98047cae57b5bc9c6eb399dea99c58803d143c36527c729c6cda5
    design.md#chosen-variant: 8cb597bbc87b685b12237f3e4f79fedf5dff94a41d8e0337c03bbe3aea869f60
    proposal.md#why: 1296d131f83785fbd9a84db2112fb1ef9daa4cfc0f4b5fad3add48c117ffeef2
    specs/change-series-roadmap/spec.md#requirement:Проверка узла не выписывает второй расчёт статусов: 951e9ecb81ad613cd469395c25d0276f8cbf766fe8a0b66f6014b305050af32a
    specs/kit-protocol-coherence/spec.md#requirement:Копии следующего шага не задают свою пару: b37e00a15b6eea790817575ffb83d07f87452c0606bfabf8d27e5112ce571ab8
    specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу: a6bdc91ed50de064ef32c6ab3b4899aef23003a89d519bb6dbb3b3dfad58d79b
    specs/kit-protocol-coherence/spec.md#requirement:Разбор чужого дефекта не требует сюжета подписи: 37fa6988a773d22aaa04f0b370b866c663cd730b415a2b52863d97a719561480
    specs/kit-protocol-coherence/spec.md#requirement:Создание заявки читает один источник: 463883de6f4a9e4cf593764450a2b56309358ca8315ba5f011885088bc78d149
    specs/rules-hygiene/spec.md#requirement:Рабочий текст описывает действующий порядок: 4efdbfeb2a659f66ca288ea516799044c223d655f357a38560844719b6e3475b
    tasks.md#slice:S1: 0388a70964fcaf510960fed5ac9d6db16c4240a614281e9f571c772d603c5686
    tasks.md#slice:S2: daa107c624519f06e287e991a5e0d91985b958fbf4d9946d207224c214f7ae2a
    tasks.md#slice:S3: 49b93b51c0832db9d39a49bbd9d4b282b0b3583b8b8ae81af1b012f8283586db
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: d81bac424634a0bc8cd7f87bcf929301d95d22c41d8d67147b015645f318f40b
    extend-2: e4f71a8a0f9dc52d631d67b829f2ad0e5f773eda6e9faa59e63894656c6e4e64
    extend-3: 0f25b3ed1a2f3837887c5c96658adcb010d94a33983bc2bb895fb58856da1d06
  promise_unchanged: []
  series_fingerprint:
    series: kit-coherence
    node: 2
    name: kit-skill-collapse
    dependencies: [1]
    dependency_closed: {1: true}
    manual_exception: none
    duplicate_nodes: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: a6c603fb4cdacbeac07d8b1f8639ba810e2d7e18f0047437f97eab67712f71ea
    .cursor/rules/vertical-slices.mdc: 2df09ae1877b9e4781e295933b1b1a43d73908674dc23fea75e5ca47eba566ca
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: ad414598a0d806b2ed8b9da248be57c5cade06be949cb8e76f707c4f6f4f067c
    .cursor/rules/architect-gate.mdc: 921454726e3e99e16572b3c1bf3fe224cec927c95f7428cbf9604447d9140d3d
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: full
    slice-gate-markers: full
    user-task-contract: full
    external-validity: full
    scenario-coverage: full
    code-truth: full
    precedent-regression: modified-requirement
    loop-detection: full
    problem-solution-trace: full
    design-challenge: axis-changed
    quality-control: full
  changed_before_verify:
    - debug.md#without-slice-gate
    - design.md#axis
    - specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу
    - specs/kit-protocol-coherence/spec.md#requirement:Создание заявки читает один источник
    - tasks.md#normalized
---

## Резюме для разработчика

kit-skill-collapse — apply пока нельзя: просмотр ещё не называет старый снимок без отметки рецепта и при открытых работах может предложить сдачу среза.

После уточнений прошлого круга продолжение заявки без списка задач уже спрашивает короткое подтверждение находки, а старый отчёт повтор проверки решения не закрывает. Просмотр вопрос о границе не задаёт. Остались две щели той же нормы просмотра: живое правило старого снимка включает ещё отсутствие отметки рецепта, а фраза «иначе сдача» не отличает открытую приёмку от ещё открытых рабочих задач.

**Следующий шаг:** дописать эти две нормы просмотра и снова сверить изменённый текст.

Постановка по-прежнему сводит следующий шаг, просмотр и рабочие тексты к уже названным хозяевам. Узел 2 серии `kit-coherence` к старту готов: узел 1 закрыт. Этот прогон старт не открывает.

## Что доработать в постановке

### Рекомендации

- Просмотр: старый снимок — это снимок без сумм узлов или без отметки рецепта. Если файлы с тех пор разошлись, шаг ведёт на вход разработки, как уже делает живое правило.
- Просмотр при неясной границе: на закрытие — только без открытых работ и открытых приёмок; если работы среза закрыты и приёмка открыта — сдача среза; если рабочие задачи ещё открыты — вход разработки, где задаётся вопрос.

Равноправной развилки нет. Обе правки — уточнения внутри выбранного подхода.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются тексты комплекта.

**Точки изменения:** навыки исследования, создания, проверки, разработки, просмотра, дописывания и закрытия; стиль вывода; короткий и полный бюджет чата; постоянный протокол сессии; индекс комплекта.

**Что сохраняется:** хозяева цикла, глубины и старта; команда создания рядом с блоком; напоминание без отчёта раз за диалог; вопрос закрытия без отчёта; повтор приёмки тем же полным сообщением; файл журнала агентов на диске; поставка, паспорт и словари.

**Связанные ADR / KB / архив:** ADR-0017, ADR-0021, ADR-0022, ADR-0026, ADR-0042, ADR-0043, ADR-0044, ADR-0033…ADR-0038. Индекса знаний нет.

### К сведению

- Контроль срезов оставил подсказки полноты сверок, порядка и имён. Старт они не держат.
- Архивных каталогов по тем же группам требований больше десяти; явной отмены прежнего договора нет, в решении есть таблица последствий.
- Постоянный контекст сейчас около 26 КБ при потолке 34 КБ.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три маркера среза на месте. `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-26.md`, verdict OK, critical 0, warning 0, suggestion 8. External validity: секции реестра нет, событий из закрытого перечня нет — PASS. User Task Contract: none. Code-truth: имён процедур 1С нет, `openspec/project.md` нет. Precedent: MODIFIED «Создание заявки читает один источник» при архивном ADDED; Blast Radius заполнен, старые исходы сохранены — INFO `precedent-documented`. Бюджет архивов > 10 — INFO `precedent-audit-budget-exceeded`. Серия `kit-coherence` узел 2, зависимость 1 закрыта (`2026-12-25-kit-route-owner`).
- **Layer 2.5 (Loop Detection):** PASS. Записей приёмки среза нет.
- **Layer 3 (Problem-Solution Trace):** PASS. У каждого требования есть сценарий, сценарии названы в срезах. Implementation-leak в THEN нет.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-26.md`. Trigger: axis hash changed. Classifier: G10, G15 — `implementation_invariant`, равноправной развилки нет. Repair Loop запускается.
- **Layer 5 (Implementation Readiness):** PASS. Триггер рискованных задач не сработал. Ручных маркеров конфигуратора нет. Прошлый статус скопирован: изменившиеся задачи — правки текстов навыков.

### Каскад дельты

- **verify_depth:** full.
- **repair_attempt:** 0.
- **changed_before_verify:** debug.md#without-slice-gate; design.md#axis; требование просмотра; требование создания; tasks.md#normalized.
- **reused:** none.
- **escalated:** quality-control и design-challenge.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Classifier: repair, не decision. G10 и G15 закрываются текстом внутри выбранного подхода.

## Источники

- `reports/quality-control-2026-12-26.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/verification-2026-12-25-2.md`
- Алерты: `implementation_invariant`, `precedent-documented`, `precedent-audit-budget-exceeded`
