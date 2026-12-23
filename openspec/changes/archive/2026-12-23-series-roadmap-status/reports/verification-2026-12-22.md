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
  refuted_premises: []
  open_decision_id: null
  decision_round: 2
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - id: empty-catalog-status
      summary: "После первой настройки каталог серий пуст. Просмотр без имени: спросить заявку или показать пустую серию."
  artifacts_mtime:
    proposal.md: "2026-12-22T18:30:54+09:00"
    design.md: "2026-12-22T18:31:12+09:00"
    tasks.md: "2026-12-22T18:32:55+09:00"
    specs/change-series-roadmap/spec.md: "2026-12-22T18:32:56+09:00"
    debug.md: "2026-12-22T18:31:24+09:00"
  last_challenge_at: "2026-12-22T19:08:00+09:00"
  artifact_hashes:
    proposal.md: "7c6cac8f221ed25ece7dff66aac61b89c61ec6bb7a3c5472d76903001c503d78"
    design.md: "9b05ddec0aec0c4f15e4beb346fa24f5627c8de6419b5ed5179b90384d5b989b"
    tasks.md: "bd67e5eb3e3e9361a4323a929540d6d10de71a8bd874eb8deb5ea9ec7412f000"
    tasks.md#normalized: "bd67e5eb3e3e9361a4323a929540d6d10de71a8bd874eb8deb5ea9ec7412f000"
    specs/change-series-roadmap/spec.md: "82b402c5a32cfcae2c3bc0751358f94f7a0d622cbf2f60b2aa60367941ae6d27"
    debug.md: "8b872137fcb06159dfa7a389bcf8bdd6cbe8227745f543421aae29dced63875d"
    debug.md#without-slice-gate: "8b872137fcb06159dfa7a389bcf8bdd6cbe8227745f543421aae29dced63875d"
    design.md#axis: "339c9eb57d79eb95dcd33ee82b39928ee8c7bc70ec86cbe41a8c1f85c618eb9e"
    design.md#chosen-variant: "a23601d7b18df35b2114970b3a3dccdba5f821c288886fc090437461a3d074cc"
    design.md#chosen-level: "92818cbc8b68e7207525c799ec26e5dd68a84087bdbb0562edcf5b10736284ad"
    design.md#verify-decisions: "839c822e08a15b4e5faed0c2f431915beaea71e23468760924c3d60179910b19"
    proposal.md#why: "a5b69e171f55e26517b9c3e67d5fe3e5bdd5315aafc96bdd91cc9f9c30018424"
    tasks.md#slice:S1: "9457fc805faab1a3350b7aba2acf70eeed08059cfbbc8f74f003be0cf73e1041"
    tasks.md#slice:S2: "f9fb3686f063a141e239a336a996545cd4b365f0bceebf21f40e561d0089bdf0"
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: "df7085d4a1c2964b8241c7753bed29dcec4c264f270e0bd90e0a3bc0ba698ff0"
    specs/change-series-roadmap/spec.md#requirement:Карту можно завести без молчаливой записи: "83e6ca6490182420b5f2eacf61565a795d9d1dc7fc02d9490ad002c8ccf3e4f7"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "7bfa3614f2500536c7eda120bb2503c1bc2c0686bc731cb7480bf5fb64c0f9c2"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: "ec0f1c91a3594f9cf4b8179277c8a661315df167a335774e0eec0051ae762e14"
    specs/change-series-roadmap/spec.md#requirement:Несколько серий и заявки вне карты на просмотре разделены: "838ae78931ff3853e1211668156c2d711e98576383317ac3bc0c95f82fc72e09"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: "98703e60e24707641d59c4d32b45a34f9fbc31a4921968df0ada9743ae28ab3d"
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: "3744eff2875c7038d8df128e752229f5421fe70ad9d942fb595a06847370a168"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "912782384d853f80b15f84e95498c4d723c786c03e7751b6117c0c8f50782593"
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: "2359ded519b5ea404c2eed98e69167b461402fe716a55aeb628be4a970989c72"
    specs/change-series-roadmap/spec.md#requirement:Реализация одной заявки карту не открывает: "c364de2fe3e3cbce8e779a467fa7f1831e5292d5a8e31a82572bcf98c667208e"
  extend_fingerprints: {}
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
    scenario-coverage@change-series-roadmap: 20/20
    code-truth@pre-apply: OK
    precedent-regression@change-series-roadmap: no-modified
    loop-detection@debug.md: PASS
    problem-solution-trace@proposal-specs-tasks: PASS
    slice-coherence@S1-S2: reused-quality-control-2026-12-22-2
    task-readiness@all: PASS
    premise-reconciliation@current-run: no-refutation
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
    design-challenge: first-axis
    task-readiness: new-cross-module
    premise-reconciliation: first-full
