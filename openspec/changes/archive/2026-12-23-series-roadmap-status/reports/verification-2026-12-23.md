---
verify_mode: pre-apply
change: series-roadmap-status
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
  repair_attempt: 0
  accepted_tasks:
    - S1.1
    - S1.2
    - S1.3
    - S1.4
    - S1.5
    - S1.6
    - S1.7
    - S1.8
    - S1.9
    - S1.10
    - S1.19
    - S1.11
    - S1.12
    - S1.13
    - S1.14
    - S1.15
    - S1.16
    - S1.17
    - S1.18
    - S2.1
    - S2.2
    - S2.3
    - S2.4
    - S2.5
    - S2.6
    - S2.7
    - S2.8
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
    proposal.md: "2026-12-23T10:11:40+09:00"
    design.md: "2026-12-23T10:11:41+09:00"
    tasks.md: "2026-12-23T10:11:43+09:00"
    specs/change-series-roadmap/spec.md: "2026-12-23T10:11:42+09:00"
    debug.md: "2026-12-23T10:11:56+09:00"
  last_challenge_at: "2026-12-23T10:16:52+09:00"
  artifact_hashes:
    proposal.md: "bc0b0d275a0d87aa95e97914381a817f82bdcabc5ff0fee1c640c2b5c6a2cff2"
    design.md: "d9d8a39b5f8aec1fcd6acf62322fb3fd8eace2d892bd3352d36c953498578ddf"
    tasks.md: "60f20b3567241af5832768142d0ffbdb45ce0f8df478763fb20c0a724165a759"
    tasks.md#normalized: "0215c4a82a774b310286671f42ee01e3520caca691d6642da74e13412c547c39"
    specs/change-series-roadmap/spec.md: "f6f2cf10927df4ba2c6e663cce7f13794208d32623978988bebe8b3df72e4efb"
    debug.md: "10dff532cb396f6173cc0404497b8842175ceaa62b031f53b5bf6c7ad72a9a4d"
    debug.md#without-slice-gate: "a8718582843171cf25d2e4f7241a0fa75bc5b3bde9b497d285e22c16f28ae2ab"
    design.md#axis: "4620e83c1fb57ba97107a1772d0227051ff078faff5f9f5617ccef68dcb1968d"
    design.md#chosen-variant: "d85b3df7c1442d84f086299f947478daafda69caded68b4b15557ef1141972fd"
    design.md#chosen-level: "15f459153c826f230caa55aa13a6f7edc7fc784e8051fbdac0ed19ac4cc7a7b6"
    design.md#verify-decisions: "59169d1a01c613555649c597142ef23485424a0c20abb5f15221449cb22b2b6a"
    proposal.md#why: "5b8726d39f944ae71882cb9da829bfcd0ff5416e2c80e420d446e6a285e28195"
    tasks.md#slice:S1: "e37a06e5809dbbea6f09e671ca3935978d40f69d8400eee5fb5bc32af9dda767"
    tasks.md#slice:S2: "67955acfefb3eb3a012975f870d441fa53a75143691d21b4298f4b7af390ed41"
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: "32688839b3f99a66125eeae9c355dd255f37dd073e1196104691652d88638fb0"
    specs/change-series-roadmap/spec.md#requirement:Карту можно завести без молчаливой записи: "96ac595b52301051b5cc8a713f265e1ba90a87be868e4f704078a8898bb74d8f"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "40a0c1278e9a33c3abbe5cc6c6b28ea38eeb594a9f4f2e97d42f8e4f0d7e2c1f"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: "85249dd9ef94847f76e08a0aee82779be45f9b1276615479110ffafc0288b474"
    specs/change-series-roadmap/spec.md#requirement:Несколько серий и заявки вне карты на просмотре разделены: "9c46f7a4c2c8f95ec97e6198e543b58057fcfe67d53243f2e33eeab102aa0309"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: "c2ecd737ddaf2435f5ce713cfeac6141223b10dc6045bb239274e3b304516864"
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: "bc1c2dfc65a88e749b09c5d4ccafbee17e2ce334d1a34ac4bc4dbc01f2107eda"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "900a7ccba8d4cadc1c3a3babe3afb5ea2460a43f16752d1426a8fb7d9e218d9e"
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: "62ea8740dbcd4b3e97692efb7c9e87d57a69537a72a4023ac61a83c86ce374db"
    specs/change-series-roadmap/spec.md#requirement:Реализация одной заявки карту не открывает: "c364de2fe3e3cbce8e779a467fa7f1831e5292d5a8e31a82572bcf98c667208e"
  extend_fingerprints:
    "Extend — 2026-12-22": "89da7e5be2f22ec29d08b995b92c3485be93c508f93fb593b8e207ae20f8ec14"
    "Extend — 2026-12-22 создание": "447ac58a8b10491e3a25551924af376ebdca18d78a761b341974d3bd183bda3e"
    "Extend — 2026-12-22 этап и закрытие": "2fe52d1b0592be2088612ec8ed9713862dde0742ef862af385bdaa2aab5c156c"
    "Extend — 2026-12-22 состав узла": "ae7a369ba0cfcc6434d1f41253177ad5f4b36f6db570acd9d9620144065b8700"
    "Extend — 2026-12-22 этап номером": "a10aaaa42aae08b423c53329067f219146136381e755e3fca9113ccf96303da4"
    "Extend — 2026-12-23": "4dc903dc5b74be0631a415d83eada3e3da151a84a0cce53729e49de85bb37741"
    "Extend — 2026-12-23 место постановки": "2fac7138f8528d90bf4c9b305a7aef485a88b8bb5b98bf2840efb3af6c47d9b1"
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
    scenario-coverage@change-series-roadmap: 43/43
    code-truth@pre-apply: OK
    precedent-regression@change-series-roadmap: no-modified
    loop-detection@debug.md: PASS
    problem-solution-trace@proposal-specs-tasks: PASS
    slice-coherence@S1-S2: quality-control-2026-12-23
    task-readiness@S1.23-S1.24: PASS
    premise-reconciliation@current-run: no-refutation
    design-challenge@axis: design-challenge-2026-12-23-2
  invalidation_map:
    design-challenge@axis: "ось Decisions/Behavior Contract изменилась после дописки места постановки"
    task-readiness@S1.23-S1.24: "изменился текст задач про место живой постановки"
    scenario-coverage@explore-brief: "THEN сценария исследования уточнён; названия сценариев те же"
