---
verify_mode: pre-apply
change: series-workflow-docs
date: 2026-12-23
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
  parent_verification: reports/verification-2026-12-23.md
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: incremental
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-23T09:29:59"
    design.md: "2026-12-23T09:47:46"
    tasks.md: "2026-12-23T09:38:48"
    specs/change-series-roadmap/spec.md: "2026-12-23T09:32:16"
    debug.md: "2026-12-23T09:47:48"
  last_challenge_at: "2026-12-23T09:46:00"
  artifact_hashes:
    proposal.md: 68f2f2c435ca1f75790535ec6061bcf82befb26d6574911f3692c24abcd8f3c8
    design.md: c9a558943dbbb30d575da1445f5091233d5be376b3a3c783e90140da16548f1b
    tasks.md: 418c7617cafc577e1a12079055a4032b0803930844b9119dee6d5ebc595e3da5
    tasks.md#normalized: 418c7617cafc577e1a12079055a4032b0803930844b9119dee6d5ebc595e3da5
    specs/change-series-roadmap/spec.md: 96f806a66d9654c368f80aa417a010531e4b01d6b41be17f4c0ba7965c19770b
    debug.md: 123bbdb0c5eec467c286417f58683bb6481b37c0dbbdd1b625932183ca741498
    debug.md#without-slice-gate: 123bbdb0c5eec467c286417f58683bb6481b37c0dbbdd1b625932183ca741498
    design.md#axis: 6762f1d58b1c52312d98a23a82ba1dd81e5f3e136f510c48ee7a86ec5aee0a01
    design.md#chosen-variant: 6864fcb1e06d5395aac1eb95dbf355ce751b5baab74448ebf504abfd2bb8425c
    proposal.md#why: fe58db41cd5fe75c42035084ad45d4101772434f832acded1b183f1c7fd888c1
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: 53bd06b1ad87443955f81d0c5c0fcac5536adb1b562c851f12e9611bd1b97a0e
    specs/change-series-roadmap/spec.md#requirement:Уже настроенный проект переносит старую карту без ручных статусов: 69922c84728122df31b935bd61082c10a5445ddedf52e4fefc7aef8f02d808e4
    specs/change-series-roadmap/spec.md#requirement:Соседние тексты поставки указывают на тот же порядок: bfbca054bac9603abe6c53a032172447fd5318d707ca9b3ce6e0f5bfadafa4a4
    specs/change-series-roadmap/spec.md#requirement:Пользовательский порядок не обещает лишних шагов карты: fa25b2b6a03986ec409677c1e6ff786a167bb4d30799279bc1d9f9b3babb22e1
    tasks.md#slice:S1: b4126ed224c1e33599e604833036a68fe61ae615af56cf659ecd825ebd156bd5
  extend_fingerprints:
    "Extend — 2026-12-23": 8cc7efa8da1fbfd47f4928d2eae1031749c2e69a5cd603d3d35ade5a496431bc
  promise_unchanged: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: 64eb803c863ebb0571e26b932a2fb3cee5bf930b2f6f9c4d0c004fe93925743d
    .cursor/rules/vertical-slices.mdc: 8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
  check_cache:
    scenario-coverage@S1: reused quality-control-2026-12-23-2
    task-readiness@S1: reused architecture-task-readiness-2026-12-23; R1 closed by design repair
  invalidation_map:
    design-challenge: not rerun; named topics clarified
    hygiene-checkboxes: recheck after design edit
    external-validity: recheck; no ledger event
---

## Резюме для разработчика

series-workflow-docs — можно запускать apply.

**Следующий шаг:** `/opsx:apply series-workflow-docs`

План дописывает в краткий старт полный порядок серии: новый проект и уже настроенный проект со старой картой, затем ведение большой задачи по шагам. Соседние тексты поставки только указывают на этот порядок. Команды не меняются.

Подправил в постановке: в решении явно записаны просмотр доступных шагов после закрытия одной заявки, подтверждение переноса старой карты и термины словаря.

Тексты называют, какую поставку копировать. Окончательной копией для `main` их считать после приёмки поведения карт серий.

## Что изменилось с прошлого прогона

**Изменившиеся входы:** `design.md` (решения и контракт поведения), появился `debug.md`. Требования, задачи и причина не менялись. Выбранный вариант реализации тот же.

**Пересчитанные контроли:** гигиена, внешняя валидность, связи причины и требований, закрытие четырёх уточнений текста решения.

**Переиспользованные результаты:** контроль единственного среза (`reports/quality-control-2026-12-23-2.md`); готовность задач (`reports/architecture-task-readiness-2026-12-23.md`). Повторный независимый разбор не назначался: дописка уточнила уже названные темы при том же порядке.

### Подправил в постановке

В решении краткого старта дописаны шаг после закрытия заявки, подтверждение переноса старой карты, термины словаря и ветка просмотра при нескольких сериях. Кавычки имени сценария про пример «Денег» в таблицах срезов выровнены с требованием.

### К сведению

Опора на прошлый контроль среза S1: взят результат `reports/quality-control-2026-12-23-2.md`, новый полный контроль с нуля не создавался. Замечание про кавычки в таблицах решения закрыто правкой.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS.
- **Layer 2 (Internal Coherence):** PASS. Опора на прошлый контроль среза S1: `reports/quality-control-2026-12-23-2.md`. Primary и набор сценариев не менялись. `design-scenario-name-literal` закрыт. External validity PASS. User Task Contract: none. Code-truth: имён процедур 1С нет. Precedent: только ADDED.
- **Layer 2.5 (Loop Detection):** PASS. Тематический стоп и запасной счёт правок не сработали.
- **Layer 3 (Problem-Solution Trace):** PASS.
- **Layer 4 (Independent Challenge):** APPROVE после repair. Отчёт: `reports/design-challenge-2026-12-23.md`. G1–G4 закрыты текстом design. Повторный вызов не запускался.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт переиспользован: `reports/architecture-task-readiness-2026-12-23.md`. R1 закрыт той же допиской. Критерий 7 без SUBOPTIMAL.

### Каскад дельты

- **verify_depth:** incremental (дописка уточнила уже названные темы).
- **recomputed:** hygiene, external-validity, problem-solution-trace, закрытие G1–G4.
- **reused:** scenario-coverage@S1, task-readiness@S1.
- **escalated:** none на повторном проходе.

### Авто-исправлено (Layer 1)

не применялось

### Premise conflicts

В отчётах этого прогона секции `## Premise conflicts` нет.

## Источники

- parent: `reports/verification-2026-12-23.md`
- `reports/quality-control-2026-12-23-2.md`
- `reports/design-challenge-2026-12-23.md`
- `reports/architecture-task-readiness-2026-12-23.md`
