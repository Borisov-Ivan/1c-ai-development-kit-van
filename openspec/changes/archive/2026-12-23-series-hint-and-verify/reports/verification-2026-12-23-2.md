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
  layer_5_implementation_readiness: FAIL
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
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
    proposal.md: "2026-12-23T14:49:54"
    design.md: "2026-12-23T14:51:25"
    tasks.md: "2026-12-23T14:51:52"
    specs/change-series-roadmap/spec.md: "2026-12-23T14:50:10"
    debug.md: "2026-12-23T14:51:45"
  last_challenge_at: "2026-12-23T15:50:00+09:00"
  artifact_hashes:
    proposal.md: "1d2a508f8c77793027f571fb8ba37919810a7fcb4e583d143681332aed3461a1"
    design.md: "c096fe19245c7982bdde99a412c4944107dbbb59f535ef61ef51065b362a0267"
    tasks.md: "d3e72461806f3834d5600a8404b6660a1ba56756ad7ca86e64fcaf864f597512"
    tasks.md#normalized: "d3e72461806f3834d5600a8404b6660a1ba56756ad7ca86e64fcaf864f597512"
    specs/change-series-roadmap/spec.md: "ccd5dc94cf0c51445ecfa8ace84685b0cc22fd220af9fa8b502c2b613ada54b3"
    debug.md: "e930e4cf04216e6d21ecf5147160d0c428b72a0803183bf93fc479678cbfe7a1"
    debug.md#without-slice-gate: "e930e4cf04216e6d21ecf5147160d0c428b72a0803183bf93fc479678cbfe7a1"
    design.md#axis: "a51fe3a93b4d8af12fd1bbdb16f42b8f6738003d08603b9e563ba41fd0a218b9"
    design.md#chosen-variant: "d517f958108223574fe75bfae7d6ee5ea27b5b1ee6b4cbe23b355419e4fba932"
    design.md#chosen-level: "844c5c1cacc4a06d1c58ef195d350bcc58cc8f018db72d5b3b6aaab56b2bafed"
    design.md#verify-decisions: "ef951ecc3931666227170bc42b7ebf7ef01f6a30d5464900f05d38f286fb6e0e"
    proposal.md#why: "29f42074b9e818e887fa1fdc27f354bfe6281ecb1e1e99b826bc6a8a4134327a"
    "specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало": "56abaccd2b7d4ddb32a99338a5ae14bad44271bcb6820820f4de1a9539ec1308"
    "specs/change-series-roadmap/spec.md#requirement:Проверка узла серии не пускает в разработку раньше времени": "7496b3fbb45432be6c49bdbe995eefaeb331f3bb546628fb1d585bf9f190e475"
    tasks.md#slice:S1: "073fd5561458ae50c7297f2ca2ee6049400b278b9828e99922ffaf2f5a89b41c"
    tasks.md#slice:S2: "e7d975ef271f0173d02b1b29117cdf4c3277356e9160ca671dd8e9c3820dee4d"
  extend_fingerprints:
    "debug.md#Extend — 2026-12-23": "579e584027b2f7da47b39e330d978b2266139053809cd8dd922cb6b9dae1639e"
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
    hygiene-checkboxes: axis-and-tasks-changed
    slice-gate-markers: tasks-changed
    user-task-contract: tasks-changed
    external-validity: extend-recorded-answer
    scenario-coverage: new-scenario
    code-truth: tasks-changed
    precedent-regression: axis-changed
    loop-detection: extend-present
    problem-solution-trace: why-and-spec-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: no-new-reports
---

## Резюме для разработчика

series-hint-and-verify — постановку дописываю сам: выбранный подход не меняется, в тексте остались фразы, которые нельзя выполнить вместе.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока шаг нельзя начинать. Если одно имя заявки стоит в нескольких сериях, проверка называет их и спрашивает, какую смотреть; до ответа разработку не начинают.

План дописывает навык разбора и навык проверки. Код конфигурации не меняется.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются навыки кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — разбор подсказывает серию, когда работу нельзя вести одной заявкой, и папку без отдельного подтверждения не пишет.
- `.cursor/skills/openspec-verify-change/SKILL.md` — прямая проверка узла читает карту и не разрешает разработку, пока шаг нельзя начинать.
- Шаблоны ответа проверки — видно место шага и причину запрета.

**Что НЕ меняется:** реализация одной заявки каталог серий не открывает; просмотр с именем карту не открывает; краткий старт этой заявкой не правится.

**Связанные ADR / KB / архив:** ADR-0033…ADR-0037 сохраняются. Вторая фраза Decision 4 архива `2026-12-23-series-roadmap-status` отменяется разделом Blast Radius. Исключение прямой проверки из тихого повтора для узла серии дописывается в Blast Radius и в дельту `contract-staleness`. Базы знаний нет.

### К сведению

- Маркеров ручной конфигурации 1С нет. «Шаг в Конфигураторе» — вид узла серии.
- Секции внешнего контракта нет, нового структурированного события нет.
- Предпосылки двух закрытых решений не опровергнуты.
- Опора на прошлый контроль среза подсказки: `reports/quality-control-2026-12-23.md`.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы, slice-gate, fences на месте. `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-23-2.md`. S1 reused. S2 WARNING A1 (фраза S2.8 про отсутствующее поле снимка не ограничена узлом серии). A2/A3 SUGGESTION. User Task Contract pre-check: none. Code-truth: символов BSL нет, пути навыков существуют. Precedent: дельта ADDED; отмена второй фразы Decision 4 закрыта Blast Radius — `precedent-documented`. Исключение ADR-0020 ещё не записано в Blast Radius — уходит в repair вместе с G11, не в decision. External validity: PASS, реестра нет. manual-config: маркеров настройки 1С нет. Loop: AcceptLoop=0, PatchRounds=1, TopicReopen нет.
- **Layer 2.5 (Loop Detection):** PASS.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт двумя Requirement, у каждого есть Scenario, 9 сценариев названы в `## Slices`, у срезов есть рабочие задачи и один accept. implementation-leak нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-23-2.md`. Trigger: axis hash changed, новый сценарий, ответ заказчика изменил правило одинакового имени. Classifier: открытые G4, G5, G6, G7, G11, G12, G13, G14, G15, G16 — `implementation_invariant`, равноправных путей нет, вопроса заказчику нет. G1, G2, G3, G8, G9, G10 закрыты текстом. Premise conflicts нет.
- **Layer 5 (Implementation Readiness):** FAIL. Отчёт: `reports/architecture-task-readiness-2026-12-23-2.md`. Вердикт НЕ ГОТОВО, blocking G2 (та же фраза S2.8). Прошлый G1 закрыт текстом. Критерий 7 OK.

### Классификация Repair Loop

Repair only. Decision нет. `repair_attempt` 0 → internal repair-from-verify, затем повторная проверка.

### Каскад дельты

- **verify_depth:** full. Ось изменилась, добавлен сценарий «Граница среза каталог серий не открывает», ответ заказчика изменил правило одинакового имени.
- **recomputed:** все check_id.
- **reused:** slice-coherence S1.
- **escalated:** design-challenge; task-readiness; QC S2.

### Авто-исправлено (Layer 1)

не применялось

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23-2.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23-2.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23-2.md`
- Алерты: implementation_invariant G4 G5 G6 G7 G11 G12 G13 G14 G15 G16, task-readiness G2, QC A1
