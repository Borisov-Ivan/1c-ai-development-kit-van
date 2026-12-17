---
verify_mode: pre-apply
change: false-taxonomy-block
date: 2026-12-17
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
  repair_attempt: 2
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
    proposal.md: "2026-12-17T14:55:25+09:00"
    design.md: "2026-12-17T15:10:53+09:00"
    tasks.md: "2026-12-17T15:11:04+09:00"
    specs/knowledge-fact-recording/spec.md: "2026-12-17T15:10:57+09:00"
  last_challenge_at: "2026-12-17T15:22:00+09:00"
  artifact_hashes:
    proposal.md: "7de6c9b00cc6c3bcd74ed78ed1703d04ccfdc78dffe1349a3f6d238cb3788e2e"
    design.md: "d72083f4d215a0f30c6e27ffa5b5f72f119f2b0609e042e95ddef57fdb0bb0bc"
    tasks.md: "dde19fee43b9173958e7e19b92ada7b289a050e207c0b288f0090e054591394e"
    tasks.md#normalized: "dde19fee43b9173958e7e19b92ada7b289a050e207c0b288f0090e054591394e"
    specs/knowledge-fact-recording/spec.md: "8c415f6229bf23afc73088a4ce35a30dc19e970bad24574a281b9839bdce60b0"
    debug.md: "c9bbbbc41e73fa0be29d20589c0451ad5e6cb67741da7e4254fa241104a27965"
    debug.md#without-slice-gate: "c9bbbbc41e73fa0be29d20589c0451ad5e6cb67741da7e4254fa241104a27965"
    design.md#axis: "6d034bbf5cac9ced914240a2764b06c1c92d094dab9f0fc5287e8edbd6b4fc0a"
    design.md#chosen-variant: "f2e80757687f9456025f7e7203e931727b9ddb7d10cf1ffdecb81a0366789ac3"
    design.md#chosen-level: "35754609f492c1c5c81e4497a3bdbf93d51846f91e482d177d04eba804b17dd2"
    proposal.md#why: "be556f60bbdb5ea72b8794eb557587fa753d71010c1c01507a992c56bb6ab1a4"
    tasks.md#slice:S1: "5bd498669f4569e286b0b12abaf5269dd33f16e91bac0b3694d4b2450ff3e54a"
    specs/knowledge-fact-recording/spec.md#requirement:Живой словарь не объявляется отсутствующим: "3bfde72e05688dd6a14fa39411cae38e906aeca98a254e0f767c05f02a2ed13f"
    specs/knowledge-fact-recording/spec.md#requirement:Первая запись создаёт факт и список: "7833369ab6c7363a5a5567ed9ea4a33d2e710fa0f61012701fb3f24a91176788"
    specs/knowledge-fact-recording/spec.md#requirement:Нечитаемый список останавливает запись: "f46293e6035805caac369e426e177f2e69b41be81442d220cd0f85f7cf19448d"
    specs/knowledge-fact-recording/spec.md#requirement:Создание словаря не пишет факт: "398bb8b0e41bfa6db0e40ea01d639b07c0c15fc7410970c50be77292a04ca71b"
  extend_fingerprints:
    "2026-12-17": "c2f96d1acd1be5e17a6f7b8964cf1492237016ec98339a5515b44ddba22f0d35"
    "2026-12-17-привязки": "1f523c73dd25705fbaf739e35019086ef16fcc523708465e1f3dbac5878622ea"
  promise_unchanged: []
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints: {}
  rules_versions:
    .cursor/rules/vertical-slices.mdc: "8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031"
    .cursor/rules/code-truth-gate.mdc: "19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
    .cursor/rules/knowledge-format.mdc: "74c0f83c596a6e63ffcd3275d55d06f7468cf80c5a93f955e4b822ffea39a8cc"
    .cursor/skills/openspec-verify-change/SKILL.md: "7eea8f9c20a0f3b0391d1b7508d86e8148032a9b8e2dda2adba171b0d811aef8"
  check_cache:
    hygiene-checkboxes: PASS
    slice-gate-markers: PASS
    user-task-contract: none
    external-validity: PASS
    scenario-coverage: "6/6"
    code-truth: OK
    precedent-regression: PASS
    loop-detection: PASS
    problem-solution-trace: PASS
    design-challenge: APPROVE
    task-readiness: PASS
  invalidation_map:
    hygiene-checkboxes: tasks.md
    slice-gate-markers: tasks.md
    user-task-contract: tasks.md
    scenario-coverage: specs and tasks accept text
    problem-solution-trace: proposal design specs tasks
    design-challenge: design.md axis changed
    task-readiness: tasks.md text
    loop-detection: debug.md extend sections
