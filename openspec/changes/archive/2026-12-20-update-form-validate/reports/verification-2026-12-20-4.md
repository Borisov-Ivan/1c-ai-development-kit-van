---
verify_mode: pre-apply
change: update-form-validate
date: 2026-12-20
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
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: delivery-remainder
      summary: инструмент правки актуализируется по эталону; неумеемая часть передаётся человеку в том же ходе
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: текущая правка формы умеет только добавлять; эталон умеет снимать и менять
        anchor: .cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811
    - id: programmatic-switch
      summary: явная просьба переводит программную поставку на автоматическую с пометкой пользователя
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: явная просьба править форму напрямую уже встречалась на форме с программной поставкой
        anchor: C:/GitHub/TRS33/openspec/changes/trs-dump-port/debug.md:811
    - id: slice-model
      summary: нарезка срезов вызывается на модели чата
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: нарезка срезов берёт старшую модель общей ячейкой плана
        anchor: .cursor/rules/model-selection.mdc:194
    - id: layout-steps-chat
      summary: нарезка задач, переход к следующему срезу и перестройка срезов идут на модели чата
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: эти шаги берут старшую модель той же общей ячейкой
        anchor: .cursor/rules/model-selection.mdc:194
    - id: close-steps-medium
      summary: среднее усилие остаётся у проверки расползания и отбора правил; извлечение решений делает само закрытие
      closed_at: 2026-12-20T11:54:00
      source: verify-user-answer
      premise:
        claim: шаг закрытия сам читает отчёты и пишет файлы решений; отдельного вызова в этом шаге нет
        anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
    - id: keep-models
      summary: создание плана, разбор постановки, сверка с прошлым договором, качество фикса, глубокий разбор и проверка нескольких срезов остаются на нынешних моделях
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: эти шаги выбирают решение или страхуют несколько срезов
        anchor: .cursor/rules/model-selection.mdc:186
    - id: layout-drawings
      summary: макет с рисунком, картинкой или настройкой печати не меняется; в том же ответе сказано, что правку делает человек
      closed_at: 2026-12-20T11:54:00
      source: verify-user-answer
      superseded_by: tools-import
      premise:
        claim: текущие скрипты сборки и разбора макета не сохраняют рисунки и настройки печати; эталон сборки их сохраняет
        anchor: .cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1
    - id: tools-import
      summary: в поставку входят инструменты эталона для форм, макетов и схем компоновки; макет меняется только при побайтном круге
      closed_at: 2026-12-20T12:54:00
      source: user-extend
      premise:
        claim: импортированный круг макета побайтно совпал в 1 случае из 4
        anchor: reports/design-challenge-2026-12-20-2.md
  refuted_premises:
    - decision_id: close-steps-medium
      refuting_anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
      report: reports/architecture-task-readiness-2026-12-20.md
      detected_at: 2026-12-20
      fingerprint: 40a96bb733dda123e84fa931f96192a2bc0ccc060b45e0f8091a254d867aa5d7
    - decision_id: layout-drawings
      refuting_anchor: .cursor/skills/1c-mxl/decompile/SKILL.md:49
      report: reports/design-challenge-2026-12-20-2.md
      detected_at: 2026-12-20
      fingerprint: 6e0cf8be8522151acccea5c592181d850240bae2944f4a1b0a0c073e013a1614
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-20T13:13:41"
    design.md: "2026-12-20T13:48:22"
    tasks.md: "2026-12-20T14:00:39"
    debug.md: "2026-12-20T14:13:53"
    specs/managed-form-validation/spec.md: "2026-12-20T11:11:37"
    specs/split-form-layout-modes/spec.md: "2026-12-20T13:11:38"
    specs/subagent-model-mapping/spec.md: "2026-12-20T12:06:12"
  last_challenge_at: "2026-12-20T14:14:00+09:00"
  artifact_hashes:
    proposal.md: 258becebd165ccb653a0b9f9f2483416356f477656f7561e38efdc7a77338843
    design.md: 955247fbebc97fef8399d2d6cb67aeebac3aecd863b8a0edbbd62ee8c08a5fc3
    tasks.md: 124dd0c100cc5311fe68b4022dfb1eb11dc6e5daa2a9ab6aa77ddfe6be709d3a
    tasks.md#normalized: 124dd0c100cc5311fe68b4022dfb1eb11dc6e5daa2a9ab6aa77ddfe6be709d3a
    debug.md: 85d4538330c4b9cc0ba81c4caa7334a0ca39a514be456ebc4e2ffff542e2cb66
    debug.md#without-slice-gate: 85d4538330c4b9cc0ba81c4caa7334a0ca39a514be456ebc4e2ffff542e2cb66
    design.md#axis: 2c48b6b26d69d416bfd984a969280c76a323d18140dfbf14b750c5794c4fe5eb
    design.md#chosen-variant: 436fb3d960f3b3c31373187a5dc7c70334195e3bebfaf4983fe4a0ca70a875fa
    proposal.md#why: f02b498e261e0921728092b55e383c6aee0e5163c3dc0c26d3a8d60d0d8ed5da
    design.md#verify-decisions: 5bacc6d2399c5072a565e0d6a850895f6252bd5e35cc9218d0846ee38e2d8d8d
    tasks.md#slice:S1: 7969ab6637482e6d952e880b56d9b583a94018ff62f3da09b415a9aff4f93052
    tasks.md#slice:S2: d19143bc99fc5bc190327c56e83b26a64c3f64fd01bee2186147622363398af6
    tasks.md#slice:S3: 5342ea74058da4ba23bfdae1320778361b9ba232b93d8adb127f50c7208ea6cf
    tasks.md#slice:S4: 2b3d2cfd85fe4b6dccfb29ac4708b0b4fec7a7a22e0a2753b1e19f5209439055
    tasks.md#slice:S5: 1bb36a965d99cb95953643dfe45a5a0d7cc546e7dfe883a2460498bb6c4dcb3a
    specs/managed-form-validation/spec.md: ac543f5e973af1085c1727fc3f4a7fc25b8852f0ae6873c894ff211bffe503de
    specs/split-form-layout-modes/spec.md: 01e1a4d140b30d4caf7a8e8311f57081a3ebfb90ee126957c812d082df3d0132
    specs/subagent-model-mapping/spec.md: b8bee838d670bd7a21d8f708d50651adbc418e03acba60f464a3c79d804356b1
    specs/managed-form-validation/spec.md#requirement:Проверка выгруженной формы запускается и показывает ошибки структуры: 0bfb98446ab69dd7d179604f9ed0d9239726d2a6bafae9cf37c7887acaf93d16
    specs/managed-form-validation/spec.md#requirement:Текст навыка совпадает с проверкой: ff406aa0bb84ea4ba4e9d4538555413d68d3b76a24fa2f049f8037153aee2f0e
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба во время выполнения меняет ручную и программную поставку: 6d91923574b0a2199ca9b4869f9b4c60f6c8e9981a4e7adde59c2190d4df3173
    specs/split-form-layout-modes/spec.md#requirement:После смены режима правится то, что умеет инструмент: 5f1b8b9bcb061756dffa287cc10adb4d686b3467f421525c6d9dad8090e0ce06
    specs/split-form-layout-modes/spec.md#requirement:Без явной просьбы режим не меняется: f6fc5532e6211f2dbb1207fc67075e5d0476fc741343354d72481791fbc39abd
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных: ef93740132748cf8df4f0bcb705b9d4e998da237de5abf2bd75a9c19f2d11a3d
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет инструментами kit: 7171ae0407f095dce5ff4d30b6098efb2f190729c46eb8541e32c8033522dba6
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит схему компоновки: d7a450379599e0faf931eea009eba202d398553d46a8a38df3e280f86cf6cda7
    specs/subagent-model-mapping/spec.md#requirement:Раскладка срезов и задач идёт на модели чата: 3262d6c5cdd54fb8f1dcf3831204bfeaa205c6247814c4161e56935a29104084
    specs/subagent-model-mapping/spec.md#requirement:Проверка расползания и отбор правил при закрытии идут на среднем усилии: 23155b0f1b2ad20cf2f908967702230681a543ceb6692827af515c5df8b170ae
    specs/subagent-model-mapping/spec.md#requirement:Создание плана и проверка нескольких срезов сохраняют нынешние модели: 1444f0ec7fe70a096256d61ef63c0f19d9bf3d37dca1713d3a67e967e672238e
    specs/subagent-model-mapping/spec.md#requirement:Мэппинг ролей на актуальные модели: d57df30435469864f87feb3e1452c320717e4ab2bc7d16c299645ad3eb9defe0
    specs/subagent-model-mapping/spec.md#requirement:Самосверка enum перед вызовом с model=: 0914ed9634a1ac83c22d00e1938a482005e3203d04aa952f108d2fc855e06b23
  extend_fingerprints:
    "Extend — 2026-12-20": 3ac90fc8c7bb8ee66ed2d9ef331b657dc1a072bf817d93b8f7ddc041cf782b8c
    "Extend Coherence Audit — 2026-12-20": 011f61b510ee120dd484ab1147e601913df93b5e57e7e5788bf92aaa571bf6e0
    "Extend — 2026-12-20 — инструменты эталона": 7ff54d49388bd196140cd083f65ba8805fd5a2aa9570f5d50b2bd4b317091689
  promise_unchanged: []
  external_contract_digest: 5ae63ed8081caa0474df558fab3fedc99501843a48e0ee03f859bd412aab433f
  decision_fingerprints:
    delivery-remainder: d69ae777981b93d930604d5a88e1e2da69201cba7963565a461e66cad05e865b
    programmatic-switch: 4bad1656f12ac22e39adc8838ec5cc39102c1be7c93c69adec71165afa367104
    slice-model: 90640bbf0e5b024400cd6a0f949eba0f987fb68acf6d4093bb869d5e76d03068
    layout-steps-chat: b2e0a1797073aa49b7a6d2ecd89eefbe062ed4533c75e92e3165fde85306e6e5
    close-steps-medium: 350353560fa1a9faf3213731b9d1ac27392cb748082ddfdc0c248f6956e0fbcc
    keep-models: dc7d42dce292612d350a63b6b29af9256ccd12c1a2af24a17145f29a1e34844b
    layout-drawings: 98fddc290edca46120ddb010e5cf181cf1c9ad40579edc25f67433221b8cc7b4
    tools-import: c570b8df1094d33b87bc74c06fcdafe89c7e897f66e8193d29d038edb334e77c
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: 7eea8f9c20a0f3b0391d1b7508d86e8148032a9b8e2dda2adba171b0d811aef8
    .cursor/rules/vertical-slices.mdc: 8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
    .cursor/rules/model-selection.mdc: be4654f6d7f94a558dd5c8e00dd1f0589ac21f48627b9196b2e68c81e07e1313
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: repair-reverify
    slice-gate-markers: repair-reverify
    user-task-contract: repair-reverify
    external-validity: repair-reverify
    scenario-coverage: repair-reverify
    code-truth: repair-reverify
    precedent-regression: repair-reverify
    loop-detection: repair-reverify
    problem-solution-trace: repair-reverify
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: current-run
---

