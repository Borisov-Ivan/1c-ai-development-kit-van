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
    - id: close-steps-medium
      summary: среднее усилие остаётся у проверки расползания и отбора правил; извлечение решений делает само закрытие
      closed_at: 2026-12-20T11:54:00
      source: verify-user-answer
      premise:
        claim: шаг закрытия сам читает отчёты и пишет файлы решений; отдельного вызова в этом шаге нет
        anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
    - id: layout-drawings
      summary: макет с рисунком, картинкой или настройкой печати не меняется; в том же ответе сказано, что правку делает человек
      closed_at: 2026-12-20T11:54:00
      source: verify-user-answer
      premise:
        claim: текущие скрипты сборки и разбора макета не сохраняют рисунки и настройки печати; эталон сборки их сохраняет
        anchor: .cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1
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
  open_known_questions:
    - обычный макет без рисунка не воспроизводится кругом разбора и сборки, а постановка обещает, что иначе он правится сразу
  artifacts_mtime:
    proposal.md: "2026-12-20T12:14:21"
    design.md: "2026-12-20T12:14:37"
    tasks.md: "2026-12-20T12:14:39"
    debug.md: "2026-12-20T12:33:40"
    specs/managed-form-validation/spec.md: "2026-12-20T11:11:37"
    specs/split-form-layout-modes/spec.md: "2026-12-20T11:58:56"
    specs/subagent-model-mapping/spec.md: "2026-12-20T12:06:12"
  last_challenge_at: "2026-12-20T12:31:27+09:00"
  artifact_hashes:
    proposal.md: 8d872c3f33bfb731e4462ba2c9d12b6dd04105f74b01f415beeb8fc181f4ab26
    design.md: f0457bd1707000ec0d753e636ebb11b6e76d3fc603c1db83e141ec9fef514ca4
    tasks.md: 19d28cf7cb81137deff63fae6c7ff84e21196a9e062a6e47c0afcc4c3128d11b
    tasks.md#normalized: 19d28cf7cb81137deff63fae6c7ff84e21196a9e062a6e47c0afcc4c3128d11b
    debug.md: 9a464c0bda0acb8cb7621ae3be2f6b66b2d57eb312005f78106224cc89b21b95
    debug.md#without-slice-gate: 9a464c0bda0acb8cb7621ae3be2f6b66b2d57eb312005f78106224cc89b21b95
    design.md#axis: 3759122ac907bfcc077bdcae5b2b65fd45ac62fdb8936ae243a21e865b9914d2
    proposal.md#why: 68ff1117de04c673174b7cfc1b6a2f1f8dc2dce7be9c518f8a63a42f85bd444a
    design.md#verify-decisions: 07e3bbed2fcd7097ca3fba1b4265d00312318ce42713c06ba8e21edda7090608
    tasks.md#slice:S1: 959c262fae41126b8d4e6a3002de38b4576bc9d1126e801aaebfb679ef4d3d6b
    tasks.md#slice:S2: 1c30f44acbbd560a93eb18640d03d031acd3185f7277f6d5358571e4c46d498a
    tasks.md#slice:S3: 585e1385421f935dc8783bc472a76acc384623c7be26c6bbf5c2ea864766cd91
    specs/managed-form-validation/spec.md: ac543f5e973af1085c1727fc3f4a7fc25b8852f0ae6873c894ff211bffe503de
    specs/split-form-layout-modes/spec.md: b636bc5b93ea091e328bc6f8a9ea0996d66df94bde0d92870de2a96fade9daf4
    specs/subagent-model-mapping/spec.md: b8bee838d670bd7a21d8f708d50651adbc418e03acba60f464a3c79d804356b1
    specs/managed-form-validation/spec.md#requirement:Проверка выгруженной формы запускается и показывает ошибки структуры: 0bfb98446ab69dd7d179604f9ed0d9239726d2a6bafae9cf37c7887acaf93d16
    specs/managed-form-validation/spec.md#requirement:Текст навыка совпадает с проверкой: ff406aa0bb84ea4ba4e9d4538555413d68d3b76a24fa2f049f8037153aee2f0e
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба во время выполнения меняет ручную и программную поставку: 6d91923574b0a2199ca9b4869f9b4c60f6c8e9981a4e7adde59c2190d4df3173
    specs/split-form-layout-modes/spec.md#requirement:После смены режима правится то, что умеет инструмент: 5f1b8b9bcb061756dffa287cc10adb4d686b3467f421525c6d9dad8090e0ce06
    specs/split-form-layout-modes/spec.md#requirement:Без явной просьбы режим не меняется: f6fc5532e6211f2dbb1207fc67075e5d0476fc741343354d72481791fbc39abd
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет и не открывает прочие файлы метаданных: c9941243119625ae481d75e3d920f52b3ff1894f6f9e1e827c26da986038c165
    specs/subagent-model-mapping/spec.md#requirement:Раскладка срезов и задач идёт на модели чата: 3262d6c5cdd54fb8f1dcf3831204bfeaa205c6247814c4161e56935a29104084
    specs/subagent-model-mapping/spec.md#requirement:Проверка расползания и отбор правил при закрытии идут на среднем усилии: 23155b0f1b2ad20cf2f908967702230681a543ceb6692827af515c5df8b170ae
    specs/subagent-model-mapping/spec.md#requirement:Создание плана и проверка нескольких срезов сохраняют нынешние модели: 1444f0ec7fe70a096256d61ef63c0f19d9bf3d37dca1713d3a67e967e672238e
    specs/subagent-model-mapping/spec.md#requirement:Мэппинг ролей на актуальные модели: d57df30435469864f87feb3e1452c320717e4ab2bc7d16c299645ad3eb9defe0
    specs/subagent-model-mapping/spec.md#requirement:Самосверка enum перед вызовом с model=: 0914ed9634a1ac83c22d00e1938a482005e3203d04aa952f108d2fc855e06b23
  extend_fingerprints:
    "Extend — 2026-12-20": 3ac90fc8c7bb8ee66ed2d9ef331b657dc1a072bf817d93b8f7ddc041cf782b8c
  promise_unchanged: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints:
    delivery-remainder: d69ae777981b93d930604d5a88e1e2da69201cba7963565a461e66cad05e865b
    programmatic-switch: 4bad1656f12ac22e39adc8838ec5cc39102c1be7c93c69adec71165afa367104
    slice-model: 90640bbf0e5b024400cd6a0f949eba0f987fb68acf6d4093bb869d5e76d03068
    layout-steps-chat: b2e0a1797073aa49b7a6d2ecd89eefbe062ed4533c75e92e3165fde85306e6e5
    close-steps-medium: 350353560fa1a9faf3213731b9d1ac27392cb748082ddfdc0c248f6956e0fbcc
    keep-models: dc7d42dce292612d350a63b6b29af9256ccd12c1a2af24a17145f29a1e34844b
    layout-drawings: 98fddc290edca46120ddb010e5cf181cf1c9ad40579edc25f67433221b8cc7b4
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

