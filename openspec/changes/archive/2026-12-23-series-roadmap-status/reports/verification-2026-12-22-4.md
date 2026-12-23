---
verify_mode: pre-apply
change: series-roadmap-status
date: 2026-12-22
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: map_membership_explicit
      summary: "В карту заявка попадает только после явного согласия. Пометка «вне серии» не требуется. Заявка вне карты узлом не становится и отдельной группой на просмотре серии не показывается."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: status_map_or_open
      summary: "Если карта есть, просмотр без имени показывает серию и не спрашивает, какую заявку открыть. Если карты нет, остаётся прежний вопрос по открытым заявкам. С именем показывается снимок одной заявки."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_asks_stage
      summary: "Если карта есть, создание новой заявки спрашивает, относится ли доработка к карте, и предлагает этап. Узел записывается только после явного согласия."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: no_map_stays_old
      summary: "Проект без карты живёт как сейчас: пустой каталог не создаётся сам и не предлагается при просмотре состояния. Пустой каталог появляется при первой настройке нового проекта. Серия появляется по явной просьбе после подтверждения."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: archive_shows_ready_nodes
      summary: "После закрытия заявки показывают узлы, которые стали доступны. Хвост, который человек не называл, записывать не предлагают. Статус в карте руками не ставят."
      closed_at: "2026-12-22T17:44:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: roadmaps_catalog
      summary: "Серии живут в каталоге openspec/roadmaps/, не в папке заявки и не в openspec/docs/. У серии своя папка с общими решениями, очередью и брифами. Отдельный файл-реестр не нужен."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: node_keeps_explore_brief
      summary: "У узла хранится бриф для следующего исследования. Планирование серии записывает узлы и брифы без создания каталога заявки. Исследование по ссылке на серию и номер узла читает этот бриф."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: several_series_ask_which
      summary: "Если в каталоге одна серия, просмотр без имени показывает её. Если серий несколько, сначала уточняют, какую карту открыть."
      closed_at: "2026-12-22T18:29:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: empty_catalog_not_a_map
      summary: "Пустой каталог после первой настройки ещё не карта. Пока нет ни одной папки серии, просмотр без имени спрашивает, какую открытую заявку показать. Показ серии начинается, когда есть хотя бы одна папка серии. Пустая выбранная серия не обещает, что шаг можно начинать."
      closed_at: "2026-12-22T21:34:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_search_name_across_series
      summary: "При нескольких сериях создание сначала ищет имя папки во всех сериях. Ровно одно совпадение вопрос о привязке и вопрос карты не задаёт. Имени нет — спрашивают членство, серию выбирают только после согласия войти, затем этап выбранной серии. Несколько совпадений называют серии и пару не угадывают."
      closed_at: "2026-12-22T22:06:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: create_stage_writes_new_node
      summary: "Если имени новой папки нет на карте и человек выбрал этап, у узла которого уже записано другое будущее имя, создание пишет новый узел под новым именем. Старый узел этапа имя меняет только если человек отдельно указал этот узел. Выбор этапа сам по себе согласием на этот узел не является."
      closed_at: "2026-12-22T22:45:00+09:00"
      source: verify-user-answer
      confirmed_by: user
    - id: archive_same_name_ask_which_series
      summary: "Если при закрытии то же имя папки записано у узлов нескольких серий, сначала называют эти серии и показывают узлы, которые стали доступны, только после выбора одной. Карту закрытие не пишет."
      closed_at: "2026-12-22T22:45:00+09:00"
      source: verify-user-answer
      confirmed_by: user
  refuted_premises: []
  open_decision_id: null
  decision_round: 5
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - id: new-node-payload
      summary: "Новый узел, который пишут из-за этапа с другим именем, получает пустые цель, бриф и зависимости или копию этих полей со старого узла этапа."
    - id: same-series-duplicate-name
      summary: "После записи нового узла отдельное указание старого узла на то же имя либо не проходит, либо записывает это имя и второму узлу той же серии."
  artifacts_mtime:
    proposal.md: "2026-12-22T22:49:14+09:00"
    design.md: "2026-12-22T22:49:58+09:00"
    tasks.md: "2026-12-22T22:50:23+09:00"
    specs/change-series-roadmap/spec.md: "2026-12-22T22:49:25+09:00"
    debug.md: "2026-12-22T22:50:47+09:00"
  last_challenge_at: "2026-12-22T22:58:48+09:00"
  artifact_hashes:
    proposal.md: "5110b03fb9be72e0d6e7415450dbee07ed6afbfee0ad67420cc0b51602f2926b"
    design.md: "cd1361ebe772733256551fa0df663165dc3c4526aa11f79b029b21f2580e8271"
    tasks.md: "c5388f12226a5534d6912ee41b27e193ae44f364bf1cc31931e84d3fe3dc9d5e"
    tasks.md#normalized: "c5388f12226a5534d6912ee41b27e193ae44f364bf1cc31931e84d3fe3dc9d5e"
    specs/change-series-roadmap/spec.md: "4fa17ff9c864a46d891e1b650af5f461883d7dad4e19fd35705486014399e170"
    debug.md: "f772def92a3de936e9cce9c874240940bbd98c16cc13fb9d73505a62bf3e2fe9"
    debug.md#without-slice-gate: "f772def92a3de936e9cce9c874240940bbd98c16cc13fb9d73505a62bf3e2fe9"
    design.md#axis: "17cc70d07d2ad47a0e1151370e034b6a40c404f9be607d224de8309bec9edb9c"
    design.md#chosen-variant: "a23601d7b18df35b2114970b3a3dccdba5f821c288886fc090437461a3d074cc"
    design.md#chosen-level: "5ac44b582e284c7b2bca0896b5f1ad39d8f4ef423d3f008cd378b14333bdbc6f"
    design.md#verify-decisions: "63c5b27388890581aaeadaf0a5659302f6dee545ab58c7942e8c0e6bf13f1293"
    proposal.md#why: "5b8726d39f944ae71882cb9da829bfcd0ff5416e2c80e420d446e6a285e28195"
    tasks.md#slice:S1: "b63acb52533d55bea3d5b5afa41c6b95776f00ea522047d494df4c6fd746dcc0"
    tasks.md#slice:S2: "7b70673b5296ac19b1a8514a285b55d560df3c26748615e8081965e9bfbe4fd7"
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: "17b7a4d0ba6f32c75b9375916ea77207bf877f6307a5322d42b46f7bcfe13e01"
    specs/change-series-roadmap/spec.md#requirement:Карту можно завести без молчаливой записи: "96ac595b52301051b5cc8a713f265e1ba90a87be868e4f704078a8898bb74d8f"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "ed1c7d1c147412e5f37b24e657c2d12e5eafb8b3ff6ed70ce3db4ec26d9fdcaf"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: "85249dd9ef94847f76e08a0aee82779be45f9b1276615479110ffafc0288b474"
    specs/change-series-roadmap/spec.md#requirement:Несколько серий и заявки вне карты на просмотре разделены: "9c46f7a4c2c8f95ec97e6198e543b58057fcfe67d53243f2e33eeab102aa0309"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: "c2ecd737ddaf2435f5ce713cfeac6141223b10dc6045bb239274e3b304516864"
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: "a8199432eeb79aef644c0c0e2a08f6db255bca4e11a74bb0d164dfe9bd3b68e2"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "dc029e286a41171b88af2d0049d2e0096fc7e428c3271d0a3d5eb6d4ef6b4793"
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: "62ea8740dbcd4b3e97692efb7c9e87d57a69537a72a4023ac61a83c86ce374db"
    specs/change-series-roadmap/spec.md#requirement:Реализация одной заявки карту не открывает: "c364de2fe3e3cbce8e779a467fa7f1831e5292d5a8e31a82572bcf98c667208e"
  extend_fingerprints:
    "Extend — 2026-12-22": "89da7e5be2f22ec29d08b995b92c3485be93c508f93fb593b8e207ae20f8ec14"
    "Extend — 2026-12-22 создание": "447ac58a8b10491e3a25551924af376ebdca18d78a761b341974d3bd183bda3e"
    "Extend — 2026-12-22 этап и закрытие": "2fe52d1b0592be2088612ec8ed9713862dde0742ef862af385bdaa2aab5c156c"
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
    scenario-coverage@change-series-roadmap: 32/32
    code-truth@pre-apply: OK
    precedent-regression@change-series-roadmap: no-modified
    loop-detection@debug.md: PASS
    problem-solution-trace@proposal-specs-tasks: PASS
    slice-coherence@S1-S2: quality-control-2026-12-22-5
    task-readiness@S2: PASS
    premise-reconciliation@current-run: no-refutation
  invalidation_map:
    hygiene-checkboxes: axis-and-answer
    slice-gate-markers: axis-and-answer
    user-task-contract: axis-and-answer
    external-validity: axis-and-answer
    scenario-coverage: new-scenario-titles
    code-truth: axis-and-answer
    precedent-regression: axis-and-answer
    loop-detection: axis-and-answer
    problem-solution-trace: axis-and-answer
    design-challenge: axis-hash-changed
    task-readiness: tasks-hash-changed
    premise-reconciliation: new-closed-decision
    slice-coherence: new-scenario-titles
