---
verify_mode: pre-apply
change: update-form-validate
date: 2026-12-20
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
      summary: проверка расползания, извлечение решений и отбор правил при закрытии идут на среднем усилии
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: эти шаги сейчас берут полное усилие общей ячейкой
        anchor: .cursor/rules/model-selection.mdc:194
    - id: keep-models
      summary: создание плана, разбор постановки, сверка с прошлым договором, качество фикса, глубокий разбор и проверка нескольких срезов остаются на нынешних моделях
      closed_at: 2026-12-20
      source: verify-user-answer
      premise:
        claim: эти шаги выбирают решение или страхуют несколько срезов
        anchor: .cursor/rules/model-selection.mdc:186
  refuted_premises:
    - decision_id: close-steps-medium
      refuting_anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
      report: reports/architecture-task-readiness-2026-12-20.md
      detected_at: 2026-12-20
      fingerprint: 40a96bb733dda123e84fa931f96192a2bc0ccc060b45e0f8091a254d867aa5d7
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - извлечение решений при закрытии не имеет вызова, на который садится среднее усилие
    - автоматическая правка макета текущими инструментами сборки не сохраняет рисунки и настройки печати
  artifacts_mtime:
    proposal.md: "2026-12-20T11:06:53"
    design.md: "2026-12-20T11:33:13"
    tasks.md: "2026-12-20T11:33:10"
    debug.md: "2026-12-20T11:49:19"
    specs/managed-form-validation/spec.md: "2026-12-20T11:11:37"
    specs/split-form-layout-modes/spec.md: "2026-12-20T11:12:11"
    specs/subagent-model-mapping/spec.md: "2026-12-20T11:11:36"
  last_challenge_at: "2026-12-20T11:46:25+09:00"
  artifact_hashes:
    proposal.md: 5e5471b0bc779cf06313190751402ada396be11ec1cf869042666e0a0cea323e
    design.md: 3fe27f72e890a202d08d8a9f8bbcf93bfc5204a96f0519d7a8843a2bd8e9048e
    tasks.md: a34a66f3edc00e1834ae64dd5b64fba53c1c1c2866769eb5ee5da36ad71267ed
    tasks.md#normalized: a34a66f3edc00e1834ae64dd5b64fba53c1c1c2866769eb5ee5da36ad71267ed
    debug.md: 7c99183c698b833c62adaba43ab4d46af36c360b31f709514cc82927fe7a1f39
    debug.md#without-slice-gate: 7c99183c698b833c62adaba43ab4d46af36c360b31f709514cc82927fe7a1f39
    design.md#axis: 67b81f1e1fe866a5b874090cf3c0a3d4766132261a4108552f553d2d4c36576b
    proposal.md#why: 1e102638b02d7875bc84739d6618f5fd8e9ae66fe75881326d56bdd0868fc0d0
    design.md#verify-decisions: 9dad62f7903973699ae4e9bd3db79ecdbbb96f64a49eed055b0ba8bda0d27b7e
    tasks.md#slice:S1: 87a48afa0a7ccbe3028a951682e73ed2977c34fe5eddbad7d3c0bbe98b9224a3
    tasks.md#slice:S2: ccbf7967fbbfc14eb6df8132a06908e15b89cbe69a332285a24b5799ba047a30
    tasks.md#slice:S3: aa68b7858e092e4dd75476bc865bf587ebe7c511eb287e177d8990fe89bcccb4
    specs/managed-form-validation/spec.md: ac543f5e973af1085c1727fc3f4a7fc25b8852f0ae6873c894ff211bffe503de
    specs/split-form-layout-modes/spec.md: 01af3efa4f91bb8cf032ae0682e3c5052958bf818f7d0f25893ff4ecc82f120e
    specs/subagent-model-mapping/spec.md: 2193d605702b433da2b4e81abb7f65ff174dcb104197e2c84a252a394ffd18a4
    specs/managed-form-validation/spec.md#requirement:Проверка выгруженной формы запускается и показывает ошибки структуры: 0bfb98446ab69dd7d179604f9ed0d9239726d2a6bafae9cf37c7887acaf93d16
    specs/managed-form-validation/spec.md#requirement:Текст навыка совпадает с проверкой: ff406aa0bb84ea4ba4e9d4538555413d68d3b76a24fa2f049f8037153aee2f0e
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба во время выполнения меняет ручную и программную поставку: 6d91923574b0a2199ca9b4869f9b4c60f6c8e9981a4e7adde59c2190d4df3173
    specs/split-form-layout-modes/spec.md#requirement:После смены режима правится то, что умеет инструмент: 5f1b8b9bcb061756dffa287cc10adb4d686b3467f421525c6d9dad8090e0ce06
    specs/split-form-layout-modes/spec.md#requirement:Без явной просьбы режим не меняется: f6fc5532e6211f2dbb1207fc67075e5d0476fc741343354d72481791fbc39abd
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет и не открывает прочие файлы метаданных: c81207e7fec210c837e16daec1a016321f81ceb860cb602ff86fc8c5888f20b7
    specs/subagent-model-mapping/spec.md#requirement:Раскладка срезов и задач идёт на модели чата: 3262d6c5cdd54fb8f1dcf3831204bfeaa205c6247814c4161e56935a29104084
    specs/subagent-model-mapping/spec.md#requirement:Проверка расползания и отбор правил при закрытии идут на среднем усилии: 97820c8292cf126da12299a4855dc48ea0e10fa296de8cc16b1297b2011cca79
    specs/subagent-model-mapping/spec.md#requirement:Создание плана и проверка нескольких срезов сохраняют нынешние модели: c7b0247ad727a3be4fc08874d328bfb481bd41b40a31ab00a35a2407b4642617
  extend_fingerprints: {}
  promise_unchanged: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints:
    delivery-remainder: d69ae777981b93d930604d5a88e1e2da69201cba7963565a461e66cad05e865b
    programmatic-switch: 4bad1656f12ac22e39adc8838ec5cc39102c1be7c93c69adec71165afa367104
    slice-model: 90640bbf0e5b024400cd6a0f949eba0f987fb68acf6d4093bb869d5e76d03068
    layout-steps-chat: b2e0a1797073aa49b7a6d2ecd89eefbe062ed4533c75e92e3165fde85306e6e5
    close-steps-medium: 369184953f327da817bece0115664c8ba9a2f1d26e48cba89fca95b7ca7b17f5
    keep-models: dc7d42dce292612d350a63b6b29af9256ccd12c1a2af24a17145f29a1e34844b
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
    hygiene-checkboxes: first-full
    slice-gate-markers: first-full
    user-task-contract: first-full
    external-validity: first-full
    scenario-coverage: first-full
    code-truth: first-full
    precedent-regression: first-full
    loop-detection: first-full
    problem-solution-trace: first-full
    design-challenge: first-full
    task-readiness: first-full
    premise-reconciliation: current-run