update-form-validate — до старта нужен ваш выбор по логике правки макета.

Уже зафиксировано: закрытие само записывает решения; среднее усилие остаётся у проверки расползания и отбора правил; макет с рисунком, картинкой или настройкой печати не меняется, скрипты макета не обновляются.
Новый вопрос: что делать с обычным макетом без рисунка, если круг разбора и сборки не возвращает тот же файл. Прежние решения не пересматриваются.

**Что решить: просьба «поправь макет напрямую» на обычном макете без рисунка**

Вы выбрали: макет с рисунком не меняется, а файл без рисунка правится, если разбор и обратная сборка вернули тот же макет. Записать обещание «иначе макет правится сразу» нельзя: на четырёх макетах без рисунка текущие скрипты не вернули тот же файл ни разу (`reports/design-challenge-2026-12-20-2.md`, таблица замера). Разбор выбрасывает пустые ячейки и даёт форматам свои имена (`.cursor/skills/1c-mxl/decompile/SKILL.md:49`). При несовпадении файл не портится, но правка автоматическим путём на этих макетах не наступает: в том же ответе почти всегда будет сказано, что правит человек.

- **A. Оставить просьбу про макет.** Разрешение записывается. Файл меняется, только если собранный макет совпал с исходным. На обычных макетах почти всегда в том же ответе будет сказано, что правит человек.
- **B. Убрать правку макета из этой заявки.** Просьба «поправь макет напрямую» этой работой не принимается: макет по-прежнему ждёт отдельного разрешения, файл не трогаем. Проверка формы, правка формы и выбор моделей остаются.