---

## Резюме для разработчика

series-roadmap-status — до старта нужен ваш выбор по составу нового узла и по повторному имени в одной серии.

Уже зафиксировано: в карту заявка входит только после явного согласия; если серия одна, просмотр без имени показывает её; если серий несколько, просмотр сначала спрашивает карту; пустой каталог после первой настройки ещё не карта; при нескольких сериях создание сначала ищет имя папки во всех сериях; выбор этапа с другим будущим именем пишет новый узел, а старый узел этапа имя меняет только если человек отдельно указал этот узел; при закрытии, если то же имя стоит в нескольких сериях, сначала называют эти серии.
Новый вопрос: какие поля получает этот новый узел и можно ли после этого записать то же имя ещё и старому узлу той же серии. Прежние решения не пересматриваются.

**Что решить: ответы на пакет вопросов**

Создание уже пишет новый узел, когда выбранный этап хранит другое будущее имя. Не сказано, какие поля получает этот узел, и что делать, если человек ещё указывает старый узел, чтобы записать ему то же имя. Каталога серий в поставке ещё нет — это вопросы о тексте плана. Сейчас создание карту не спрашивает и в конце ведёт на проверку постановки (`.cursor/skills/openspec-new-change/SKILL.md:439`).

1. **Новый узел пишут, потому что выбранный этап уже хранит другое имя. Что в нём лежит?**
   - **A.** Следующий свободный номер, выбранный этап и новое имя папки. Цель, бриф и зависимости пустые. Зато следующий разбор этого узла не находит замысла, пока бриф не допишут отдельно.
   - **B.** Следующий свободный номер, выбранный этап и новое имя папки, а цель, бриф и зависимости копируются со старого узла этапа. Зато новый узел повторяет замысел и ожидания старого шага, хотя это другой узел.