---

## Резюме для разработчика

series-roadmap-status — до старта нужен ваш выбор по логике пустого каталога серий.

Уже зафиксировано: заявка попадает в карту только после явного согласия; если серия уже есть, просмотр без имени показывает её и не спрашивает, какую заявку открыть; если каталога нет, остаётся вопрос по открытым заявкам; серия появляется по явной просьбе после подтверждения.
Новый вопрос: что показывает просмотр без имени сразу после первой настройки, когда каталог серий уже создан, а ни одной серии ещё нет. Прежние решения не пересматриваются.

**Что решить: пустой каталог после первой настройки**

Первая настройка нового проекта создаёт пустой каталог серий. Сейчас просмотр без имени спрашивает, какую открытую заявку показать (`.cursor/commands/opsx-status.md:18`). От ответа зависит, останется ли этот вопрос сразу после настройки или вместо него появится пустая серия. Каталога серий в поставке ещё нет: вопрос про текст плана.

- **A. Пустой каталог — ещё не карта** — просмотр без имени по-прежнему спрашивает, какую заявку открыть, пока нет ни одной серии; зато после настройки человек не видит пустую серию.
- **B. Пустой каталог — уже карта** — просмотр без имени показывает пустую серию и не спрашивает заявку; зато шагов «можно начинать» нет, пока узлов нет.

**Следующий шаг:** ответьте в чате (A или B). После ответа нужна полная проверка.

Полный отчёт: openspec/changes/series-roadmap-status/reports/verification-2026-12-22.md

План дописывает в целевом проекте каталог `openspec/roadmaps/` и ссылку на него в паспорте. Просмотр состояния, разбор, создание и закрытие заявки начинают читать эту карту. Код конфигурации, формы и макеты не меняются. В репозитории поставки кита каталог и паспорт не создаются.

## Решения до apply

### 1. Пустой каталог после первой настройки

**В чём проблема.** После первой настройки каталог серий есть и пуст, а правило просмотра без имени сказано только для «карты нет» и для «одна серия».

**На что влияет.** Человек сразу после настройки либо по-прежнему выбирает заявку, либо видит пустую серию и вопрос о заявке не получает.

**Если выбрать A / B.** A — вопрос о заявке остаётся, пока серии нет. B — видна пустая серия, вопроса о заявке нет, «можно начинать» не обещается.

**Что в коде сейчас.** `.cursor/commands/opsx-status.md` без имени заявки спрашивает, какую активную заявку показать. `.cursor/skills/openspec-status/SKILL.md` то же делает вопросом по списку активных заявок. `.cursor/docs/init-project-protocol.md` при отсутствии `openspec/` создаёт каркас с `openspec/docs/`, без каталога серий.

**Что предлагает план.** Phase 0 протокола создаёт пустой `openspec/roadmaps/`. Если серия одна, просмотр без имени показывает её. Если каталога нет, остаётся вопрос по открытым заявкам. Для пустого каталога без единой папки серии отдельного правила нет.

**Почему это развилка.** Обе ветви укладываются в уже сказанное («каталога нет — спросить заявку», «пустая карта не обещает старт», «если карта есть — показать серию»), но дают разный экран сразу после настройки.

**Варианты решения.**

- **A. Пустой каталог — ещё не карта** — просмотр без имени спрашивает заявку, пока в каталоге нет папки серии; для разработчика: ветка «карты нет» действует и на пустой каталог; для человека: после настройки поведение просмотра как сейчас.
- **B. Пустой каталог — уже карта** — просмотр без имени показывает пустую серию и не спрашивает заявку; для разработчика: ветка «карта есть» срабатывает на сам каталог; для человека: пустой список серии, без обещания «можно начинать».

**Что изменится после выбора.** В постановке появится одно правило для пустого каталога. Остальные уточнения контракта той же оси допишутся вместе с этим правилом.

**Источники** *(техническое):* `reports/design-challenge-2026-12-22.md` G1; `.cursor/commands/opsx-status.md:18`; `.cursor/docs/init-project-protocol.md:65`.

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются навыки и протокол кита.

**Точки изменения:**