**Следующий шаг:** ответьте в чате (A или B). После записи ответа шаг называется по таблице глубины для этой дельты: короткая сверка изменённого так и называется; смена формулы, момента правила, порядка шагов или сценария называет полную проверку; починка с прежним результатом называет реализацию.

Полный отчёт: openspec/changes/update-form-validate/reports/verification-2026-12-20-2.md

План по-прежнему заменяет скрипт проверки формы копией эталона, учит правку формы снимать элементы и менять свойства, и по явной просьбе записывает автоматическую поставку формы с пометкой пользователя. Нарезка срезов и задач остаётся на модели чата. Проверка расползания и отбор правил при закрытии остаются на среднем усилии.

## Решения до apply

### 1. Обычный макет без рисунка

**В чём проблема.** Постановка обещает, что после просьбы править макет напрямую файл меняется, если обратная сборка его воспроизводит. На проверенных обычных макетах сборка исходный файл не возвращает.

**На что влияет.** После просьбы «поправь макет напрямую» человек почти всегда получит тот же ответ, что сегодня: макет правит он сам. Разница только в том, записывается ли разрешение.

**Если выбрать A / B.** **A** — просьба принимается и записывается, файл меняется лишь при совпадении; на обычных макетах почти всегда правит человек. **B** — эта заявка макет не трогает; просьба про макет остаётся как сегодня.

**Что в тексте сейчас.** Разбор выбрасывает пустые ячейки строки с общим форматом (`.cursor/skills/1c-mxl/decompile/SKILL.md:49`). Сборка пишет файл относительно текущего каталога (`.cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1:720`). Замер четырёх макетов без рисунка, картинки и настройки печати: совпадений 0 из 4 и по байтам, и по составу (`reports/design-challenge-2026-12-20-2.md`).

**Что предлагает план.** Перед правкой макет разбирается и собирается обратно. Если файл не совпал или в нём есть рисунок, картинка или настройка печати, файл не меняется и в том же ответе сказано, что правку делает человек. Иначе макет правится сразу. Сценарий «Макет при ручных формах» обещает, что макет правится автоматическим путём.

**Почему это развилка.** Ветка «иначе правится сразу» на проверенных макетах не наступает. Оставить запись разрешения с честным «почти всегда человеку» и убрать ветку макета из заявки — разный ответ на ту же просьбу.

**Варианты решения.**

- **A. Оставить просьбу про макет** — разрешение записывается, правка только при совпадении файла; **компромисс:** на обычных макетах почти всегда правит человек.
- **B. Убрать правку макета из этой заявки** — просьба про макет этой работой не принимается; **компромисс:** жалоба «поправь макет напрямую» в этой заявке не закрывается.

**Влияет на:** изменится ли файл макета после просьбы «поправь напрямую», если в нём нет рисунка.

**Что изменится после выбора.** Текст результата, критерия приёмки и сценария макета приведётся к выбранному ответу. Рисунки и обновление скриптов макета не пересматриваются.

**Источники:** `reports/design-challenge-2026-12-20-2.md`, `reports/quality-control-2026-12-20-3.md`.

Остальное (путь вывода обратной сборки относительно текущего каталога, ссылка шаблона проверки расползания на таблицу шагов, перечень трёх изменённых сценариев в матрице среза) дописывается в постановку после этого ответа и выбора не требует.

## Что меняется в постановке

**Расширение / конфигурация:** прикладной выгрузки нет. Меняется поставка kit.

**Точки изменения:**

- `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` — полная копия эталона v1.45, чтобы проверка запускалась в Windows PowerShell 5.1 и ловила повтор имён, типы и обработчики модуля.
- `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1` — полная копия эталона v1.60, чтобы правка умела снимать элементы и менять свойства.
- `.cursor/rules/forms-mxl-mode-gate.mdc` — явная просьба на выполнении переводит форму на автоматическую поставку.
- `.cursor/rules/model-selection.mdc` — нарезка срезов и задач без отдельной модели; проверка расползания и отбор правил при закрытии на среднем усилии.

**Что остаётся прежним:** без явной просьбы записанная ручная поставка остаётся ручной. Создание плана, разбор постановки и проверка заявки из нескольких срезов остаются на своих моделях. Синонимы, реквизиты и состав объекта по просьбе «напрямую» не правятся. Макет с рисунком не меняется.