2. **Новый узел уже записан под новым именем, и человек отдельно указывает старый узел, чтобы записать ему то же имя. Что происходит?**
   - **A.** В одной серии это имя остаётся только у нового узла. Старому узлу то же имя не записывают. Зато просьба обновить имя старого узла на уже занятое имя в этой серии не проходит.
   - **B.** Старому узлу записывают это имя. В серии два узла с одним именем. Зато просмотр и закрытие дальше спрашивают номер и сами его не выбирают.

**Следующий шаг:** ответьте на весь пакет в одном сообщении (номера и буквы). После записи ответов нужна полная проверка.

Полный отчёт: openspec/changes/series-roadmap-status/reports/verification-2026-12-22-4.md

План дописывает в целевом проекте каталог `openspec/roadmaps/` и ссылку на него в паспорте. Просмотр состояния, разбор, создание и закрытие заявки начинают читать эту карту. Код конфигурации, формы и макеты не меняются. В репозитории поставки кита каталог и паспорт не создаются.

## Решения до apply

### 1. Состав нового узла после выбора этапа с другим именем

**В чём проблема.** План велит писать новый узел под новым именем, но не говорит, какой номер, цель, бриф и зависимости получает этот узел.

**На что влияет.** Человек создаёт заявку под именем, которого на карте нет, и выбирает этап, где уже лежит другой замысел. Новый узел либо начинается пустым, либо повторяет замысел старого шага.

**Если выбрать A / B.** A — пустые цель, бриф и зависимости. B — копия этих полей со старого узла этапа. Номер в обоих случаях следующий свободный, этап — выбранный, имя папки — новое. Поля старого узла остаются.