- `.cursor/docs/init-project-protocol.md` — пустой каталог серий при первой настройке и ссылка в паспорте.
- `.cursor/skills/openspec-explore/SKILL.md` — серия, узлы и брифы только после подтверждения; чтение брифа по серии и номеру.
- `.cursor/skills/openspec-status/SKILL.md` — просмотр серии и статусы по папкам.
- `.cursor/skills/openspec-new-change/SKILL.md` и `.cursor/skills/openspec-archive-change/SKILL.md` — карта не пишется молча; после закрытия видны ставшие доступными узлы.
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
- **Layer 2 (Internal Coherence):** PASS. Опора на прошлый контроль среза: `reports/quality-control-2026-12-22-2.md` (вердикт OK, 20/20, Primary не менялся, отчёт новее артефактов). Детерминированные сверки покрытия, графа, code-truth, precedent и внешнего контракта пересчитаны. External Contract Ledger отсутствует, события из закрытого перечня нет. User Task Contract pre-check: none. Code-truth pre-apply: имён процедур 1С нет. Precedent: дельта только ADDED, архивной capability `change-series-roadmap` нет, `_index.yaml` нет, Supersedes Load-Bearing нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions и секций Extend нет. AcceptLoop 0, PatchRounds 0, TopicReopen 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. У каждого требования есть сценарий. Все 20 сценариев названы в `## Slices`. У S1 и S2 есть рабочие задачи и ровно одна приёмка. Маркеров implementation-leak в THEN нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-22.md`. Триггер: первый проход, ось ранее не разбиралась. Classifier: одна продуктовая развилка (G1, пустой каталог). Альтернатива «одна серия без вопроса при нескольких папках» отброшена (`reopen-blocked: several_series_ask_which`, нового факта нет). G2–G10 — `implementation_invariant` той же оси; в этот проход не чинились, потому что decision имеет приоритет.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт: `reports/architecture-task-readiness-2026-12-22.md`. Триггер: новая связь навыков с каталогом серий. Вердикт ГОТОВО, пробелов нет, критерий 7 OK. Предпосылки закрытых решений не опровергнуты.

### Каскад дельты

- **verify_depth:** full (первый проход, снимка проверки не было).
- **recomputed:** hygiene, external-validity, scenario-coverage, code-truth, precedent-regression, loop-detection, problem-solution-trace, design-challenge, task-readiness, premise-reconciliation.
- **reused:** slice-coherence@S1-S2 — `reports/quality-control-2026-12-22-2.md`.
- **escalated:** design-challenge (first-axis), task-readiness (new-cross-module). QC новый вызов не запускался.

### Авто-исправлено (Layer 1)

не применялось

### Очередь уточнений той же оси (после ответа)

Не выносились в чат: ответы на них не меняют выбор пустого каталога и не отменяют закрытую ось.

- G2 — как просмотр узнаёт новое имя папки, не показывая заявку вне карты отдельной группой.
- G3 — какой узел «следующий», если доступных несколько.
- G4 — ручное исключение статуса в spec и правило перекрытия расчёта.
- G5 — имена файлов внутри папки серии.
- G6 — заменённый или отменённый номер зависимость сам не закрывает.
- G7 — ссылка в паспорте для человека; при нескольких сериях просмотр всё равно спрашивает карту.
- G8 — после закрытия пересчёт в той серии, где имя заявки совпало с узлом.
- G9 — одно место записи папки серии: разбор и, если останется, первичная настройка, только после подтверждения.
- G10 — совпадение имени с уже существующим узлом не отменяет вопрос о членстве для имени, которого в карте нет.

### Развёрнутые карточки развилок

Единственная развилка прогона — § «Решения до apply», пункт 1. Класс decision. Repair Loop не запускался.

### Контроль простоты

`architecture-new-2026-12-22.md` (`plan-review`), `architecture-2026-12-22-slice-decomposition.md`, `architecture-2026-12-22-task-decomposition.md`: секция Simplicity Check есть, два и более варианта есть. «Why not simpler» не ссылается на `EC-*`, `ADR-NNNN`, `путь:строка`, требование spec, пункт proposal или отчёт с проверенным поведением. Строка к сведению, в постановку не пишется.

## Источники

- `openspec/changes/series-roadmap-status/reports/quality-control-2026-12-22-2.md`
- `openspec/changes/series-roadmap-status/reports/design-challenge-2026-12-22.md`
- `openspec/changes/series-roadmap-status/reports/architecture-task-readiness-2026-12-22.md`
- Алерты: `external-contract` не поднимался; `manual-config-incomplete` не поднимался (фраза про Конфигуратор — тип узла); `implementation_invariant` G2–G10 отложены; decision — пустой каталог.
