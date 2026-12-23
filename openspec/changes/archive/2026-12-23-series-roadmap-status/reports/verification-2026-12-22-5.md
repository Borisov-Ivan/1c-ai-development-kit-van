---
verify_mode: pre-apply
change: series-roadmap-status
date: 2026-12-22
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
  closed_decisions:
    - id: map_membership_explicit
      summary: "В карту заявка попадает только после явного согласия."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: status_map_or_open
      summary: "Если карта есть, просмотр без имени показывает серию."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_asks_stage
      summary: "Если карта есть, создание спрашивает членство и предлагает этап."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: no_map_stays_old
      summary: "Проект без карты живёт как сейчас."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: archive_shows_ready_nodes
      summary: "После закрытия показывают узлы, которые стали доступны."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: roadmaps_catalog
      summary: "Серии живут в каталоге openspec/roadmaps/."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: node_keeps_explore_brief
      summary: "У узла хранится бриф для следующего исследования."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: several_series_ask_which
      summary: "Если серий несколько, просмотр без имени сначала спрашивает карту."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: empty_catalog_not_a_map
      summary: "Пустой каталог после первой настройки ещё не карта."
      closed_at: "2026-12-22T21:34:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_search_name_across_series
      summary: "При нескольких сериях создание сначала ищет имя папки во всех сериях."
      closed_at: "2026-12-22T22:06:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_stage_writes_new_node
      summary: "Выбор этапа с другим будущим именем пишет новый узел."
      closed_at: "2026-12-22T22:45:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: archive_same_name_ask_which_series
      summary: "При закрытии одно имя в нескольких сериях сначала называют эти серии."
      closed_at: "2026-12-22T22:45:00+09:00"
      source: verify-user-answer
      confirmed_by: user
  refuted_premises: []
  open_decision_id: null
  decision_round: 5
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-22T23:18:56+09:00"
    design.md: "2026-12-22T23:19:09+09:00"
    tasks.md: "2026-12-22T23:19:09+09:00"
    specs/change-series-roadmap/spec.md: "2026-12-22T23:19:00+09:00"
    debug.md: "2026-12-22T23:19:12+09:00"
  last_challenge_at: "2026-12-22T23:22:56+09:00"
  artifact_hashes:
    proposal.md: "db9fcfab8fcacafc29456d5cc43d9198028bcefe5fd441e367d4349615681cc7"
    design.md: "10f723fb3a69f530b33e453d893bf3f41738f0f9fd6a1e92f5779d4fdf47da0f"
    tasks.md: "5052243ecb720a2837129c17e904995b4d3dc1883b2d2def6a78c1ea68a7345b"
    tasks.md#normalized: "5052243ecb720a2837129c17e904995b4d3dc1883b2d2def6a78c1ea68a7345b"
    specs/change-series-roadmap/spec.md: "26d3b10855ccde2364cad9b6c543f8a59af36c6ba81a6964b4948b0eb2ae960f"
    debug.md: "af0c27faafe1664d473b42f56d1f7429126cc42fd0fa9af16bcc5f9938720935"
    debug.md#without-slice-gate: "af0c27faafe1664d473b42f56d1f7429126cc42fd0fa9af16bcc5f9938720935"
    design.md#axis: "7dbdfc555d1e0f871267979af87f69ea919a20354c4e3b5e745bbb6dab4acb9a"
    design.md#chosen-variant: "a23601d7b18df35b2114970b3a3dccdba5f821c288886fc090437461a3d074cc"
    design.md#chosen-level: "5ac44b582e284c7b2bca0896b5f1ad39d8f4ef423d3f008cd378b14333bdbc6f"
    design.md#verify-decisions: "59169d1a01c613555649c597142ef23485424a0c20abb5f15221449cb22b2b6a"
    proposal.md#why: "5b8726d39f944ae71882cb9da829bfcd0ff5416e2c80e420d446e6a285e28195"
    tasks.md#slice:S1: "8d02145c490b01c0daaa437c4acc52daf7cd9404500329d3baad39efd24dae7f"
    tasks.md#slice:S2: "8fae1d251d156fcbfd89d8e72fe9cd98b33160c3d19b3931c3f704ecd1a0569e"
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: "17b7a4d0ba6f32c75b9375916ea77207bf877f6307a5322d42b46f7bcfe13e01"
    specs/change-series-roadmap/spec.md#requirement:Карту можно завести без молчаливой записи: "96ac595b52301051b5cc8a713f265e1ba90a87be868e4f704078a8898bb74d8f"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "a71f2ab383dfeae768419ee86347c6d3fea7779280b7f81cf2eec4495a840e9d"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: "85249dd9ef94847f76e08a0aee82779be45f9b1276615479110ffafc0288b474"
    specs/change-series-roadmap/spec.md#requirement:Несколько серий и заявки вне карты на просмотре разделены: "9c46f7a4c2c8f95ec97e6198e543b58057fcfe67d53243f2e33eeab102aa0309"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: "c2ecd737ddaf2435f5ce713cfeac6141223b10dc6045bb239274e3b304516864"
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: "a8199432eeb79aef644c0c0e2a08f6db255bca4e11a74bb0d164dfe9bd3b68e2"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "900a7ccba8d4cadc1c3a3babe3afb5ea2460a43f16752d1426a8fb7d9e218d9e"
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: "62ea8740dbcd4b3e97692efb7c9e87d57a69537a72a4023ac61a83c86ce374db"
    specs/change-series-roadmap/spec.md#requirement:Реализация одной заявки карту не открывает: "c364de2fe3e3cbce8e779a467fa7f1831e5292d5a8e31a82572bcf98c667208e"
  extend_fingerprints:
    "Extend — 2026-12-22": "89da7e5be2f22ec29d08b995b92c3485be93c508f93fb593b8e207ae20f8ec14"
    "Extend — 2026-12-22 создание": "447ac58a8b10491e3a25551924af376ebdca18d78a761b341974d3bd183bda3e"
    "Extend — 2026-12-22 этап и закрытие": "2fe52d1b0592be2088612ec8ed9713862dde0742ef862af385bdaa2aab5c156c"
    "Extend — 2026-12-22 состав узла": "ae7a369ba0cfcc6434d1f41253177ad5f4b36f6db570acd9d9620144065b8700"
    "Extend — 2026-12-22 этап номером": "a10aaaa42aae08b423c53329067f219146136381e755e3fca9113ccf96303da4"
  promise_unchanged: []
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints:
    map_membership_explicit: "cd13908e298eb1720b0b4e8fead75bb5db8928c9dfb13c3a284cc28385229bd7"
    status_map_or_open: "b691f6eac7a9ac98008159a399a82851e88c92eb106b0ef29f663dea764f57bf"
    create_asks_stage: "05018b278a4de9a24439395a9d89b2e4fc008764eb860dcf686108809d006291"
    no_map_stays_old: "4d31cd99cef2928e804d32b5aeaedd44a22ce173b8883206a6f0ff59681d3738"
    archive_shows_ready_nodes: "80d82186422ee20b39d5e70959c1f278ed7c2c64f0a1122b5cea3dd5772d54f1"
    roadmaps_catalog: "676914995a9f6b17ef96eaff176e32c72ac01b34e0aa347c3357db244a759365"
    node_keeps_explore_brief: "6809dd6b81972cfc8b7394b1ca5aa15062bb2ea3fb885a1d77bbfab37dbc7009"
    several_series_ask_which: "46143825d1074d78f6179b6f4e136bae9fd19a5a7db686f82dde9f9eed0b853f"
    empty_catalog_not_a_map: "459d9cc92b85193298003c77998c11d261ddb95ea15d1b8bba951c326a030e94"
    create_search_name_across_series: "dc9aff1e62559ac10c77beeaff797eae8ad202479ff8e98f762ec4f536305c2c"
    create_stage_writes_new_node: "4f7bf4be088eda0a54fe5eb3ffccfda36ec523c34c643b4568c3a6c7b18426c3"
    archive_same_name_ask_which_series: "8318a7aab7e3eece37cd2db1c47dadcb695639724e654462c3699e98e45fe377"
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: "64eb803c863ebb0571e26b932a2fb3cee5bf930b2f6f9c4d0c004fe93925743d"
    .cursor/rules/vertical-slices.mdc: "8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/code-truth-gate.mdc: "19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
  check_cache:
    hygiene-checkboxes@tasks.md: PASS
    slice-gate-markers@S1-S2: PASS
    user-task-contract@tasks.md: none
    external-contract-schema@debug.md: PASS-absent
    external-validity@closed-list: PASS-no-event
    scenario-coverage@change-series-roadmap: 37/37
    code-truth@pre-apply: OK
    precedent-regression@change-series-roadmap: no-modified
    loop-detection@debug.md: PASS
    problem-solution-trace@proposal-specs-tasks: PASS
    slice-coherence@S1-S2: quality-control-2026-12-22-7
    task-readiness@S2: PASS
    premise-reconciliation@current-run: no-refutation
    design-challenge@axis: design-challenge-2026-12-22-6