**Что в коде сейчас.** `.cursor/skills/openspec-new-change/SKILL.md` создаёт каталог заявки и в финале ведёт только на проверку постановки (строка 439). Узлов серии создание сейчас не пишет.

**Что предлагает план.** Узел хранит постоянный номер, этап, цель, имя папки, зависимости по номерам и бриф. Номер не переиспользуется. Выбор этапа с другим будущим именем пишет новый узел и сам старый узел не привязывает. Как заполняются цель, бриф и зависимости нового узла, текст не говорит.

**Почему это развилка.** Закрытое правило уже выбрало «писать новый узел», а не привязывать старый. И пустой узел, и копия полей старого узла это правило выполняют, но следующее исследование и расчёт «можно начинать» видят разную очередь.

**Варианты решения.**

- **A. Пустые цель, бриф и зависимости** — новый узел получает следующий свободный номер, выбранный этап и новое имя папки. Для разработчика: старый узел этапа не копируется. Для человека: замысел нового шага дописывают отдельно.
- **B. Копия полей старого узла этапа** — номер, этап и новое имя те же, а цель, бриф и зависимости берутся у старого узла. Для разработчика: зависимости старого узла сами не переписываются. Для человека: новый узел сразу ждёт тех же предшественников и хранит тот же замысел.

**Что изменится после выбора.** В постановке появится одно правило состава нового узла. Правило про повторное имя в одной серии запишется ответом на пункт 2.

**Источники** *(техническое):* `reports/design-challenge-2026-12-22-4.md` G17; `.cursor/skills/openspec-new-change/SKILL.md:439`.

### 2. Одно имя у двух узлов одной серии

**В чём проблема.** План разрешает отдельно указать старый узел и обновить его имя. Если новый узел уже записан под этим именем, обновление даёт в одной серии два узла с одним текущим именем.

**На что влияет.** Одна папка заявки оказывается у двух номеров. Просмотр и закрытие тогда либо видят один узел, либо должны спрашивать номер.

**Если выбрать A / B.** A — то же имя в одной серии остаётся только у нового узла, старому его не записывают. B — старый узел тоже получает это имя, и дальше номер спрашивают.

**Что в коде сейчас.** Создание карту серии не спрашивает (`.cursor/skills/openspec-new-change/SKILL.md:439`). Закрытие переносит папку в архив и узлы серии не показывает (`.cursor/skills/openspec-archive-change/SKILL.md:310`).

**Что предлагает план.** Новый узел пишется при выборе этапа. Старый узел этапа меняет имя только если человек отдельно указал этот узел. Совпадение одного имени в нескольких сериях уже разобрано. Совпадение двух узлов внутри одной серии текст не разбирает.

**Почему это развилка.** Оба исхода оставляют запись нового узла и отдельное указание старого узла. Они расходятся в том, может ли одна серия держать одно текущее имя у двух номеров.

**Варианты решения.**

- **A. Имя в серии остаётся одно** — после записи нового узла старому узлу это же текущее имя не записывают. Для разработчика: поиск по имени внутри серии по-прежнему находит один узел. Для человека: просьба переименовать старый узел в уже занятое имя этой серии не проходит.
- **B. Два узла с одним именем** — старый узел получает то же имя. Для разработчика: просмотр и закрытие называют номера и сами не выбирают. Для человека: одна папка видна у двух шагов серии.

**Что изменится после выбора.** В постановке появится одно правило для двух узлов одной серии с одним текущим именем.

**Источники** *(техническое):* `reports/design-challenge-2026-12-22-4.md` G18; `.cursor/skills/openspec-new-change/SKILL.md:439`.

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются навыки и протокол кита.

**Точки изменения:**

- `.cursor/docs/init-project-protocol.md` — пустой каталог серий при первой настройке и ссылка в паспорте.
- `.cursor/skills/openspec-explore/SKILL.md` — серия, узлы и брифы только после подтверждения; чтение брифа по серии и номеру.
- `.cursor/skills/openspec-status/SKILL.md` — просмотр серии и статусы по папкам; пустой каталог без папок серий оставляет вопрос о заявке.
- `.cursor/skills/openspec-new-change/SKILL.md` и `.cursor/skills/openspec-archive-change/SKILL.md` — карта не пишется молча; выбор этапа с другим именем пишет новый узел; при закрытии одно имя в нескольких сериях сначала называют эти серии.
- `.cursor/skills/openspec-apply-change/SKILL.md` — реализация одной заявки каталог серий не открывает.