---

## Резюме для разработчика

false-taxonomy-block — можно запускать apply.

При закрытии заявки строка «нет таксономии» печатается только когда нет файла словаря. Если файлов фактов ещё нет, согласие создаёт файл факта и список. Если файлы фактов уже лежат, а списка нет, факт не пишется, а в итоге закрытия предлагается пересборка.

Создание словаря по-прежнему не пишет факты. Уже закрытые заявки 16 и 17 декабря сами не переносятся.

**Следующий шаг:** `/opsx:apply false-taxonomy-block`

Полный отчёт: openspec/changes/false-taxonomy-block/reports/verification-2026-12-17.md

Правки сидят в трёх текстах инструкций: закрытие заявки, добавление факта и правило списка. Код конфигурации не меняется. Нечитаемый список по-прежнему останавливает запись.

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются тексты закрытия заявки, добавления факта и правила списка.

**Точки изменения:**

- `.cursor/skills/openspec-archive-change/SKILL.md` — строка «нет таксономии» только при отсутствии файла словаря; отсутствующий список не подменяет словарь; при живых файлах фактов без списка итог закрытия предлагает пересборку, а шаг записи инварианта факт не пишет.
- `.cursor/skills/openspec-knowledge-add/SKILL.md` — отказ до записи снят только когда нет ни списка, ни файлов фактов; сохранение по-прежнему пишет файл факта и затем перезаписывает список.
- `.cursor/rules/knowledge-format.mdc` — отсутствующий список равен пустому только для того же набора `.md`, что собирает пересборка, кроме каталога архива фактов.

**Что НЕ меняется:** создание словаря пишет только файл словаря. Нечитаемый список не затирается перезаписью. Уже закрытые заявки не переносятся.

**Связанные ADR / KB / архив:** принятого договора по базе знаний нет. Файлов фактов нет, машиночитаемого списка нет, файл словаря есть.

### К сведению

В разборе от 17 декабря обоснование простоты ссылается на номера строк без пути файла. На запуск это не влияет.

## Технический аудит (для движка OpenSpec)

- Layer 1 Hygiene: PASS. Автоправок формы не было.
- Layer 2 Internal Coherence: PASS. Внешнего реестра нет, события из закрытого перечня нет. Опора на прошлый контроль среза S1: взят `reports/quality-control-2026-12-17-2.md` (вердикт OK, алертов нет); набор названий сценариев и текст обязательного пункта приёмки с того контроля не менялись. Детерминированное покрытие: шесть сценариев названы в срезе. Code-truth: технических имён процедур нет, пути файлов отфильтрованы. Precedent: в дельте только ADDED, индекса фактов нет, Supersedes нет.
- Layer 2.5 Loop Detection: PASS. Две секции Extend, порог 3 не достигнут. Повторного открытия одной темы нет.
- Layer 3 Problem-Solution Trace: PASS. Пункты Why закрыты требованиями, у каждого требования есть сценарий, сценарии названы в срезе. Маркеров утечки реализации в THEN нет. Пустой суффикс маркера при стиле minimal допустим.
- Layer 4 Independent Challenge: APPROVE. `reports/design-challenge-2026-12-17-3.md`. G1–G5 закрыты текстом, открытых разрывов нет. `last_challenge_at` обновлён.
- Layer 5 Implementation Readiness: PASS. `reports/architecture-task-readiness-2026-12-17-3.md`, вердикт ГОТОВО, пробелов нет. Критерий 7 — OK, ремонта простоты нет. Маркеров ручной конфигурации нет.
- repair_attempt: 2. Дописки: пустой список только без файлов фактов; строка пересборки в итоге шага 7; запрет на шаге 5.5.b; набор файлов как у пересборки, кроме `_archive/`; поиск при рассинхронизации не показывает пустую базу.
- Сверка предпосылок: решений с предпосылкой нет, секции опровержения в отчётах этого прогона нет.

## Источники

- `reports/quality-control-2026-12-17-2.md`
- `reports/design-challenge-2026-12-17.md`
- `reports/design-challenge-2026-12-17-2.md`
- `reports/design-challenge-2026-12-17-3.md`
- `reports/architecture-task-readiness-2026-12-17-3.md`
- `reports/architecture-2026-12-17-taxonomy-ignored.md` (к сведению: Why not simpler без `путь:строка`)