## Резюме для разработчика

update-form-validate — можно запускать apply.

План заменяет `form-validate.ps1` копией эталона, по явной просьбе принимает правку формы, макета и схемы компоновки и ставит нарезку срезов на модель чата. Приёмка схемы идёт по копии из расширения `ТаграсОсновноеРасширение`.

Подправил в постановке: закрепил путь схемы, правило макета в срезе макета и источник просьбы для макета и схемы.

**Следующий шаг:** `/opsx:apply update-form-validate`

Справочники входа для формы и макета в поставку не входят; обязательная приёмка от этого не зависит.

Полный отчёт: openspec/changes/update-form-validate/reports/verification-2026-12-20-4.md

## Что меняется в постановке

**Расширение / конфигурация:** поставка kit, без прикладного кода 1С. Приёмка формы, макета и схемы идёт по выгрузке проекта TRS33, без базы.

**Точки изменения:**

- `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` — копия эталона v1.45 с меткой кодировки.
- `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1` — копия эталона, снятие и смена свойств.
- `.cursor/rules/forms-mxl-mode-gate.mdc` — явная просьба меняет поставку формы и принимает правку макета и схемы.
- `.cursor/skills/1c-mxl/**` и `.cursor/skills/1c-skd/**` — инструменты макета и схемы компоновки.
- `.cursor/rules/model-selection.mdc` — раскладка на модели чата, закрытие на среднем усилии.