---

## Резюме для разработчика

series-roadmap-status — можно запускать apply.

Новый узел получает свой номер, своё имя и свой бриф. В одной серии одно текущее имя остаётся у одного узла. Если в серии ещё нет узлов, после согласия пишется первый узел. Если узлы есть, этап предлагают номером.

План дописывает в целевом проекте каталог серий и ссылку на него в паспорте. Просмотр, разбор, создание и закрытие начинают читать эту карту.

Подправил в постановке: новый узел получает свой состав, занятое имя в серии оставляют одному узлу, этап предлагают номером, пустая серия после согласия пишет первый узел.

**Следующий шаг:** `/opsx:apply series-roadmap-status`

Граница: пока в проекте нет ни одной папки серии, просмотр без имени по-прежнему спрашивает открытую заявку. Реализация одной заявки карту не открывает.

Полный отчёт: openspec/changes/series-roadmap-status/reports/verification-2026-12-22-5.md

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются навыки и протокол кита.

**Точки изменения:** протокол первичной настройки, разбор, просмотр состояния, создание, закрытие и граница реализации одной заявки.

**Что НЕ меняется:** проект без каталога серий живёт как сейчас; просмотр с именем заявки остаётся снимком одной заявки; реализация одной заявки карту не читает.

### Подправил в постановке

