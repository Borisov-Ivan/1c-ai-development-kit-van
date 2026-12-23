---
verify_mode: pre-apply
change: series-hint-and-verify
date: 2026-12-23
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_3_problem_solution: PASS
  layer_2_5_loop_detection: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: WARNING
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 2
  accepted_tasks: []
  closed_decisions:
    - id: verify_blocks_unready_node
      summary: "Проверка постановки узла серии не разрешает разработку, пока шаг ещё нельзя начинать. Показ статуса без запрета старта отклонён."
      closed_at: "2026-12-23T14:14:00+09:00"
      source: explore-user-answer
      confirmed_by: user
      premise:
        claim: "Проверка постановки сейчас читает только файлы одной заявки и паспорт. Прошлая работа серии оставила соседние узлы вне этой проверки."
        anchor: "openspec/changes/archive/2026-12-23-series-roadmap-status/design.md:77"
    - id: duplicate_name_asks_series
      summary: "Если то же имя папки записано у узлов нескольких серий, проверка называет эти серии и спрашивает, какую проверять. До ответа разработку не начинать. После выбора действует правило одной серии. Карта не меняется."
      closed_at: "2026-12-23T14:50:50+09:00"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "Создание и закрытие при нескольких сериях с тем же именем называют серии и ждут выбора одной. Прежний план проверки старт в этом случае не запрещал."
        anchor: ".cursor/skills/openspec-new-change/SKILL.md:185"
    - id: one_name_one_series
      summary: "Имя заявки стоит только в одной серии. Занятое имя не записывают и выбирают другое свободное. Проверка серию не спрашивает, разработку не разрешает и карту не меняет. Заменяет решение спрашивать, какую серию проверять."
      closed_at: "2026-12-23T16:11:00+09:00"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "Сейчас одно текущее имя проверяется только внутри одной серии. Между сериями повтор имени допускается."
        anchor: "openspec/changes/archive/2026-12-23-series-roadmap-status/design.md:121"
  refuted_premises: []
  open_decision_id: null
  decision_round: 3
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - modified-create-omits-old-series-choice-scenario
  artifacts_mtime:
    proposal.md: "2026-12-23T17:03:00"
    design.md: "2026-12-23T17:02:59"
    tasks.md: "2026-12-23T17:03:18"
    specs/change-series-roadmap/spec.md: "2026-12-23T17:03:27"
    specs/contract-staleness/spec.md: "2026-12-23T17:01:23"
    specs/pipeline-light-route/spec.md: "2026-12-23T17:01:21"
    debug.md: "2026-12-23T17:05:35"
  last_challenge_at: "2026-12-23T17:20:00+09:00"
  artifact_hashes:
    proposal.md: "4de34d00f687c7fc9441279b2188cfb15d7a33a493abafac2d24f419f9a566d4"
    design.md: "d4f326579ad362a6f4965bb250db86ada5626e898fca2f9de0dffaa9b5e0637b"
    tasks.md: "3a689290537c13ca96bed21b610ae0f9affa9719ffb61fdf0a42dcfd8b1a5a90"
    tasks.md#normalized: "3a689290537c13ca96bed21b610ae0f9affa9719ffb61fdf0a42dcfd8b1a5a90"
    specs/change-series-roadmap/spec.md: "a97d6800278aaffa9021d77dd873c861d336d40f44876c75bc0e5bdce07b834b"
    specs/contract-staleness/spec.md: "e4eeb34ed6de11beb8bf9a620ec27f9c67c4ce12a0edd859c930c7adf5113f2c"
    specs/pipeline-light-route/spec.md: "41f3052cba5bb64115e9123b65d45c36e73910cc25d7160756d62912026ada41"
    debug.md: "1b6ea49ee5f15d3a02be7c1296d60ebdf2a0e7c6f56cfde33be293ca8ce82e2c"
    debug.md#without-slice-gate: "1b6ea49ee5f15d3a02be7c1296d60ebdf2a0e7c6f56cfde33be293ca8ce82e2c"
  extend_fingerprints: {}
  promise_unchanged: []
  external_contract_digest: "655c7fd1dedf35249530257bc2c7f8687f0e0f9d871ab1e315c32de05a35d02d"
  decision_fingerprints:
    verify_blocks_unready_node: "d0f7a7ed0326afdee6fc17c88eb8d548116f135af76a2cffd00adc049bec5189"
    duplicate_name_asks_series: "d675da1a660624c4c204a99d6185c1ae4ad331ba1a379f9d381ee7a4a4d274ff"
    one_name_one_series: "pending-recompute"
  rules_versions: {}
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: tasks-changed
    slice-gate-markers: tasks-changed
    user-task-contract: tasks-changed
    external-validity: repair-extend
    scenario-coverage: spec-and-tasks-changed
    code-truth: kit-paths
    precedent-regression: modified-requirements
    loop-detection: resolved-redesign
    problem-solution-trace: spec-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: layer-reports-only
---

## Резюме для разработчика

series-hint-and-verify — apply пока нельзя: не удалось автоматически дописать постановку за 2 итерации.

**Следующий шаг:** опишите в чате, как поступить, или `/opsx:extend series-hint-and-verify`.