**Что НЕ меняется:** без явной просьбы ручная поставка держится; архивные требования «Resume does not overwrite recorded mode» сохраняются; заготовка и удаление формы не копируются; создание плана и проверка нескольких срезов остаются на нынешних моделях.

**Связанные ADR / KB / архив:** ADR-0018, ADR-0011, ADR-0025, ADR-0007; архивы `2026-08-18-sequential-ui-mode-questions`, `2026-09-02-skip-form-mode-module-only`, `2026-11-10-handoff-empty-explore`. Инвариантных фактов базы знаний нет.

### Подправил в постановке

- Приёмка схемы компоновки называет копию из расширения `ТаграсОсновноеРасширение`.
- Правило макета задаётся в срезе макета, после побайтного круга.
- Источник просьбы для макета и схемы тот же, что у формы: только слова пользователя в текущем сообщении.

### К сведению

- Шаблон проверки расползания в `1c-agent-patterns/architect.md` этой заявкой не правится; расхождение пишется в `debug.md`.
- Справочники входа DSL для формы и макета в импорт не входят. Primary срезов формы и макета их не требует.
- Для макета и схемы не записан отдельный ход «новая ошибка проверки после правки — вернуть файл». На объектах обязательной приёмки проверка до и после правки проходит.
- Необязательная проверка отказа защиты поддержки для схемы основной конфигурации имеет смысл на файле в рабочей копии `cf`.
- Скобка `1c-agent-delegation.mdc` про `Template.xml` после среза схемы останется неточной для точечной правки схемы; файл вне охвата, расхождение пишется в `debug.md`.
- Пара полей журнала у решения про импорт инструментов неполная (`source: user-extend`, без `EC-*` в `closed_decisions`); внешние контракты уже подтверждены заказчиком.
- Сверки срезов макета и схемы можно ещё дополнить чтением навыка выполнения и ходом на несовпавший перезамер круга. Видимый результат и момент приёмки от этого не меняются.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и маркеры срезов на месте. Автоправок нет. `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-20-6.md` по изменившимся срезам S4 и S5 после дописки источника просьбы. CRITICAL нет. Прошлое WARNING `slice-dependency-mismatch` закрыто текстом S4.13, S4.18, S5.14, S5.19. S1–S3: прошлый контроль `reports/quality-control-2026-12-20-5.md` без CRITICAL; узлы `tasks.md#slice:S1`–`S3` совпали с прошлым снимком. Покрытие сценариев 32/32. External validity PASS: EC-tools-import и EC-reference-tools confirmed. User Task Contract: none. Precedent: `## Blast Radius` заполнен; mapping MODIFIED vs 8 архивов ≤10; `precedent-documented` (INFO). Code-truth: pre-apply, `openspec/project.md` и `src/**` нет — n/a. Manual-config: «Конфигуратор» только как путь ошибки и отрицание приёмки.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate нет, TopicReopen не ≥2.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. Implementation-leak в THEN: none. `comment_suffix` пустой.
- **Layer 4 (Independent Challenge):** APPROVE. Отчёт: `reports/design-challenge-2026-12-20-4.md`. Trigger: смена хэша оси после ремонта абзаца «Макет». G9, G11, G12 закрыты текстом и замером. Остаток: G10, сужение G11, сужение G12, G13 — не блокируют. Альтернативы смыслового круга и минимального импорта — `reopen-blocked: tools-import`, drop.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-20-4.md`. Trigger: tasks-text-changed. Primary S5 идёт по копии схемы из расширения. Критерий 7 OK. User Task Contract OK. Premise: tools-import подтверждена; close-steps-medium подтверждена; нового опровержения нет.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все контроли канонического перечня — повтор после internal Repair Loop.
- **reused:** none как результат; узлы S1–S3 совпали, контроль S4/S5 выполнен заново.
- **escalated:** QC (срезов >1, текст S4/S5 изменился); design-challenge (хэш оси); task-readiness (текст задач).

### Авто-исправлено (Layer 1)

не применялось

### Классификация Repair Loop

Первый прогон (`verification-2026-12-20-3.md`) — repair only, attempt 0. Ремонт attempt 1 закрыл G12, правило макета и запрет `Template.xml`. Повторный контроль нашёл WARNING источника просьбы; текст задач дописан без смены оси. Текущий прогон блокеров не держит. Decision нет.

### Post-challenge classifier

- APPROVE: apply не блокируется.
- Остаток G10 / G11 сужение / G12 сужение / G13 — remainder, не развилка.
- Альтернативы Q2 с тегом `reopen-blocked: tools-import` без нового факта → drop.

### Premise reconciliation текущего прогона

- tools-import: разбор повторил круг, `tg_МакетЗаголовок` 2785→2785. Предпосылка подтверждена.
- close-steps-medium (ответ 11:54): `.cursor/skills/openspec-archive-change/SKILL.md:243` — закрытие само пишет решения. Подтверждена.
- delivery-remainder, programmatic-switch, slice-model, layout-steps-chat, keep-models: якоря держатся.
- Новых записей в `refuted_premises[]` нет.

### Развёрнутые карточки развилок

Нет.

## Источники

- `reports/quality-control-2026-12-20-5.md`
- `reports/quality-control-2026-12-20-6.md`
- `reports/design-challenge-2026-12-20-4.md`
- `reports/architecture-task-readiness-2026-12-20-4.md`
- `reports/verification-2026-12-20-3.md`
- Коды остатка: G10, G11 narrowing, G12 narrowing, G13, QC suggestions R1–R4
