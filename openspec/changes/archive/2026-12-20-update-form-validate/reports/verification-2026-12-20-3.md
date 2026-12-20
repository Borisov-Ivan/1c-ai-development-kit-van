---
verify_mode: pre-apply
change: update-form-validate
date: 2026-12-20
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
    design.md: "2026-12-20T13:13:41"
    tasks.md: "2026-12-20T13:12:59"
    debug.md: "2026-12-20T13:13:13"
    specs/managed-form-validation/spec.md: "2026-12-20T11:11:37"
    specs/split-form-layout-modes/spec.md: "2026-12-20T13:11:38"
    specs/subagent-model-mapping/spec.md: "2026-12-20T12:06:12"
  last_challenge_at: "2026-12-20T13:44:00+09:00"
  artifact_hashes:
    proposal.md: 258becebd165ccb653a0b9f9f2483416356f477656f7561e38efdc7a77338843
    design.md: 4b02205a41b37f34381cb2e581549ae8cc86a7e6660380ff2ed99cbf701fffe0
    tasks.md: b9e2ebc23949e896392ea998b9dbd356d8d60e5b0a9ffd2c372ee99a788aa39e
    tasks.md#normalized: b9e2ebc23949e896392ea998b9dbd356d8d60e5b0a9ffd2c372ee99a788aa39e
    debug.md: 04864f7ef4855bcd31008be27fa3113b5785ac1e561dd555548e34f0a94f76a1
    debug.md#without-slice-gate: 04864f7ef4855bcd31008be27fa3113b5785ac1e561dd555548e34f0a94f76a1
    design.md#axis: cc42a69af8ac69de7beb6132e2b585a2b583621fb5a5d47aaef894d151c6e423
    design.md#chosen-variant: 436fb3d960f3b3c31373187a5dc7c70334195e3bebfaf4983fe4a0ca70a875fa
    proposal.md#why: f02b498e261e0921728092b55e383c6aee0e5163c3dc0c26d3a8d60d0d8ed5da
    design.md#verify-decisions: 5bacc6d2399c5072a565e0d6a850895f6252bd5e35cc9218d0846ee38e2d8d8d
    tasks.md#slice:S1: 7969ab6637482e6d952e880b56d9b583a94018ff62f3da09b415a9aff4f93052
    tasks.md#slice:S2: d19143bc99fc5bc190327c56e83b26a64c3f64fd01bee2186147622363398af6
    tasks.md#slice:S3: 5342ea74058da4ba23bfdae1320778361b9ba232b93d8adb127f50c7208ea6cf
    tasks.md#slice:S4: cb313a8c275b0c7bf05fe098902f8b3790a0f1c51ff056435f7c76a1a886d495
    tasks.md#slice:S5: 515b51d31f5aadfa67b63a7270cccf58ed96f73f7667a3618c17725c051b64e1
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
    hygiene-checkboxes: axis-and-scenarios-changed
    slice-gate-markers: axis-and-scenarios-changed
    user-task-contract: axis-and-scenarios-changed
    external-validity: axis-and-scenarios-changed
    scenario-coverage: axis-and-scenarios-changed
    code-truth: axis-and-scenarios-changed
    precedent-regression: axis-and-scenarios-changed
    loop-detection: axis-and-scenarios-changed
    problem-solution-trace: axis-and-scenarios-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: current-run
---

## Резюме для разработчика

update-form-validate — постановка ещё не готова к apply: приёмка схемы компоновки не называет файл, который инструмент умеет править.

План по-прежнему заменяет проверку формы копией эталона, учит правку формы снимать элементы, по явной просьбе принимает правку макета только при побайтном круге и добавляет точечную правку схемы компоновки. Нарезка срезов остаётся на модели чата.

До apply в постановке нужно закрепить копию схемы из расширения `ТаграсОсновноеРасширение`: схема того же отчёта в основной конфигурации на замке поставщика, и точечная правка её отклоняет. Одновременно правило макета не должно открываться в срезе формы раньше побайтного круга, а после среза схемы `Template.xml` схемы не должен оставаться только за сборкой макета.

