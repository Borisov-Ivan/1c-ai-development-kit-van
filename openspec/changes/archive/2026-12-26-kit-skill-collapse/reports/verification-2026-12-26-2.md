---
verify_mode: pre-apply
change: kit-skill-collapse
date: 2026-12-26
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  snapshot_recipe: 1
  acceptance_loop_max: 3
  repair_attempt: 0
  closure_rounds:
    - item: G10
      closed_by: "proposal Результат; spec требование просмотра; design BC 7, D11, Risks; tasks S2.11, S2.21"
      advanced: true
    - item: G15
      closed_by: "те же места: три исхода вместо «иначе сдача»"
      advanced: true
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
    proposal.md: "2026-12-26T09:29:49"
    design.md: "2026-12-26T09:29:54"
    tasks.md: "2026-12-26T09:29:57"
    debug.md: "2026-12-26T09:30:41"
    specs/change-series-roadmap/spec.md: "2026-12-25T12:54:12"
    specs/kit-protocol-coherence/spec.md: "2026-12-26T09:29:50"
    specs/rules-hygiene/spec.md: "2026-12-25T12:15:57"
  last_challenge_at: "2026-12-26T09:26:00"
  artifact_hashes:
    proposal.md: d34df6b64f6750d3a2f1c76547fa4ca126185176d01872dfaf2e72d72a5cce77
    design.md: 3a6791a30609aa5707f44976e2216c11b77ebcaa4d3abefa49a738f18824e947
    tasks.md: d7c592b61730897bffc335c2bae57f4fb6b44f565b6fbdcb517525c6d648456a
    debug.md: 2148e9c6dcdecf55f691291cbdcde6ac97242f06fdaa461003daa8ca9dfe6f53
    debug.md#without-slice-gate: c4614734563382e8436659d03809e8165702d0fda9c1c77d3b1b9aede8923fbf
    tasks.md#normalized: d7c592b61730897bffc335c2bae57f4fb6b44f565b6fbdcb517525c6d648456a
    specs/change-series-roadmap/spec.md: 0e04a025a47a8bcaae1b58c6a9c432ef8ba521c6207fd721975ecde6e568dcfe
    specs/kit-protocol-coherence/spec.md: c3de2ba2456fbabe647ddd068d8a2328c9a6dfea119b7e81188930905f0c601f
    specs/rules-hygiene/spec.md: d8f19c3daee2638dc4f0f71b7be15b54268b47a50edefd5320f85aa51a36bdd5
    design.md#axis: c4d65f7c0314d22678df5add92b84f076355684154b0d437fecd4cf8a26e676f
    design.md#chosen-variant: 8cb597bbc87b685b12237f3e4f79fedf5dff94a41d8e0337c03bbe3aea869f60
    proposal.md#why: 1296d131f83785fbd9a84db2112fb1ef9daa4cfc0f4b5fad3add48c117ffeef2
    specs/change-series-roadmap/spec.md#requirement:Проверка узла не выписывает второй расчёт статусов: 951e9ecb81ad613cd469395c25d0276f8cbf766fe8a0b66f6014b305050af32a
    specs/kit-protocol-coherence/spec.md#requirement:Копии следующего шага не задают свою пару: b37e00a15b6eea790817575ffb83d07f87452c0606bfabf8d27e5112ce571ab8
    specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу: 4ce47c4c7de3458c577e8c0834df3f5389386ca7c5a1b9724ed0bddba57b0f61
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
    extend-4: d0d1ca95c4bc6ba2366e55bd49abc3b20c268d2aea854cd15737f6003a449c54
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
  check_cache:
    quality-control@S1-S3: reports/quality-control-2026-12-26.md
    design-challenge@full: reports/design-challenge-2026-12-26.md
    design-challenge@status-view: reports/design-challenge-2026-12-26-2.md
  invalidation_map:
    hygiene-checkboxes: closure
    slice-gate-markers: closure
    user-task-contract: closure
    external-validity: closure
    scenario-coverage: closure
    code-truth: closure
    precedent-regression: modified-requirement
    loop-detection: closure
    problem-solution-trace: closure
    design-challenge: auto-repair-rule-changed
    quality-control: reused-primary
  changed_before_verify:
    - debug.md#without-slice-gate
    - design.md#axis
    - specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу
    - specs/kit-protocol-coherence/spec.md#requirement:Создание заявки читает один источник
    - tasks.md#normalized
  kit_written_nodes:
    - proposal.md#Результат
    - specs/kit-protocol-coherence/spec.md#requirement:Просмотр состояния не пишет суммы и не спрашивает границу
    - design.md#axis
    - tasks.md#S2.11
    - tasks.md#S2.21
