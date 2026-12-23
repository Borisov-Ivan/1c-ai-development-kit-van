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
  repair_attempt: 1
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
    proposal.md: "2026-12-23T15:37:03"
    design.md: "2026-12-23T15:38:35"
    tasks.md: "2026-12-23T15:38:50"
    specs/change-series-roadmap/spec.md: "2026-12-23T15:37:06"
    specs/contract-staleness/spec.md: "2026-12-23T15:38:32"
    debug.md: "2026-12-23T15:38:39"
  last_challenge_at: "2026-12-23T15:45:21+09:00"
  artifact_hashes:
    proposal.md: "392ec8e25d7c20a74f1ce5fec4d44c18a38f12a056f46a8b59c10248d0debd49"
    design.md: "4070841c60fd8f287f04621caa641fa3c64a3f07501e9952b8407c7ef70d806b"
    tasks.md: "3f769609ef0b76af549d83574e6721dd1616b12e839fe8012c0f1766afbf6d93"
    tasks.md#normalized: "3f769609ef0b76af549d83574e6721dd1616b12e839fe8012c0f1766afbf6d93"
    specs/change-series-roadmap/spec.md: "f474714b463ca5d581eac0dfc7b20f07aa432714f0c22d2992261d9d83c43ff4"
    specs/contract-staleness/spec.md: "2ac049bb4150b9949d48e9a10903029d5b3f4f96731711365954eca3195d3051"
    debug.md: "6706b48320a4b795a23a887b68701bbe2640a8b798b74f32e9abe0cb6fecadf9"
    debug.md#without-slice-gate: "6706b48320a4b795a23a887b68701bbe2640a8b798b74f32e9abe0cb6fecadf9"
    design.md#axis: "137403fc239baefa6370fabeb163449ca13744e35abea5dc70dc7b942bc41659"
    design.md#chosen-variant: "d517f958108223574fe75bfae7d6ee5ea27b5b1ee6b4cbe23b355419e4fba932"
    design.md#chosen-level: "844c5c1cacc4a06d1c58ef195d350bcc58cc8f018db72d5b3b6aaab56b2bafed"
    design.md#verify-decisions: "ef951ecc3931666227170bc42b7ebf7ef01f6a30d5464900f05d38f286fb6e0e"
    proposal.md#why: "29f42074b9e818e887fa1fdc27f354bfe6281ecb1e1e99b826bc6a8a4134327a"
    "specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало": "56abaccd2b7d4ddb32a99338a5ae14bad44271bcb6820820f4de1a9539ec1308"
    "specs/change-series-roadmap/spec.md#requirement:Проверка узла серии не пускает в разработку раньше времени": "e35afca811a5473724841307c88d67327d68fe6379e9e10ffbcb790ee366810e"
    "specs/contract-staleness/spec.md#requirement:Совпадение узлов не останавливает разработку": "a5ccb6d49d7337ba023110ca99bf45e170080a6275d4bb92acb33863e549b406"
    tasks.md#slice:S1: "073fd5561458ae50c7297f2ca2ee6049400b278b9828e99922ffaf2f5a89b41c"
    tasks.md#slice:S2: "89bb98e393929730ea9d64825eb56ed13677bc761e271a1eb1ccf42f1d5c4e0e"
  extend_fingerprints:
    "debug.md#Extend — 2026-12-23": "579e584027b2f7da47b39e330d978b2266139053809cd8dd922cb6b9dae1639e"
    "debug.md#Extend — 2026-12-23 repair": "c14380183553c7687633b3b21a3dfac76fa5e42eb7d189cffb43fd01acd7c9f6"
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
    precedent-regression: contract-staleness-modified
    loop-detection: second-extend
    problem-solution-trace: why-unchanged-spec-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: layer-reports-only
---

## Резюме для разработчика

series-hint-and-verify — постановку дописываю сам: выбранный подход не меняется, в тексте остались места, где запрет старта можно обойти соседним правилом.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока шаг нельзя начинать. Если одно имя заявки стоит в нескольких сериях, проверка называет их и спрашивает, какую смотреть; до ответа разработку не начинают.

План дописывает навык разбора и навык проверки. Код конфигурации не меняется.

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

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1:** PASS.
- **Layer 2:** WARNING. QC `reports/quality-control-2026-12-23-3.md`: S1 reused; S2 WARNING A1 (закрытие не должно терять показ доступных шагов), A2 (отпечаток не ограничен открытой рабочей задачей). A3–A5 SUGGESTION. User Task Contract: none. Precedent: `precedent-documented` для `contract-staleness` и Decision 4. External validity: PASS.
- **Layer 2.5:** PASS. Slice Gate Decisions нет. PatchRounds=2. TopicReopen < 2.
- **Layer 3:** PASS. 15 сценариев названы в `## Slices`. implementation-leak нет.
- **Layer 4:** CHALLENGE. `reports/design-challenge-2026-12-23-3.md`. Classifier: G5, G6, G7, G11, G15, G17, G18 — `implementation_invariant`. Равноправных путей нет. Premise conflicts нет.
- **Layer 5:** WARNING. `reports/architecture-task-readiness-2026-12-23-3.md`. ГОТОВО С ЗАМЕЧАНИЯМИ. Прошлый блокер поля снимка закрыт. G3 и G4 — те же A1 и A2, не блокер записи навыков.

### Классификация Repair Loop

Repair only. Decision нет. `repair_attempt` 1 → вторая internal repair-from-verify, затем повторная проверка.

### Авто-исправлено (Layer 1)

не применялось

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23-3.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23-3.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23-3.md`
- Алерты: implementation_invariant G5 G6 G7 G11 G15 G17 G18, QC A1 A2
