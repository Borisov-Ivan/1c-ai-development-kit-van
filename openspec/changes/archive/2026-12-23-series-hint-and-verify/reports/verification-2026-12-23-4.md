---
verify_mode: pre-apply
change: series-hint-and-verify
date: 2026-12-23
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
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
  refuted_premises: []
  open_decision_id: null
  decision_round: 2
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-23T15:48:23"
    design.md: "2026-12-23T15:51:01"
    tasks.md: "2026-12-23T15:51:04"
    specs/change-series-roadmap/spec.md: "2026-12-23T15:50:20"
    specs/contract-staleness/spec.md: "2026-12-23T15:48:19"
    specs/pipeline-light-route/spec.md: "2026-12-23T15:50:26"
    debug.md: "2026-12-23T15:50:30"
  last_challenge_at: "2026-12-23T15:58:17+09:00"
  artifact_hashes:
    proposal.md: "c1733b8d07c17c741555e59d6041d38c1266e33eb1dc3edbba10519a80e0ad98"
    design.md: "c3f6d0d0b54d09d2d1ce607617a87e2d85078396be2337dfd74bf14237aaa53e"
    tasks.md: "5df83f2b895c853604e600eeee7403854c25e7a39aee2f81dc838cd9c64a330c"
    tasks.md#normalized: "5df83f2b895c853604e600eeee7403854c25e7a39aee2f81dc838cd9c64a330c"
    specs/change-series-roadmap/spec.md: "f7e9672a163ef22c057bdcc90d4c14c135fda781f0de2f94f00cc6f4e90de163"
    specs/contract-staleness/spec.md: "5c6ad3b087cbc06beba33db0cf7ac855cc763eb891963f4cb9f664311524ca3c"
    specs/pipeline-light-route/spec.md: "4bc30ce77a447dadbdd2aecbb6dcdb0744c1b6b74853337fd7ff2cca451505e1"
    debug.md: "49fc6796a262c2e10e5cde7f8874efe3ea908bdd3706491d3d15a2edd25e80e3"
    debug.md#without-slice-gate: "49fc6796a262c2e10e5cde7f8874efe3ea908bdd3706491d3d15a2edd25e80e3"
    design.md#axis: "1a280c732cf09254352d35b9ea9159b116b365fcbc042c8d157f7607add98fd9"
    design.md#chosen-variant: "d517f958108223574fe75bfae7d6ee5ea27b5b1ee6b4cbe23b355419e4fba932"
    design.md#chosen-level: "844c5c1cacc4a06d1c58ef195d350bcc58cc8f018db72d5b3b6aaab56b2bafed"
    design.md#verify-decisions: "ef951ecc3931666227170bc42b7ebf7ef01f6a30d5464900f05d38f286fb6e0e"
    proposal.md#why: "29f42074b9e818e887fa1fdc27f354bfe6281ecb1e1e99b826bc6a8a4134327a"
    "specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало": "56abaccd2b7d4ddb32a99338a5ae14bad44271bcb6820820f4de1a9539ec1308"
    "specs/change-series-roadmap/spec.md#requirement:Проверка узла серии не пускает в разработку раньше времени": "d3f8cbeaee5505ab5cdfccb7e7656352f01f9344311071b05e7dd370a424d447"
    "specs/contract-staleness/spec.md#requirement:Совпадение узлов не останавливает разработку": "61f6b9496b501be802dea3ac4fc315baab2aba7375c743eb21c641f8015eb1e3"
    "specs/pipeline-light-route/spec.md#requirement:Замена значения проходит без проверки": "298337e5d7b62273772654d907824cc38e81c206eb41678a1ef8c1d4bab5fc53"
    "specs/pipeline-light-route/spec.md#requirement:Починка с прежним результатом идёт на реализацию": "411f683cfaccf23fc6669683738a426da4dda32d302918923dbae89e8b2e9a2b"
    tasks.md#slice:S1: "073fd5561458ae50c7297f2ca2ee6049400b278b9828e99922ffaf2f5a89b41c"
    tasks.md#slice:S2: "021186cd5041ca6c7d7155c7a5f1e9890a0b8f6e1728af90d42eee707f5c143c"
  extend_fingerprints:
    "debug.md#Extend — 2026-12-23": "579e584027b2f7da47b39e330d978b2266139053809cd8dd922cb6b9dae1639e"
    "debug.md#Extend — 2026-12-23 repair": "c14380183553c7687633b3b21a3dfac76fa5e42eb7d189cffb43fd01acd7c9f6"
    "debug.md#Extend — 2026-12-23 repair-2": "583829926ac03c74971563cdf1262e780fcba061ab817b6f5b00f693429fcbc1"
  promise_unchanged: []
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints:
    verify_blocks_unready_node: "d0f7a7ed0326afdee6fc17c88eb8d548116f135af76a2cffd00adc049bec5189"
    duplicate_name_asks_series: "d675da1a660624c4c204a99d6185c1ae4ad331ba1a379f9d381ee7a4a4d274ff"
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: "64eb803c863ebb0571e26b932a2fb3cee5bf930b2f6f9c4d0c004fe93925743d"
    .cursor/rules/vertical-slices.mdc: "8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/code-truth-gate.mdc: "19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: tasks-changed
    slice-gate-markers: tasks-changed
    user-task-contract: tasks-changed
    external-validity: repair-extend
    scenario-coverage: new-spec-and-scenarios
    code-truth: tasks-changed
    precedent-regression: pipeline-and-contract-staleness-modified
    loop-detection: third-extend
    problem-solution-trace: why-unchanged-spec-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: layer-reports-only
