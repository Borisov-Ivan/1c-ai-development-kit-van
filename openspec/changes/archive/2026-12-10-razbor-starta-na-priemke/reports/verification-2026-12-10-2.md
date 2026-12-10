---
verify_mode: pre-apply
change: razbor-starta-na-priemke
date: 2026-12-10
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: SKIPPED-novelty
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  parent_verification: reports/verification-2026-12-10.md
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: incremental
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-10T12:12:50+09:00"
    design.md: "2026-12-10T13:20:42+09:00"
    tasks.md: "2026-12-10T13:36:38+09:00"
    debug.md: "2026-12-10T13:25:05+09:00"
    specs/acceptance-holds-opening-analysis/spec.md: "2026-12-10T13:20:48+09:00"
  last_challenge_at: "2026-12-10T13:16:00+09:00"
  artifact_hashes:
    proposal.md: "143ca4fb51b12ee0cd1993d27690d17e1b8f03371a00ba65a4ea92a62ed13b87"
    proposal.md#why: "0d0c05c111497739a31934abddeabea39c9ebe3035f179586e09e96a3ab50e86"
    design.md: "516df008371396e678d664a2a9d39bbe862af18da66bc422b39c577e717d3664"
    design.md#axis: "5fc4d19bcc9452727752785975fe8befbcf0a11d2b8af027848090f3f0c46df3"
    design.md#chosen-variant: "bf4027d93a4af9d6b7371ff02519e33fe9bf24e8aafd00f2fd5a098fda57c2d1"
    tasks.md: "b96825310295443023c7aed4fbebd9b79f0a2635aa5c873d84b7a53e12c0aaa2"
    tasks.md#normalized: "4f1876b9b7afd6fd398ebc51be93ae6ae7919d9e6118b7f5971650cf61ed8b5c"
    tasks.md#slice:S1: "aa91fe979cec6b7f8ae1d4aa43e4ce2c157536ed4b057758eb2faa3a1c271afc"
    debug.md: "5dfd2664fe7d654817ab13c9dd5df63e458dfacdcbed003ec656d28519c20f11"
    debug.md#without-slice-gate: "5dfd2664fe7d654817ab13c9dd5df63e458dfacdcbed003ec656d28519c20f11"
    specs/acceptance-holds-opening-analysis/spec.md: "d033b9eead7294edef0986a8b784c1899fa2a1b9854f03c33186244f20c7961d"
    specs/acceptance-holds-opening-analysis/spec.md#requirement:Сдача называет решение со старта: "2d0976ac1a6e4c3e547b9c9187bc934cda5ca7a6ba939e08cdb19cd0e8a7530f"
    specs/acceptance-holds-opening-analysis/spec.md#requirement:Замечание сверяют с разбором до карты и до заплатки: "8c21749e3c28077c70c6b552e796b2145a9fd1249ea465587b59a47d578d86c7"
    specs/acceptance-holds-opening-analysis/spec.md#requirement:Повтор сдачи не переписывает карточку: "bd1bc6dfcef699047eefe7d8cd64bcdb9af83c7bdd00170698f7d56993a8d2a4"
  extend_fingerprints:
    "Extend — 2026-12-10": "71e9083b7eefe5c6812eaafec7ee2fcd95753814792fc9f9cd6a601217282417"
  promise_unchanged: []
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints: {}
  rules_versions:
    .cursor/rules/vertical-slices.mdc: "28d39f0daead7bcdf0a6fe38de8ee9bd458898ba2fa2a92b425a92cc442c8d81"
    .cursor/rules/code-truth-gate.mdc: "19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
    .cursor/skills/openspec-verify-change/SKILL.md: "845743b67ef578986f4ddf8c6720c8bd5c491b345ebb43422ca50eb63a69c180"
  check_cache:
    hygiene-checkboxes@S1: PASS
    slice-gate-markers@S1: PASS
    user-task-contract@S1: none
    external-validity: PASS
    scenario-coverage@S1: PASS
    code-truth: OK
    precedent-regression: no-modified-removed
    loop-detection@S1: PASS
    problem-solution-trace: PASS
    design-challenge: repaired-invariants
    task-readiness@S1: PASS
    premise-reconciliation: none
    simplicity-check@architecture-new-2026-12-10: present
    slice-instructions@S1: PASS
  invalidation_map:
    design-challenge: "ось design.md#axis совпала со снимком, повторный разбор не запускался"
    task-readiness: "tasks.md#normalized совпал, текст задач не менялся"
    scenario-coverage: "требования и сценарии не менялись"
    loop-detection: "debug.md без записей приёмки на момент прохода"
    slice-instructions: "правки инструкций сдачи сверены со строками «Сделано, когда»"
---

## Резюме для разработчика

Срез «Сверка на приёмке» можно передавать на ручную приёмку.

В инструкции сдачи, стиля ответа, правила среза, бюджета чата и входа исследования записано одно место сверки. После состава «что вошло» и до карты или сводки переноса стоят 2–4 предложения из уже записанного разбора. Замечание любого предмета сначала сверяют с этим разбором. Заплатка и дописка идут после этой фразы.

**Следующий шаг:** ручная приёмка среза «Сверка на приёмке».

Текст требований и выбранный вариант не менялись. Отметки рабочих задач не меняют текст задач. Код учётной системы не писался.

## Что меняется в постановке

**Расширение / конфигурация:** нет.

**Точки изменения:** инструкции набора, не постановка заявки. `proposal.md`, `design.md` и требования не правились.

**Что НЕ меняется:** фраза места, состав «что вошло», короткая карта, сводка «Что переносить», основные тесты и набор ответов сдачи.

### К сведению

Сырой текст списка задач разошёлся со снимком только отметками выполненных работ. Нормализованный текст задач совпал.

## Технический аудит (для движка OpenSpec)

- `verify_mode`: pre-apply. `S1.accept` остаётся `[ ]`. Рабочие `S1.1`–`S1.18` отмечены `[x]`.
- `verify_depth`: incremental. Строка «Между срезами»: хэш `design.md#axis` совпал со снимком `reports/verification-2026-12-10.md`. Класс «замена значения» не применялся: постановка не менялась.
- Layer 1 Hygiene: PASS. Маркер конца среза на месте. `form_mode: n/a`. Автоправок формы не было.
- Layer 2: PASS. Сценарии среза те же. Обязательный текст приёмки не менялся. Внешнего контракта нет. `MODIFIED`/`REMOVED` нет.
- Layer 2.5: PASS. Записей приёмки в `debug.md` на момент прохода нет. `AcceptLoop` 0.
- Layer 3: PASS. Требования и сценарии не менялись, пересчёт трассировки не потребовался.
- Layer 4: SKIPPED-novelty. Ось не менялась, профильного повода для нового разбора нет. Прошлый статус после дописки — `APPROVE`.
- Layer 5: PASS. Строки «Сделано, когда» сверены по тексту инструкций: исключение чтения разбора на ответе приёмки, блок из 2–4 предложений в составе сдачи и в сборке карточки, сверка раньше заплатки, дописки, «почему так», «чинить нечего», предыдущего среза, вставки задач и нового среза исправления, повтор без нового текста, приглашение разбора кода, слот исследования на открытой сдаче, потолок 4–8 и граница «что не меняется».
- Сверка символов: код учётной системы не менялся, имён процедур нет.

## Источники

- `reports/verification-2026-12-10.md` — родительский снимок
- `reports/quality-control-2026-12-10-2.md` — контроль среза, переиспользован
- `reports/design-challenge-2026-12-10.md` — разбор оси, не повторялся
