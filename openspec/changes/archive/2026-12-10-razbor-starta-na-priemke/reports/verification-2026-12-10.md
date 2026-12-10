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
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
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
    proposal.md: "2026-12-10T12:12:50+09:00"
    design.md: "2026-12-10T13:20:42+09:00"
    tasks.md: "2026-12-10T13:23:06+09:00"
    debug.md: "2026-12-10T13:25:05+09:00"
    specs/acceptance-holds-opening-analysis/spec.md: "2026-12-10T13:20:48+09:00"
  last_challenge_at: "2026-12-10T13:16:00+09:00"
  artifact_hashes:
    proposal.md: "143ca4fb51b12ee0cd1993d27690d17e1b8f03371a00ba65a4ea92a62ed13b87"
    proposal.md#why: "0d0c05c111497739a31934abddeabea39c9ebe3035f179586e09e96a3ab50e86"
    design.md: "516df008371396e678d664a2a9d39bbe862af18da66bc422b39c577e717d3664"
    design.md#axis: "5fc4d19bcc9452727752785975fe8befbcf0a11d2b8af027848090f3f0c46df3"
    design.md#chosen-variant: "bf4027d93a4af9d6b7371ff02519e33fe9bf24e8aafd00f2fd5a098fda57c2d1"
    tasks.md: "4f1876b9b7afd6fd398ebc51be93ae6ae7919d9e6118b7f5971650cf61ed8b5c"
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
    .cursor/rules/vertical-slices.mdc: "aad13b544fa1bce639a6f34379f23cfe452550091b29b3555c9085974b2c31a4"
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
  invalidation_map:
    design-challenge: "первый проход, прошлого снимка не было"
    task-readiness: "все задачи новые"
    scenario-coverage: "первый проход; после дописки пересчитано по текущему тексту"
    loop-detection: "debug.md без записей приёмки"
---

## Резюме для разработчика

razbor-starta-na-priemke — можно запускать apply.

На сдаче среза после того, что вошло, и до карты стоят 2–4 предложения: какое решение со старта сдаёт этот срез. Замечание сначала сверяют с уже записанным разбором. Если пункт в разборе есть, ответ начинает с него. Если пункта не было, его называют новым. Карта, заплатка и дописка идут после этой фразы.

**Следующий шаг:** `/opsx:apply razbor-starta-na-priemke`

Если записанного разбора нет, ответ говорит об этом. Вывод берётся из уже записанного текста заявки. Кнопки сдачи и слово «принято» остаются. Сверка на исследовании ждёт только реплику про эту сдачу.

Полный отчёт: openspec/changes/razbor-starta-na-priemke/reports/verification-2026-12-10.md

Правки идут в инструкции сдачи, стиля ответа, правила среза, бюджета чата и входа исследования. Код учётной системы, формы и объекты метаданных не меняются. Разбор на сдаче заново не запускается: берётся текст, который заявка уже хранит.

## Что меняется в постановке

**Расширение / конфигурация:** нет. В `src/` ничего не пишется.

**Точки изменения:**

- Сдача среза — после состава «что вошло» и до карты появляется отдельный блок из 2–4 предложений о решении со старта, которое сдаёт этот срез.
- Ответ на замечание — сначала сверка со всем записанным разбором заявки. Сходится и расходится начинают с уже записанного решения. Новый пункт называется новым. Карта, заплатка и дописка стоят после этой фразы.
- Исследование на открытой сдаче — дописка, «штатно» и «чинить нечего» не раньше сверки, и только если реплика про эту сдачу.

**Что НЕ меняется:** фраза места, состав «что вошло», короткая карта, сводка «Что переносить», основные тесты, три ответа сдачи и обычное «принято». Повтор той же карточки без нового текста файл сдачи не переписывает. Заявка про амортизацию и её решения этой правкой не отменяются.

**Связанные ADR / KB / архив:** базы знаний в репозитории нет. Отмены архивного контракта в постановке нет.

### К сведению