Полный отчёт: openspec/changes/update-form-validate/reports/verification-2026-12-20-3.md

## Решения до apply

Развилки нет. Пробелы закрываются правкой текста постановки без смены уже выбранного подхода.

### Рекомендации

- **Приёмка схемы компоновки:** в «Дано» среза схемы назвать копию из расширения `C:\GitHub\TRS33\src\ТРС33\cfe\ТаграсОсновноеРасширение\Reports\АнализЖурналаРегистрации\Templates\ОсновнаяСхемаКомпоновкиДанных\Ext\Template.xml`. Копия того же отчёта в `ТРС\cf` на замке (`ParentConfigurations.bin`, uuid `246571fb-38c7-4da6-929d-d8b44bc3437c`, признак `0,0`); `skd-edit` её отклоняет. Эту копию можно оставить дополнительной проверкой отказа защиты поддержки.
- **Правило макета в срезе формы:** из задачи сужения старых формулировок среза формы убрать пункты про «Форму разрешения» макета и Инвариант 3. Ту же норму записать в срезе макета вместе с побайтным кругом и проверить на сверке этого среза.
- **Запрет `Template.xml` только для сборки макета:** в срезе схемы расширить Инвариант 3 правила режима и общие фразы защиты записи так, чтобы схема правилась навыком точечной правки схемы. На сверке среза схемы проверить, что ни одна из этих строк не оставляет схему только за `1c-mxl/compile`.

### Remediation (auto-repair)

- alert: implementation_invariant
- target: `design.md` § Slices строка S5, «Критерии приёмки по срезам» S5, «Матрица приёмки» S5; `tasks.md` метаданные S5, `S5.accept`, маркер конца среза S5
- action: в «Дано» назвать копию схемы из расширения. Копию из основной конфигурации поставить опциональной проверкой отказа защиты поддержки: файл не меняется, человеку сказано, что правку делает он, режим формы не откатывается. В Primary назвать одну правку из умений инструмента: изменить заголовок одного поля набора данных.

- alert: rework-risk
- target: `tasks.md` S2.9, S4.13, S4.18
- action: из S2.9 убрать подпункты «Политика макетов, «Форма разрешения»…» и «Инвариант 3…». В S4.13 добавить: «Форма разрешения» включает явную просьбу в чате выполнения; Инвариант 3: записанное разрешение включает явную просьбу пользователя, правка — навыками `1c-mxl` под защитой побайтного круга. После правки макета запускается проверка макета. JSON разбора и файл обратной сборки пишутся вне `src/`. В S4.18 добавить сверку «Формы разрешения» и Инварианта 3.

- alert: slice-incomplete
- target: `tasks.md` S5.15, S5.19
- action: в S5.15 расширить Инвариант 3 `forms-mxl-mode-gate.mdc` и общие фразы `1c-xml-write-guard.mdc` (:19, :61) на `1c-skd/edit` для схемы компоновки. В S5.19 проверить, что `Template.xml` схемы не оставлен только за `1c-mxl/compile`. Скобку `1c-agent-delegation.mdc` прочитать; при противоречии записать в `debug.md`, файл не править.

- alert: rework-risk
- target: `tasks.md` пары копия→сверка, S5.11, S5.18; `design.md` строка S4 колонка файлов; `tasks.md` S3.4, S3.5; Primary S4
- action: ход «эталон сменил версию — остановить срез и записать новую версию и хэш в `debug.md`»; для S4.2 и S4.4 — перезамер круга на `tg_МакетЗаголовок`. В S5.11 — SHA-256 и размер справочников. В S5.18 — при расхождении остановить срез, копию не править. В Primary S4 назвать смену текста одной ячейки. Дописать `openspec-apply-change/SKILL.md` в файлы S4. Уточнить пункты S3.4 и S3.5.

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

### К сведению