---

## Резюме для разработчика

series-roadmap-status — можно запускать apply.

Открытые задачи среза просмотра дописывают навык разбора: при записи серии в уже настроенном проекте в паспорте появляется только ссылка, у запланированного узла этап не пустой, в брифах и решениях стоит имя заявки. После исследования сохранённый бриф остаётся прежним, постановка сначала видна в чате, папка заявки появляется после команды создания.

Подправил в постановке: после исследования бриф не переписывается, разбор каталог заявки не создаёт, живая постановка сначала в чате.

**Следующий шаг:** `/opsx:apply series-roadmap-status`

Пока в проекте нет ни одной папки серии, просмотр без имени спрашивает открытую заявку. Реализация одной заявки карту не открывает.

Полный отчёт: openspec/changes/series-roadmap-status/reports/verification-2026-12-23.md

План меняет навыки и протокол кита, не код конфигурации 1С. Открытые шаги среза просмотра правят `.cursor/skills/openspec-explore/SKILL.md`. Уже записанные шаги среза создания и закрытия карту молча не пишут.

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются навыки и протокол кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — ссылка в паспорте при записи серии, непустой этап, имя заявки в брифах и решениях, запрет переписывать бриф, место живой постановки.
- Уже записаны: протокол первичной настройки, просмотр состояния, создание, закрытие и граница реализации одной заявки.