---

## Резюме для разработчика

kit-skill-collapse — можно запускать apply.

Следующий шаг после разбора, просмотр состояния и рабочие тексты сходятся к уже названным хозяевам. Просмотр снимок не переписывает и границу не спрашивает: старый снимок без записанных сумм или без пометки, по какому правилу они считались, и пропавший узел ведут на вход разработки. Если работы среза ещё открыты, сдача не предлагается.

**Следующий шаг:** `/opsx:apply kit-skill-collapse`

Серия «целостность кита», шаг 2 в работе: шаг 1 закрыт, шаги 3 и 4 ждут.

Подсказки по полноте сверок старт не держат.

Полный отчёт: openspec/changes/kit-skill-collapse/reports/verification-2026-12-26-2.md

Правки только текстов комплекта: навыки исследования, создания, проверки, разработки, просмотра, дописывания и закрытия, стиль вывода, бюджет чата и индекс. Код конфигурации не затрагивается.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются тексты комплекта.

**Точки изменения:** навыки исследования, создания, проверки, разработки, просмотра, дописывания и закрытия; стиль вывода; короткий и полный бюджет чата; постоянный протокол сессии; индекс комплекта.

**Что сохраняется:** хозяева цикла, глубины и старта; команда создания рядом с блоком; напоминание без отчёта раз за диалог; вопрос закрытия без отчёта; повтор приёмки тем же полным сообщением; файл журнала агентов на диске; поставка, паспорт и словари.

**Связанные ADR / KB / архив:** ADR-0017, ADR-0021, ADR-0022, ADR-0026, ADR-0042, ADR-0043, ADR-0044, ADR-0033…ADR-0038. Индекса знаний нет.

### К сведению

- Подсказки контроля срезов про полноту сверок, порядок и имена старт не держат.
- Архивных каталогов по тем же группам требований больше десяти; явной отмены прежнего договора нет, в решении есть таблица последствий.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три маркера среза на месте. `form_mode: n/a`. После дописки повтор: тот же результат.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-26.md`, verdict OK. Обязательная приёмка срезов не менялась, повторный контроль не запускался. External validity: реестра нет, событий из закрытого перечня нет. User Task Contract: none. Code-truth: имён процедур 1С нет. Precedent: INFO `precedent-documented`, INFO `precedent-audit-budget-exceeded`. Серия `kit-coherence` узел 2, зависимость 1 закрыта.
- **Layer 2.5 (Loop Detection):** PASS. Записей приёмки среза нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Сценарии на месте, implementation-leak нет. Дописка сценарий не добавляла.
- **Layer 4 (Independent Challenge):** APPROVE после закрытия. Полный разбор: `reports/design-challenge-2026-12-26.md` (CHALLENGE, G10 и G15 — `implementation_invariant`). Взгляд на изменённое: `reports/design-challenge-2026-12-26-2.md` (APPROVE). G10 и G15 закрыты текстом и подтверждены. Равноправной развилки нет.
- **Layer 5 (Implementation Readiness):** PASS. Триггер рискованных задач не сработал. Дописка новых задач не добавила.

### Каскад дельты

- **verify_depth:** full.
- **repair_attempt:** 1 круг, в итоге GO сброшен в 0.
- **changed_before_verify:** debug.md#without-slice-gate; design.md#axis; требование просмотра; требование создания; tasks.md#normalized.
- **kit_written:** Результат; требование просмотра; ось design; S2.11; S2.21.
- **views:** полный разбор `design-challenge-2026-12-26.md`; взгляд на норму просмотра `design-challenge-2026-12-26-2.md`. Непросмотренных узлов нет.
- **closure:** G10 и G15 закрыты текстом, круг продвинулся (2 → 0).
- **было → стало:** первый случай неясной границы — «без сумм узлов» → «без сумм узлов или без отметки рецепта»; «иначе сдача» → три исхода (закрытие, сдача при закрытых работах среза, вход разработки при открытых работах).

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Нет. Classifier перевёл G10 и G15 в repair; взгляд подтвердил закрытие.

## Источники

- `reports/quality-control-2026-12-26.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/design-challenge-2026-12-26-2.md`
- `reports/verification-2026-12-26.md`
- Алерты: `implementation_invariant` (закрыт), `precedent-documented`, `precedent-audit-budget-exceeded`