План такой: разбор сам подсказывает серию, проверка шага серии не пускает в разработку, пока шаг нельзя начинать, одно имя заявки стоит только в одной серии. После двух дописок обычный путь уже сходится: исследование шага называет имя папки, создание его берёт, проверка находит шаг. Не закрыт перенос требований: в основных требованиях создания остался сценарий, где после выбора серии при том же имени создание продолжается. Дельта этот сценарий не переписывает, поэтому закрытие заявки такую постановку не примет, а рядом могут остаться два противоположных правила.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока шаг нельзя начинать. Одно имя заявки стоит только в одной серии; серию не спрашивают.

## Что доработать в постановке

### Рекомендации

- **Сценарий выбора серии в требованиях создания:** в основных требованиях есть сценарий «После выбора серии при совпадении имени карту не меняют». Дельта меняет то же требование и добавляет новый сценарий про занятое имя, но старый сценарий выбора серии не переписывает. Нужно оставить то же название и новый исход: каталог не создают, узел не пишут, карту не меняют; выход — другое свободное имя в разборе. Затем назвать этот сценарий в срезе записи имени.
- **Другое имя после исследования шага:** если заявку шага создают под другим именем, один текст велит обновить имя этого шага, а сохранённый сценарий пишет новый узел. Нужно считать исследование шага указанием узла и не писать новый узел.
- **Мелочи текста:** имя из темы в навыке разбора, шаг серии в файле передачи, окно сверки у тихого ответа, заголовок решения про вход в разработку. Тексты двух ADR обновляются при закрытии заявки.

Равноправных продуктовых развилок нет. Закрытые решения человека не меняются.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются навыки кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — разбор подсказывает серию; исследование шага читает имя папки из очереди и называет его в команде создания; занятое имя в другую серию не записывают.
- `.cursor/skills/openspec-verify-change/SKILL.md` — прямая проверка узла читает карту и не разрешает разработку, пока шаг нельзя начинать.
- `.cursor/skills/openspec-new-change/SKILL.md` — имя ищут до каталога; заявка исследованного шага создаётся под именем шага; занятое чужое имя не записывают.

**Что НЕ меняется:** реализация одной заявки каталог серий не открывает; просмотр с именем карту не открывает; тексты краткого старта эта работа не меняет.

**Связанные ADR / KB / архив:** ADR-0033…ADR-0037 сохраняются. Вторая фраза Decision 4 архива `2026-12-23-series-roadmap-status` отменяется разделом радиуса отмены. ADR-0020 сохраняется для входа в разработку, границы среза и закрытия; прямая проверка узла — узкое исключение. Базы знаний нет.

### К сведению

- Маркеров ручной конфигурации 1С нет.
- Предпосылки двух действующих закрытых решений не опровергнуты.
- Третья автоматическая дописка не запускалась: лимит внутренних правок исчерпан.
- Предупреждения проверки дельт про длинный текст требований apply не держат.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1:** PASS. Чекбоксы, маркеры срезов и ограждения на месте. `form_mode: n/a`. Все рабочие задачи `[ ]`.
- **Layer 2:** WARNING. QC `reports/quality-control-2026-12-23-7.md`: S1 reused; S2 37/37; S3 22/22. D1–D7 закрыты. Новое E1 — другое имя после исследования шага. User Task Contract: none. Precedent: `precedent-documented` для MODIFIED требований создания, узлов карты, совпадения узлов, замены значения, починки и короткой проверки. External validity: PASS, `EC-one-name-one-series` confirmed. Code-truth: символов BSL нет, пути навыков существуют. `openspec validate`: ERROR — MODIFIED «Создание заявки карту молча не меняет» опускает сценарий «После выбора серии при совпадении имени карту не меняют».
- **Layer 2.5:** PASS. Slice Gate Decisions нет. Петля ранее разобрана `reports/architecture-loop-redesign-2026-12-23.md` и ответом человека про одно имя. TopicReopen на этом проходе не растёт.
- **Layer 3:** PASS. 63 сценария дельты названы в `## Slices` и в задачах. implementation-leak нет. Why покрыт требованиями. Сирота покрытия — сценарий основной спеки, которого нет в MODIFIED-блоке дельты.
- **Layer 4:** CHALLENGE. `reports/design-challenge-2026-12-23-7.md`. Classifier: G30 держит S3 и закрывается текстом дельты; хвосты G25, G27, G29, G31 старт не держат. Равноправных путей нет. Premise conflicts нет. Цитаты `main-series:196-199`, `delta-series:113`, вывод `openspec validate` сверены.
- **Layer 5:** WARNING. `reports/architecture-task-readiness-2026-12-23-7.md`. ГОТОВО. Прошлый G15 закрыт. Новый G25 WARNING — другое имя после исследования. G24/G29 ADR отложены на закрытие. Критерий 7 OK.

### Классификация Repair Loop

Repair only. Decision нет. G30 и E1 — `implementation_invariant`. `repair_attempt` 2, блокеры текста остались → terminal, третья internal repair-from-verify не запускается.

### Авто-исправлено (Layer 1)

не применялось

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23-7.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23-7.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23-7.md`
- Алерты: G30 omitted main scenario; QC E1 other name after researched step; `openspec validate` MODIFIED omits scenario