---

## Резюме для разработчика

update-form-validate — до старта нужен ваш выбор по логике закрытия заявки и правки макета.

До выполнения два ответа меняют видимый результат: кто записывает решения при закрытии, и сохранится ли рисунок в макете после просьбы править его напрямую.

**Что решить: ответы на пакет вопросов**

В постановке записано, что извлечение решений при закрытии идёт на среднем усилии. Записать это как отдельный вызов нельзя: закрытие само читает отчёты и пишет файлы решений (`.cursor/skills/openspec-archive-change/SKILL.md:243`). Проверка расползания при дописке и отбор правил при закрытии вызываются отдельно и от этого вопроса не зависят.

1. **Кто при закрытии заявки записывает решения**
   - **A.** Появляется отдельный вызов извлечения решений, он идёт на среднем усилии. На каждом закрытии будет ещё один платный вызов.
   - **B.** Закрытие само записывает решения, как сейчас. Среднее усилие остаётся у проверки расползания и у отбора правил.
2. **Макет с рисунком или настройками печати**
   Просьба «поправь макет напрямую» по плану правит файл через разбор и сборку. В текущих скриптах сборки и разбора макета нет рисунков и настроек печати; эталон сборки v1.64 их сохраняет (`C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-mxl-compile\scripts\mxl-compile.ps1`).
   - **A.** Если в макете есть рисунок, картинка или настройка печати, файл не меняется, и в том же ответе сказано, что эту правку делает человек. Печатная форма с логотипом почти всегда уйдёт человеку.
   - **B.** Скрипты сборки и разбора макета обновляются по эталону, и такая просьба сохраняет рисунки и печать. В заявку входят ещё два скрипта и тексты навыков.

