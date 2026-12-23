---
verify_mode: pre-apply
change: series-workflow-docs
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
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions: []
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - G1
    - G2
    - G3
    - G4
  artifacts_mtime:
    proposal.md: "2026-12-23T09:29:59"
    design.md: "2026-12-23T09:34:47"
    tasks.md: "2026-12-23T09:38:48"
    specs/change-series-roadmap/spec.md: "2026-12-23T09:32:16"
  last_challenge_at: "2026-12-23T09:45:00"
  artifact_hashes:
    proposal.md: 68f2f2c435ca1f75790535ec6061bcf82befb26d6574911f3692c24abcd8f3c8
    design.md: d9050fe9df3d6658c4ff0011f8e79fb7dd09ef83d63af9e0d2193591d42be216
    tasks.md: 418c7617cafc577e1a12079055a4032b0803930844b9119dee6d5ebc595e3da5
    tasks.md#normalized: 418c7617cafc577e1a12079055a4032b0803930844b9119dee6d5ebc595e3da5
    specs/change-series-roadmap/spec.md: 96f806a66d9654c368f80aa417a010531e4b01d6b41be17f4c0ba7965c19770b
    design.md#axis: 3f33bf73f39a7aed12e486dc3adce1e76ed889b6e46eb5baa221fc5847875788
    design.md#chosen-variant: 6864fcb1e06d5395aac1eb95dbf355ce751b5baab74448ebf504abfd2bb8425c
    proposal.md#why: fe58db41cd5fe75c42035084ad45d4101772434f832acded1b183f1c7fd888c1
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: 53bd06b1ad87443955f81d0c5c0fcac5536adb1b562c851f12e9611bd1b97a0e
    specs/change-series-roadmap/spec.md#requirement:Уже настроенный проект переносит старую карту без ручных статусов: 69922c84728122df31b935bd61082c10a5445ddedf52e4fefc7aef8f02d808e4
    specs/change-series-roadmap/spec.md#requirement:Соседние тексты поставки указывают на тот же порядок: bfbca054bac9603abe6c53a032172447fd5318d707ca9b3ce6e0f5bfadafa4a4
    specs/change-series-roadmap/spec.md#requirement:Пользовательский порядок не обещает лишних шагов карты: fa25b2b6a03986ec409677c1e6ff786a167bb4d30799279bc1d9f9b3babb22e1
    tasks.md#slice:S1: b4126ed224c1e33599e604833036a68fe61ae615af56cf659ecd825ebd156bd5
  extend_fingerprints: {}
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
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: cache miss
    slice-gate-markers: cache miss
    user-task-contract: cache miss
    external-validity: cache miss
    scenario-coverage: cache miss
    code-truth: cache miss
    precedent-regression: cache miss
    loop-detection: cache miss
    problem-solution-trace: cache miss
    design-challenge: first verify
    task-readiness: cache miss
    simplicity-check: always recompute
---

## Резюме для разработчика

series-workflow-docs — до apply постановку нужно дописать: в решении краткого старта не хватает шага после закрытия заявки, подтверждения переноса старой карты, терминов словаря как в требованиях и ветки просмотра при нескольких сериях.

Выбранный путь остаётся: полный порядок в кратком старте, короткие указатели в соседних файлах поставки. Задачи уже называют эти факты; короче оказался текст решения.

## Решения до apply

Развилки нет. Пробелы закрываются уточнением уже выбранного порядка, без смены места текстов и без расширения заявки поведения.

## Что меняется в постановке

**Расширение / конфигурация:** тексты поставки, не код 1С.

**Точки изменения:**

- `.cursor/docs/quick-start.md` — секция порядка серии, два входа, хвост ведения по шагам.
- `.cursor/docs/faq-kit.md`, `.cursor/docs/glossary.md`, `AGENTS.md`, `.cursor/docs/kit-template-workflow.md` — короткие указатели.

**Что НЕ меняется:** навыки команд, протокол настройки, поведение реализации одной заявки, обзора и пакетного закрытия; заявка `series-roadmap-status`.

**Связанные ADR / KB / архив:** ADR-0001. Архива возможности `change-series-roadmap` нет.

### К сведению

- В двух таблицах срезов решения внутренние кавычки имени сценария про пример «Денег» ещё отличаются от заголовка требования.
- Открытый вопрос про копирование текстов с `main` на состав секции не влияет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS.
- **Layer 2 (Internal Coherence):** WARNING; QC отчёт: `reports/quality-control-2026-12-23-2.md`. External validity PASS (реестра нет, структурированных событий нет). User Task Contract pre-check: none. Code-truth: технических имён процедур 1С нет. Precedent: только ADDED, архива capability нет.
- **Layer 2.5 (Loop Detection):** PASS. `debug.md` отсутствует, петли нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями; у каждого требования есть сценарии; сценарии названы в `## Slices`; у среза есть рабочие задачи и один accept. Implementation-leak в THEN нет. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 4 (Independent Challenge):** CHALLENGE; отчёт: `reports/design-challenge-2026-12-23.md`; trigger: first verify. Classifier: G1–G4 = `implementation_invariant` (дописка design без смены оси). Repair Loop.
- **Layer 5 (Implementation Readiness):** WARNING; отчёт: `reports/architecture-task-readiness-2026-12-23.md`; trigger: cache miss / `task-readiness` in invalidation_map. Маркеров ручной конфигурации нет. Критерий 7 OK.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все check_id — first verify / cache miss.
- **reused:** none.
- **escalated:** QC S1; design-challenge; task-readiness.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Нет decision-развилки. Repair: G1 хвост после закрытия; G2 подтверждение переноса; G3 словарь; G4 несколько серий на просмотре. Источник: `reports/design-challenge-2026-12-23.md`. Согласованность design короче spec: `reports/architecture-task-readiness-2026-12-23.md` R1.

### Simplicity Check (к сведению)

- `reports/architecture-2026-12-23-series-workflow-docs.md` mode=design: `## Simplicity Check` есть; Why not simpler ссылается на соседнюю заявку и файлы поставки, без `ADR-NNNN` / `путь:строка`.
- `reports/architecture-2026-12-23-slice-decomposition.md` mode=slice-decomposition: `## Simplicity Check` есть; Why not simpler без обязательной ссылки из перечня контроля простоты.

## Источники

- `reports/quality-control-2026-12-23-2.md`
- `reports/design-challenge-2026-12-23.md`
- `reports/architecture-task-readiness-2026-12-23.md`
- алерты: `design-scenario-name-literal` (SUGGESTION), Layer 4 G1–G4, Layer 5 R1