**Что НЕ меняется:** проект без каталога серий живёт как сейчас; просмотр с именем заявки остаётся снимком одной заявки; реализация одной заявки карту не читает.

### Подправил в постановке

- После исследования узла сохранённый бриф остаётся прежним.
- Разбор каталог заявки не создаёт.
- Живая постановка сначала видна в чате; папка заявки появляется после команды создания.

### К сведению

Фраза «шаг в Конфигураторе» в задаче просмотра — вид ручного исключения статуса узла, не поручение создать реквизиты.

В отчёте разбора петли приёмки блок «почему не проще» не ссылается на пункт постановки или путь в навыке. На запуск apply это не влияет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы есть, slice-gate у обоих срезов, fences в design/tasks нет.
- **Layer 2 (Internal Coherence):** PASS. QC: опора на `reports/quality-control-2026-12-23.md`, 43/43. Упорядоченные названия сценариев и Primary срезов после дописки места постановки не менялись; правка формулировки опционального буллета контроль не сбрасывает. External Contract Ledger отсутствует. Precedent: дельта только ADDED.
- **Layer 2.5 (Loop Detection):** PASS. Петля закрыта `reports/architecture-loop-redesign-2026-12-23.md` позже awaiting-acceptance. Новая запись Extend несёт тему G22; TopicReopen по ней 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт 10 требованиями. 43 сценария названы в срезах. Implementation-leak нет.
- **Layer 4 (Independent Challenge):** APPROVE. Отчёт: `reports/design-challenge-2026-12-23-2.md`. Trigger: axis-hash-changed после дописки места постановки. Первый проход этого дня: CHALLENGE, открыт только G22, classifier implementation_invariant, Repair Loop attempt 1.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-23-2.md`. Trigger: изменился текст S1.23, S1.24 и опционального буллета приёмки. Критерий 7 OK.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** hygiene, external-validity, scenario-coverage, code-truth, precedent-regression, loop-detection, problem-solution-trace, premise-reconciliation, design-challenge, task-readiness — полный повтор после internal repair; ось и текст задач изменились.
- **reused:** slice-coherence@S1-S2 — опора на прошлый контроль среза: взят прошлый результат `reports/quality-control-2026-12-23.md`, новый полный контроль с нуля не создавался. Условие: прошлый контроль OK, упорядоченные названия сценариев те же, Primary тот же.
- **escalated:** design-challenge (axis-hash-changed), task-readiness (текст задач). QC не запускался повторно.

### Авто-исправлено (Layer 1)

не применялось

### Internal repair

- attempt 1: G22 закрыт уточнением текста без смены Option A и закрытых решений. Запись: `debug.md` § Extend — 2026-12-23 место постановки.
- Повторный Layer 4: G22 закрыт текстом, открытых разрывов нет.

### Premise reconciliation

Отчёты текущего повторного прогона: `design-challenge-2026-12-23-2.md` и `architecture-task-readiness-2026-12-23-2.md` пишут, что Premise conflicts нет. `refuted_premises` не дописывался. Журнал закрытых решений не менялся.

### Simplicity check

`reports/architecture-loop-redesign-2026-12-23.md` mode deep-analysis: секция Simplicity Check есть. Why not simpler не ссылается на EC-*, ADR, путь:строка, требование spec, пункт proposal или отчёт с проверенным поведением — строка к сведению, не блокер.

### Развёрнутые карточки развилок

нет.

## Источники

- `reports/quality-control-2026-12-23.md`
- `reports/design-challenge-2026-12-23.md`
- `reports/design-challenge-2026-12-23-2.md`
- `reports/architecture-task-readiness-2026-12-23.md`
- `reports/architecture-task-readiness-2026-12-23-2.md`
- `reports/architecture-extend-coherence-2026-12-23.md`
- `reports/architecture-loop-redesign-2026-12-23.md`
- `reports/verification-2026-12-22-5.md`