**Следующий шаг:** ответьте на весь пакет в одном сообщении (номера и буквы). После записи ответов шаг называется по таблице глубины для этой дельты: короткая сверка изменённого так и называется; смена формулы, момента правила, порядка шагов или сценария называет полную проверку; починка с прежним результатом называет реализацию.

Полный отчёт: openspec/changes/update-form-validate/reports/verification-2026-12-20.md

План заменяет скрипт проверки формы копией эталона v1.45, учит правку формы снимать элементы и менять свойства, и по явной просьбе на выполнении записывает автоматическую поставку формы или макета с пометкой пользователя. Нарезка срезов и задач уходит на модель чата. Проверка расползания и отбор правил при закрытии остаются на среднем усилии независимо от ответа на первый вопрос.

## Решения до apply

### 1. Кто записывает решения при закрытии

**Цель:** при закрытии заявки извлечение решений, проверка расползания и отбор правил идут на среднем усилии, а не на полном.

**Что в тексте сейчас.** Шаг извлечения решений в навыке закрытия сам читает `reports/architecture-*.md` и создаёт файлы ADR. Отдельного вызова с режимом извлечения решений нет. Отбор правил при закрытии — отдельный вызов, он в плане остаётся. Проверка расползания при дописке — отдельный вызов, он в плане остаётся.

**Что предлагает план.** Строка таблицы назначает среднее усилие трём шагам, включая извлечение решений.

**Почему это развилка.** Для извлечения решений вызова, которому назначается усилие, сейчас нет. Оставить строку на будущее и завести новый вызов — разный результат на закрытии.

**Варианты решения.**

- **A. Поручить извлечение отдельному вызову** — при закрытии появляется вызов на среднем усилии; **компромисс:** каждое закрытие тратит ещё один платный вызов.
- **B. Оставить запись решений в чате** — среднее усилие остаётся у расползания и отбора правил; **компромисс:** обещание «извлечение решений на среднем усилии» из постановки уходит.

**Влияет на:** будет ли при закрытии заявки отдельная карточка вызова.

### 2. Макет с рисунками

**Цель:** явная просьба править макет напрямую принимается и правит файл, а то, чего инструмент не умеет, называется человеку в том же ответе.

**Что в тексте сейчас.** Правка макета идёт через сборку из описания. Скрипты сборки и разбора макета в kit не содержат рисунков и картинок. Эталон сборки рисунки содержит.

**Почему это развилка.** Круг «разобрать и собрать» текущими скриптами на макете с рисунком не сохраняет рисунок. Отдать такой макет человеку или обновить инструменты — разный файл на диске.

**Варианты решения.**

- **A. Такой макет человеку** — файл с рисунком или настройкой печати не меняется, в ответе сказано, что правку делает человек; **компромисс:** просьба про печатную форму с логотипом почти всегда уйдёт человеку.
- **B. Обновить инструменты макета** — копия эталона сборки и разбора, сверка, лицензия, тексты навыков; **компромисс:** охват заявки растёт на два скрипта.

**Влияет на:** сохранится ли рисунок в макете после просьбы «поправь макет напрямую».

Остальное (порядок модуля и формы, опорный прогон проверки, соседние формы при старом общем поле режима, строка основной спецификации моделей, отказ защиты поддержки, чтение навигатора шаблонов) дописывается в постановку после этих ответов и выбора не требует.

## Что меняется в постановке

**Расширение / конфигурация:** прикладной выгрузки нет. Меняется поставка kit.

**Точки изменения:**

- `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` — полная копия эталона v1.45, чтобы проверка запускалась в Windows PowerShell 5.1 и ловила повтор имён, типы и обработчики модуля.
- `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1` — полная копия эталона v1.60, чтобы правка умела снимать элементы и менять свойства.
- `.cursor/rules/forms-mxl-mode-gate.mdc` — явная просьба на выполнении переводит форму на автоматическую поставку и принимает такую просьбу для макета.
- `.cursor/rules/model-selection.mdc` — нарезка срезов и задач без отдельной модели; проверка расползания и отбор правил при закрытии на среднем усилии.

**Что остаётся прежним:** без явной просьбы записанная ручная поставка остаётся ручной. Создание плана, разбор постановки и проверка заявки из нескольких срезов остаются на своих моделях. Синонимы, реквизиты и состав объекта по просьбе «напрямую» не правятся.