---

## Резюме для разработчика

series-hint-and-verify — apply пока нельзя: не удалось автоматически дописать постановку за 2 итерации.

План по-прежнему такой: разбор сам подсказывает серию, а проверка шага серии не пускает в разработку, пока шаг нельзя начинать. После двух дописок соседние правила проверки всё ещё могут ответить ждущему шагу, что разработку можно начинать, либо загнать уже разрешённый шаг в полный разбор из-за одной замены значения.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока шаг нельзя начинать. Если одно имя заявки стоит в нескольких сериях, проверка называет их и спрашивает, какую смотреть; до ответа разработку не начинают.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются навыки кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — разбор подсказывает серию, когда работу нельзя вести одной заявкой.
- `.cursor/skills/openspec-verify-change/SKILL.md` — прямая проверка узла читает карту и не разрешает разработку, пока шаг нельзя начинать.

**Что НЕ меняется:** реализация одной заявки каталог серий не открывает; просмотр с именем карту не открывает.

**Связанные ADR / KB / архив:** ADR-0033…ADR-0037 сохраняются. Вторая фраза Decision 4 архива `2026-12-23-series-roadmap-status` отменяется разделом Blast Radius. Базы знаний нет.

### К сведению

- Маркеров ручной конфигурации 1С нет.
- Предпосылки двух закрытых решений не опровергнуты.
- Третья автоматическая дописка не запускалась: лимит внутренних правок исчерпан.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1:** PASS. Чекбоксы, маркеры срезов и ограждения на месте. `form_mode: n/a`.
- **Layer 2:** WARNING. QC `reports/quality-control-2026-12-23-4.md`: S1 reused; S2 33/33. Прошлые A1–A5 закрыты. Новые B1 и B2 — тот же обход, что G17. User Task Contract: none. Precedent: `precedent-documented` для изменённых требований `contract-staleness` и `pipeline-light-route`; требование «Проверка после замены значения не уходит в полный разбор» в дельту не вошло. External validity: PASS. Code-truth: символов BSL нет, пути навыков существуют.
- **Layer 2.5:** PASS. Slice Gate Decisions нет. PatchRounds=3, темы с идентичностью, запасной стоп не сработал. На входе прохода TopicReopen < 2.
- **Layer 3:** PASS. 37 сценариев названы в `## Slices`. implementation-leak нет. Why покрыт требованиями.
- **Layer 4:** CHALLENGE. `reports/design-challenge-2026-12-23-4.md`. Classifier: G5, G9, G17, G19 держат S2 и закрываются текстом; G6 и G18 старт не держат. Равноправных путей нет. Premise conflicts нет. Цитаты `verify:194`, `verify:500`, `verify:116`, `route:52`, `design.md:43` сверены.
- **Layer 5:** WARNING. `reports/architecture-task-readiness-2026-12-23-4.md`. ГОТОВО С ЗАМЕЧАНИЯМИ. Прошлые G3 и G4 закрыты. Новый G5 — пятый пункт S2.8 не ограничен найденным узлом. Критерий 7 OK. Simplicity Check у отчёта исследования есть; у разбора и готовности не требуется.

### Классификация Repair Loop

Repair only. Decision нет. `repair_attempt` 2, блокеры текста остались → terminal, третья internal repair-from-verify не запускается.

### Авто-исправлено (Layer 1)

не применялось

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23-4.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23-4.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23-4.md`
- Алерты: implementation_invariant G5 G9 G17 G19, QC B1 B2