- Новый узел после выбора этапа получает свой номер, имя и бриф.
- В одной серии одно текущее имя оставляют одному узлу.
- Этап предлагают постоянным номером узла.
- Пустая серия после согласия пишет первый узел.

### К сведению

Фраза «шаг в Конфигураторе» в задаче просмотра — вид ручного исключения статуса узла, не поручение создать реквизиты.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы рабочих задач пустые.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-22-7.md`, 37/37. External Contract Ledger отсутствует. Precedent: дельта только ADDED.
- **Layer 2.5 (Loop Detection):** PASS. Темы с номерами, переоткрытия нет. Запасной счёт правок среза создания выше порога, но темы имеют идентичность.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 37 сценариев названы в срезах.
- **Layer 4 (Independent Challenge):** APPROVE. Отчёт: `reports/design-challenge-2026-12-22-6.md`. Trigger: полный прогон после внутренних дописок.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-22-6.md`. Trigger: полный прогон.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все контроли полного прогона — ось, сценарии и задачи изменились после внутренних дописок.
- **reused:** none.
- **escalated:** quality-control, design-challenge, task-readiness.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

нет. Внутренние дописки: новый узел получает свой состав; занятое имя в серии оставляют одному узлу; этап предлагают номером; пустая серия после согласия пишет первый узел.

## Источники

- `reports/quality-control-2026-12-22-7.md`
- `reports/design-challenge-2026-12-22-6.md`
- `reports/architecture-task-readiness-2026-12-22-6.md`
- `reports/architecture-extend-coherence-2026-12-22-4.md`
- `reports/architecture-extend-coherence-2026-12-22-5.md`