**Связанные ADR / архив:** ADR-0018 (молчаливый выбор режима по-прежнему запрещён), ADR-0025 (проверка нескольких срезов остаётся на старшей модели), архив `2026-09-02-skip-form-mode-module-only` (логика «только модуль» не перезаписывает записанный режим).

### К сведению

Донор проверки формы на месте: 193709 байт, SHA-256 совпадает с задачей сверки, метка кодировки есть. Донор правки формы: v1.60, 595821 байт, тот же хэш, что в задаче сверки. Реестра внешнего контракта нет, нового события из закрытого перечня нет. Петли приёмки нет: задач ещё не сдавали.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и маркеры `slice-gate` на месте, `form_mode: n/a` соответствует заявке без прикладных форм.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-20-2.md`. CRITICAL нет. WARNING: сценарий извлечения решений ненаблюдаем, потому что вызова нет. External validity PASS (реестра нет, события из перечня нет). User Task Contract: none. Precedent: дельта только ADDED; `## Blast Radius` заполнен; архивов capability `subagent-model-mapping` больше десяти — `precedent-audit-budget-exceeded` (INFO, не блокирует). Code-Truth: до разработки, фантомов на закрытых задачах нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions и секций Extend нет. TopicReopen 0, PatchRounds 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Пункты Why покрыты требованиями. У каждого требования есть сценарий. 25 сценариев названы в `design.md` § Slices. У каждого среза есть рабочие задачи и одна приёмка. Маркеров implementation-leak в THEN нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-20.md`. Trigger: первый pre-apply и сужение архивного контракта записанного режима. Classifier: G4 — продуктовая развилка макета (в чат). G1, G2, G3, G6, G7 — `implementation_invariant`, repair после ответа. Альтернатива разового разрешения без смены режима — `reopen-blocked: programmatic-switch`, в чат не выносится. Альтернатива «раскладка на среднем хвосте» — `reopen-blocked: slice-model`, в чат не выносится.
- **Layer 5 (Implementation Readiness):** WARNING. Отчёт: `reports/architecture-task-readiness-2026-12-20.md`. Trigger: первый прогон, `task-readiness` в invalidation_map, копия сторонних скриптов. Блокирующих пробелов нет. G1 совпадает с опровержением предпосылки. Критерий 7: замечания об избыточности нет.

### Каскад дельты

- **verify_depth:** full (первый прогон, снимка не было).
- **recomputed:** все check_id — cache miss.
- **reused:** нет.
- **escalated:** quality-control, design-challenge, task-readiness — первый прогон.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

1. `close-steps-medium` / извлечение решений. Premise refuted. `refuting_anchor` `.cursor/skills/openspec-archive-change/SKILL.md:243`. Fingerprint `40a96bb733dda123e84fa931f96192a2bc0ccc060b45e0f8091a254d867aa5d7`. Варианты чата A (завести вызов) / B (оставить запись в чате). Проверка расползания (`scope-coherence-audit` в дописке) и отбор правил (`invariant-extraction` в закрытии) предпосылкой не опровергнуты.
2. Макет. `design-challenge` G4. Kit `1c-mxl/compile` и `1c-mxl/decompile` не содержат drawing/picture/printSettings. Эталон `mxl-compile` v1.64 и `mxl-decompile` v1.32 содержат drawings и printSettings. Варианты чата A (человеку) / B (обновить инструменты).

Repair после ответа, не в этом прогоне: G1 MODIFIED основной спецификации моделей; G2 порядок «модуль, затем форма», заготовки модуля через написание кода; G3 опорный прогон проверки; G5 пояснение второго вызова читается через таблицу шагов (видимый результат «второго вызова нет» у обеих веток один, вопрос не задавался); G6 карта режимов на все формы при старом общем поле; G7 отказ защиты поддержки в design; чтение `1c-agent-patterns/SKILL.md` в задаче сверки.

### К сведению (простота)

`reports/architecture-new-2026-12-20.md` (`mode: design`) содержит `## Simplicity Check`. Отчёт нарезки срезов шапки `mode` не имеет — строка контроля простоты к нему не применяется.

## Источники

- `reports/quality-control-2026-12-20-2.md`
- `reports/design-challenge-2026-12-20.md`
- `reports/architecture-task-readiness-2026-12-20.md`
- Алерты: `rework-risk`, `premise-refuted` (`close-steps-medium`), `precedent-documented`, `precedent-audit-budget-exceeded`