Отдельной ветки «это цифры» нет: одно и то же правило на любой предмет замечания. Полный отчёт разбора в чат не копируется.

## Технический аудит (для движка OpenSpec)

- `verify_mode`: pre-apply. Пустые отметки в `tasks.md` есть, включая `S1.accept`.
- `verify_depth`: full. Первый проход, прошлого `reports/verification-*.md` не было.
- Layer 1 Hygiene: PASS. Чекбоксы, маркер конца среза и ограждения на месте. Автоправок формы не было. `form_mode: n/a`, задач на форму нет.
- Layer 2 Internal Coherence: PASS.
  - Внешняя валидность: секции внешнего контракта нет, события из закрытого перечня с авторитетом заказчика нет. Запись `## Extend —` этого прохода — внутренняя дописка, не указание заказчика.
  - User Task Contract pre-check: none.
  - Опора на прошлый контроль среза S1: взят результат `reports/quality-control-2026-12-10-2.md` (вердикт OK, критерии 1–6, 8, 8b, 9–11). Упорядоченный набор названий сценариев тот же, нормализованный текст обязательного пункта приёмки не менялся. Новый полный контроль среза с нуля не создавался. Детерминированное покрытие после дописки пересчитано: восемь сценариев по-прежнему названы в `## Slices` и в задачах или в приёмке.
  - Code-Truth: технических имён процедур нет, пути файлов отфильтрованы. `openspec/project.md` нет. status OK.
  - Precedent: в дельте нет `MODIFIED`/`REMOVED`. Индекса базы знаний нет. `Supersedes` нет.
  - Маркеров ручной конфигурации нет.
- Layer 2.5 Loop Detection: PASS. `AcceptLoop` 0, `PatchRounds` 0, идентифицированных тем до этого прохода не было. Порог правок не сработал. Дописка этого прохода — первый заход по G1, G2, G3, не второе переоткрытие.
- Layer 3 Problem-Solution Trace: PASS. Пункты `## Why` закрыты требованиями. У каждого требования есть сценарий. Сценарии названы в срезе. Рабочие задачи и одна приёмка на месте. Маркеров утечки реализации в `THEN` нет. `comment_suffix` пуст.
- Layer 4 Independent Challenge: файл `reports/design-challenge-2026-12-10.md` содержит `verdict: CHALLENGE`. Классификатор: G1, G2, G3 — только `implementation_invariant`, выбранный Option B и место сверки до карты не меняются. G4–G8 разрывами не стали. Repair Loop, попытка 1, внёс готовый текст в design, требования и строки задач. Повторный независимый разбор не назначался: тема та же, обязательный результат приёмки тот же. После дописки слой не блокирует apply, в снимке статус `APPROVE`. `last_challenge_at` обновлён.
- Layer 5 Implementation Readiness: PASS. Отчёт `reports/architecture-task-readiness-2026-12-10.md`, вердикт «ГОТОВО». Критерий 7 не `SUBOPTIMAL`, ремонта избыточности нет. Дописка уточнила уже названные задачи и не открыла новый пробел исполнимости: у затронутых задач по-прежнему есть файл и строка «Сделано, когда».
- Сверка предпосылок: в отчётах этого прогона секции `## Premise conflicts` нет. Журнал решений пуст.
- Простота: `reports/architecture-new-2026-12-10.md`, `mode: design`, секция `## Simplicity Check` есть, «Why not simpler» ссылается на отчёт с проверенным поведением. Строка «к сведению» не требуется. Для `design-challenge` и `task-readiness` секция не требуется.

## Источники

- `reports/quality-control-2026-12-10-2.md` — контроль среза, опора
- `reports/design-challenge-2026-12-10.md` — независимый разбор, `CHALLENGE`, разрывы закрыты допиской
- `reports/architecture-task-readiness-2026-12-10.md` — готовность задач
- `reports/architecture-new-2026-12-10.md` — контроль простоты, не источник истины разбора
- Алерты: нет блокирующих. `task-weak-done` из `reports/quality-control-2026-12-10.md` к текущему тексту первой задачи не относится.