**Что НЕ меняется:** проект без каталога серий живёт как сейчас; просмотр с именем заявки остаётся снимком одной заявки; реализация одной заявки карту не читает; версия OpenSpec не поднимается.

**Связанные ADR / KB / архив:** отдельного архивного контракта карты серии нет. ADR-0001 отделяет текст для человека от полного текста для агента и эту карту не задаёт.

### К сведению

- Фраза «шаг в Конфигураторе» в задаче просмотра — вид ручного исключения статуса узла, не поручение создать реквизиты.
- Команда первичной настройки читает протокол и фазы сама не дублирует.
- В отчётах разбора решения, нарезки и задач раздел простоты есть; обоснование «почему не проще» не ссылается на договор, требование или строку кода. На запуск это не влияет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы, маркеры срезов и ограждения на месте. Автоправок нет.
- **Layer 2 (Internal Coherence):** PASS. Полный контроль срезов: `reports/quality-control-2026-12-22-5.md` (вердикт OK, 32/32). External Contract Ledger отсутствует. User Task Contract pre-check: none. Code-truth pre-apply: имён процедур 1С нет. Precedent: дельта только ADDED, архивной capability `change-series-roadmap` нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions нет. Три секции `## Extend`: G1–G10, G11–G13, G14–G16, каждое первое упоминание. AcceptLoop 0, PatchRounds S2 3 по темам с идентичностью, TopicReopen 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 32 сценария названы в `## Slices`. Маркеров implementation-leak в THEN нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-22-4.md`. Триггер: хэш оси изменился после ответов 1A и 2B. Classifier: G1–G16 закрыты текстом. G17 и G18 — продуктовые развилки состава нового узла и повторного имени внутри одной серии. Альтернативы, отменяющие закрытые решения без нового факта, отброшены. Варианты «этап привязывает старый узел» и «сразу показать все совпавшие серии при закрытии» не выносились.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-22-4.md`. Вердикт ГОТОВО. Нереализуемой as-is задачи нет. Предпосылки закрытых решений не опровергнуты.

### Каскад дельты

- **verify_depth:** full (ответы заказчика меняют наблюдаемый результат создания и закрытия; хэш оси изменился; новые заголовки сценариев).
- **recomputed:** hygiene, external-validity, scenario-coverage, code-truth, precedent-regression, loop-detection, problem-solution-trace, slice-coherence, design-challenge, task-readiness, premise-reconciliation.
- **reused:** нет. Прошлый контроль `quality-control-2026-12-22-4.md` не взят: заголовки сценариев изменились.
- **escalated:** design-challenge (axis-hash-changed), task-readiness (new-cross-module), QC полный на S1 и S2.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Две развилки прогона — § «Решения до apply», пункты 1 и 2. Класс decision. Repair Loop не запускался.

### Контроль простоты

`architecture-new-2026-12-22.md` (`plan-review`), `architecture-2026-12-22-slice-decomposition.md`, `architecture-2026-12-22-task-decomposition.md`: секция Simplicity Check есть. «Why not simpler» не ссылается на договор, требование или строку кода. Строка к сведению, в постановку не пишется.

`architecture-extend-coherence-2026-12-22-3.md`: drift-warning, рекомендации приняты записью ответов 1A и 2B.

## Источники

- `openspec/changes/series-roadmap-status/reports/quality-control-2026-12-22-5.md`
- `openspec/changes/series-roadmap-status/reports/design-challenge-2026-12-22-4.md`
- `openspec/changes/series-roadmap-status/reports/architecture-task-readiness-2026-12-22-4.md`
- `openspec/changes/series-roadmap-status/reports/architecture-extend-coherence-2026-12-22-3.md`
- `openspec/changes/series-roadmap-status/reports/verification-2026-12-22-3.md`
- Алерты: `external-contract` не поднимался; `manual-config-incomplete` не поднимался; decision — состав нового узла и повторное имя в одной серии.