- Шаблон проверки расползания в `1c-agent-patterns/architect.md` этой заявкой не правится; расхождение пишется в `debug.md`.
- Контракт точности копий кроме проверки формы держится задачами сверки и `design.md`, отдельного требования в дельте нет.
- Пара полей журнала у решения про импорт инструментов неполная (`source: user-extend`, без `EC-*` в `closed_decisions`); внешние контракты уже подтверждены заказчиком.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и маркеры срезов на месте. Автоправок нет.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-20-4.md`. CRITICAL нет. WARNING `rework-risk` (S2.9 открывает просьбу про макет до круга) и `slice-incomplete` (S5 не расширяет запрет `Template.xml` только за `1c-mxl/compile`). Покрытие сценариев 32/32. External validity PASS: EC-tools-import и EC-reference-tools confirmed, fingerprints сигналов совпали. User Task Contract: none. Precedent: `## Blast Radius` заполнен; mapping MODIFIED vs 8 архивов ≤10; `precedent-documented` (INFO). Manual-config: «Конфигуратор» только как путь ошибки и отрицание приёмки. Pair-поля журнала tools-import неполные — INFO, не блокер.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate нет, TopicReopen не ≥2.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. Implementation-leak в THEN: none.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-20-3.md`. Trigger: смена хэша оси после дописки инструментов эталона. Classifier: G12 `implementation_invariant` (путь приёмки схемы, без смены оси). G8 закрыт текстом, замер 1 из 4 воспроизведён. G9 сужение, G10 остаток, G11 остаток — не блокируют сами по себе, входят в тот же ремонт. Альтернативы смыслового круга и минимального импорта — `reopen-blocked: tools-import`, drop.
- **Layer 5 (Implementation Readiness):** WARNING. Отчёт: `reports/architecture-task-readiness-2026-12-20-3.md`. Trigger: tasks-text-changed. GAP порядка правил G1/G2 совпадают с QC WARNING. Критерий 7 OK. User Task Contract OK. Premise: tools-import подтверждена повторным замером; close-steps-medium подтверждена; нового опровержения нет.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все контроли канонического перечня — смена оси, сценариев и текста задач после user-extend «инструменты эталона».
- **reused:** none.
- **escalated:** QC (срезов >1, текст срезов изменился); design-challenge (хэш оси); task-readiness (текст задач).

### Авто-исправлено (Layer 1)

не применялось

### Классификация Repair Loop

Все открытые блокеры этого прогона — repair, без decision:

1. G12 — путь приёмки S5 (implementation_invariant).
2. QC WARNING 1 / readiness G2 — норма макета в S2.9.
3. QC WARNING 2 / readiness G1 — Инвариант 3 и write-guard для схемы.
4. QC SUGGESTION 3–8 — уточнения Primary, сверок и формулировок; результат и момент приёмки не меняют, входят в тот же ремонт.

Decision нет. Repair attempt этого отчёта: 0, следующий проход ремонта — 1.

### Post-challenge classifier

- G12: правка design/tasks без смены closed axis → Repair Loop.
- Альтернативы Q2 с тегом `reopen-blocked: tools-import` без нового факта против закрытого решения → drop.
- G9, G10, G11: remainder, не отдельная развилка.

### Premise reconciliation текущего прогона

- tools-import: якорь вёл к записи замера; разбор повторил прогон, `tg_МакетЗаголовок` 2785→2785. Предпосылка подтверждена.
- close-steps-medium (ответ 11:54): `.cursor/skills/openspec-archive-change/SKILL.md:243` — закрытие само пишет решения. Подтверждена.
- delivery-remainder, programmatic-switch, slice-model, layout-steps-chat, keep-models: якоря держатся (readiness текущего прогона).
- Новых записей в `refuted_premises[]` нет.

### Развёрнутые карточки развилок

Нет. G12 не развилка: живая ветвь одна — копия схемы из расширения, иначе Primary «в файле есть запрошенная правка» не наступает.

## Источники

- `reports/quality-control-2026-12-20-4.md`
- `reports/design-challenge-2026-12-20-3.md`
- `reports/architecture-task-readiness-2026-12-20-3.md`
- `reports/architecture-extend-coherence-2026-12-20-2.md`
- `reports/verification-2026-12-20-2.md`
- Коды: `rework-risk`, `slice-incomplete`, `implementation_invariant` G12, G9, G10, G11