**Связанные ADR / архив:** ADR-0018 (молчаливый выбор режима по-прежнему запрещён), ADR-0025 (проверка нескольких срезов остаётся на старшей модели), архив `2026-09-02-skip-form-mode-module-only` (логика «только модуль» не перезаписывает записанный режим).

### К сведению

Донор проверки формы на месте: 193709 байт, SHA-256 совпадает с задачей сверки. Донор правки формы: v1.60, 595821 байт. Реестра внешнего контракта нет. Петли приёмки нет.

После ответа останутся две дописки без нового выбора: запуск обратной сборки макета с путём относительно текущего каталога, и ссылка шаблона проверки расползания на таблицу шагов. Если файл шаблона вне охвата, расхождение пишется в журнал и файл не правится.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и маркеры `slice-gate` на месте, `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-20-3.md`. CRITICAL нет. WARNING `rework-risk`: признак совпадения макета не назван, круг не воспроизводит обычный макет. Тот же факт закрывает продуктовая развилка Layer 4, отдельным вопросом про байты и содержимое не выносится. External validity PASS. User Task Contract: none. Precedent: `## Blast Radius` заполнен, `precedent-documented` (INFO). Каталог архивов capability `subagent-model-mapping` на прошлом прогоне превысил 10 — `precedent-audit-budget-exceeded` (INFO). Code-Truth: до разработки, фантомов нет. SUGGESTION перечня сценариев S3, хвоста навигатора и формулировки S3.4 — после ответа, результат не меняют.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions нет. Одна секция Extend, отчёт `reports/architecture-extend-coherence-2026-12-20.md` есть. TopicReopen 0, PatchRounds 0.
- **Layer 3 (Problem-Solution Trace):** PASS. У требований есть сценарии, 26 добавленных и 3 изменённых названы в задачах. Маркеров implementation-leak в THEN нет.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-20-2.md`. Trigger: `axis-hash-changed`. Classifier: G1–G7 закрыты текстом. G8 — продуктовая развилка, в чат. G9 и G10 — остаток после ответа, в чат не выносятся. Обновление скриптов макета — `reopen-blocked: layout-drawings`. Разовое разрешение без смены режима — `reopen-blocked: programmatic-switch`.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-20-2.md`. Trigger: текст задач изменился, особых поводов старшей модели нет. Блокирующих пробелов нет. Критерий 7: замечания об избыточности нет.

### Каскад дельты

- **verify_depth:** full (новый сценарий, смена контракта поведения и ответа заказчика, который меняет правило).
- **recomputed:** все check_id — ось и сценарии изменились, кэш прошлого снимка не переиспользован.
- **reused:** нет.
- **escalated:** quality-control, design-challenge, task-readiness — полный прогон. Scope coherence: `reports/architecture-extend-coherence-2026-12-20.md`, verdict drift-warning, две цели в одной заявке уже подтверждены заказчиком на создании, новым вопросом не становятся.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

1. Обычный макет. `design-challenge` G8. Premise `layout-drawings` частично опровергнута: защита рисунка верна, ожидание что обычный макет совпадёт и будет правиться — нет. Fingerprint `6e0cf8be8522151acccea5c592181d850240bae2944f4a1b0a0c073e013a1614`. Варианты чата A (оставить честную ветку) / B (убрать ветку макета). QC-вариант «сравнивать по содержимому» не выносится: тот же замер показывает потери состава, не только байтов.

Остаток после ответа, не вопрос: G9 — `mxl-compile.ps1:720` и `mxl-decompile.ps1:633` склеивают путь вывода с текущим каталогом; G10 — шаблон проверки расползания в `1c-agent-patterns/architect.md` показывает вызов без модели.

### К сведению (простота)

`reports/architecture-new-2026-12-20.md` содержит Simplicity Check. Отчёт согласованности охвата и отчёты этого прогона Simplicity Check не содержат — для этих режимов секция не требуется.

## Источники

- `reports/quality-control-2026-12-20-3.md`
- `reports/design-challenge-2026-12-20-2.md`
- `reports/architecture-task-readiness-2026-12-20-2.md`
- `reports/architecture-extend-coherence-2026-12-20.md`
- Алерты: `rework-risk`, `premise-refuted` (`layout-drawings`), `precedent-documented`, `precedent-audit-budget-exceeded`
