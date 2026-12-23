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
  layer_5_implementation_readiness: WARNING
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
  refuted_premises: []
  open_decision_id: null
  decision_round: 3
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - id: create-several-series
      summary: "Когда папок серий несколько, создание новой заявки: сначала спросить карту или сначала искать имя во всех сериях."
  artifacts_mtime:
    proposal.md: "2026-12-22T21:40:52+09:00"
    design.md: "2026-12-22T21:41:21+09:00"
    tasks.md: "2026-12-22T21:41:39+09:00"
    specs/change-series-roadmap/spec.md: "2026-12-22T21:41:01+09:00"
    debug.md: "2026-12-22T21:41:46+09:00"
  last_challenge_at: "2026-12-22T21:55:31+09:00"
  artifact_hashes:
    proposal.md: "ec05ea52cf171fb4ef4ec98d5eb3977aab0124cbe31928511fc24a4566cf5bbf"
    design.md: "c20bd5c83fdd677119d5b76f248e9aef941f2cd4b9188051458c6077eb62aae6"
    tasks.md: "3ac5bf5be7f74788d0602476aec908f274ebadbf26b0cd7e896920c235fed4f6"
    tasks.md#normalized: "3ac5bf5be7f74788d0602476aec908f274ebadbf26b0cd7e896920c235fed4f6"
    specs/change-series-roadmap/spec.md: "4e98d464cceedf77406ea91ca0d9193a0a939990368a2b2bddd7730b8cfb70ab"
    debug.md: "6056ccbd615c817b82a0a44bc2d557e139ce7699913aad7ea6c73b4540beb097"
    debug.md#without-slice-gate: "6056ccbd615c817b82a0a44bc2d557e139ce7699913aad7ea6c73b4540beb097"
    design.md#axis: "fc962c3efda8331dadfdc5e94b5d51eef089b0b0702aafc136dc134d496702c1"
    design.md#chosen-variant: "a23601d7b18df35b2114970b3a3dccdba5f821c288886fc090437461a3d074cc"
    design.md#chosen-level: "5ac44b582e284c7b2bca0896b5f1ad39d8f4ef423d3f008cd378b14333bdbc6f"
    design.md#verify-decisions: "859ee158956822aeb1410b8c29d4a882f005d5f634ff8b306491170b7fba0c47"
    proposal.md#why: "a5b69e171f55e26517b9c3e67d5fe3e5bdd5315aafc96bdd91cc9f9c30018424"
    tasks.md#slice:S1: "58ddee86dcec9903c8ac6474fcb623ea48d518af8a24cf5d5b7be8a1ce66336e"
    tasks.md#slice:S2: "9edfa1bbac144a6e0e9fb7d3ca125aaea24a13126ffcebb58e7051d99d9b959c"
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: "df7085d4a1c2964b8241c7753bed29dcec4c264f270e0bd90e0a3bc0ba698ff0"
    specs/change-series-roadmap/spec.md#requirement:Карту можно завести без молчаливой записи: "3b31a49e305f3ad2608312965de243f4f1c3d4a665b55123d986fad3d6aa1a6a"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "7bfa3614f2500536c7eda120bb2503c1bc2c0686bc731cb7480bf5fb64c0f9c2"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: "b6de22e285d1b457eba9f58102f8430433c8c29023bf96472166689e71ed1fc1"
    specs/change-series-roadmap/spec.md#requirement:Несколько серий и заявки вне карты на просмотре разделены: "7c63f6486a1366e9253808bf558812fe5f22037cd8040952fe2879d6ba19b011"
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: "2bf303a234be342c1fedfcc4dd77ad3db434231b222fee460abb27890073efab"
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: "3744eff2875c7038d8df128e752229f5421fe70ad9d942fb595a06847370a168"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "831a5a92e1427fc7ab5d40be3a362ccf284cef1ea6096124967f08172bec9353"
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: "9bb93cd42e604cc6dd6e469f0aaa918d5f7bdbc2e51ba296a5db9b4d97e464ba"
    specs/change-series-roadmap/spec.md#requirement:Реализация одной заявки карту не открывает: "c364de2fe3e3cbce8e779a467fa7f1831e5292d5a8e31a82572bcf98c667208e"
  extend_fingerprints:
    "Extend — 2026-12-22": "0337b6eac812d24eb9ffeec0adf86cbe9ab068902457d531b01cdd00f83a5c34"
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
    scenario-coverage@change-series-roadmap: 25/25
    code-truth@pre-apply: OK
    precedent-regression@change-series-roadmap: no-modified
    loop-detection@debug.md: PASS
    problem-solution-trace@proposal-specs-tasks: PASS
    slice-coherence@S1-S2: quality-control-2026-12-22-3
    task-readiness@all: WARNING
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

series-roadmap-status — до старта нужен ваш выбор по логике создания заявки при нескольких сериях.

Уже зафиксировано: в карту заявка входит только после явного согласия; если серия одна, просмотр без имени показывает её; если серий несколько, просмотр сначала спрашивает карту; пустой каталог после первой настройки ещё не карта, и просмотр спрашивает, какую заявку открыть; создание спрашивает этап, когда карта уже есть.
Новый вопрос: какие вопросы задаёт создание новой заявки, когда в каталоге уже несколько серий. Прежние решения не пересматриваются.

**Что решить: создание заявки при нескольких сериях**

Сейчас создание карту серии не спрашивает и в конце ведёт на проверку постановки (`.cursor/skills/openspec-new-change/SKILL.md:439`). План уже велит при наличии карты спросить, относится ли доработка к карте, и предложить этап. Когда серий несколько, не сказано, спрашивать ли карту сразу или сначала искать имя папки во всех сериях. От ответа зависит, какие вопросы увидит человек и в какую очередь попадёт узел. Каталога серий в поставке ещё нет — это вопрос о тексте плана.

- **A. Сначала выбрать карту** — при нескольких сериях создание сначала спрашивает карту, затем членство и этап выбранной серии; зато имя, уже записанное в другой серии, может снова вызвать вопрос привязки.
- **B. Сначала найти имя во всех сериях** — если имя уже стоит у узла любой серии, создание карту не спрашивает; если имени нет, спрашивает членство и выбирает серию только после согласия войти; зато порядок вопросов расходится с просмотром.

**Следующий шаг:** ответьте в чате (A или B). После ответа нужна полная проверка.

Полный отчёт: openspec/changes/series-roadmap-status/reports/verification-2026-12-22-2.md

План дописывает в целевом проекте каталог `openspec/roadmaps/` и ссылку на него в паспорте. Просмотр состояния, разбор, создание и закрытие заявки начинают читать эту карту. Код конфигурации, формы и макеты не меняются. В репозитории поставки кита каталог и паспорт не создаются. После первой настройки пустой каталог ещё не карта: пока нет папки серии, просмотр без имени спрашивает открытую заявку.

## Решения до apply

### 1. Создание заявки при нескольких сериях

**В чём проблема.** План говорит «если карта есть, создание спрашивает этап», но не говорит, что делает создание, когда папок серий несколько.

**На что влияет.** Человек при создании новой заявки либо сначала выбирает карту, либо сначала проходит проверку имени по всем сериям. От этого зависят вопросы на экране и очередь, в которую попадёт узел.

**Если выбрать A / B.** A — сначала выбор карты, затем членство и этап этой серии. B — если имя уже есть в любой серии, вопросов про карту нет; иначе членство, и серию выбирают только после согласия войти.

**Что в коде сейчас.** `.cursor/skills/openspec-new-change/SKILL.md` создаёт каталог заявки и в финале ведёт только на проверку постановки (строка 439). Продолжение уже существующего каталога описано на строках 70 и 160–168, без вопроса про карту серии. Без имени просмотр сейчас спрашивает открытую заявку (`.cursor/skills/openspec-status/SKILL.md:16`).

**Что предлагает план.** Создание при наличии карты спрашивает членство и этап и пишет узел только после согласия. Если имя папки уже есть у узла, вопрос о привязке не задают. Для нескольких папок серий отдельного правила создания нет. Ссылка в паспорте серию не выбирает.

**Почему это развилка.** Закрытое правило «несколько серий — сначала уточнить карту» сказано для просмотра. Создание — другая команда: закрытые решения не выбирают порядок «карта / членство» и не выбирают, в какой серии искать имя.

**Варианты решения.**

- **A. Сначала выбрать карту** — создание при двух и более сериях сначала спрашивает карту, затем членство и этап выбранной серии; имя ищет только в ней. Для разработчика: тот же первый вопрос, что у просмотра. Для человека: отказ от серии всё равно проходит через выбор карты, а имя из другой серии может снова вызвать вопрос привязки.
- **B. Сначала найти имя во всех сериях** — если имя уже записано у узла любой серии, создание карту не спрашивает. Если имени нет — спрашивает членство; серию выбирают только после согласия войти; затем этап этой серии. Для разработчика: меньше лишних вопросов, когда заявка уже стоит в одной из карт. Для человека: порядок вопросов не копирует просмотр.

**Что изменится после выбора.** В постановке появится одно правило создания при нескольких сериях. Уточнения той же оси для пустого каталога на создании и для предложения обновить имя узла допишутся вместе с этим правилом.

**Источники** *(техническое):* `reports/design-challenge-2026-12-22-2.md` G12; `reports/architecture-extend-2026-12-22.md` исход А / исход Б; `.cursor/skills/openspec-new-change/SKILL.md:439`.

## Что меняется в постановке

**Расширение / конфигурация:** код в `src/` не меняется. Меняются навыки и протокол кита.

**Точки изменения:**

- `.cursor/docs/init-project-protocol.md` — пустой каталог серий при первой настройке и ссылка в паспорте.
- `.cursor/skills/openspec-explore/SKILL.md` — серия, узлы и брифы только после подтверждения; чтение брифа по серии и номеру.
- `.cursor/skills/openspec-status/SKILL.md` — просмотр серии и статусы по папкам; пустой каталог без папок серий оставляет вопрос о заявке.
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
- **Layer 2 (Internal Coherence):** PASS. Полный контроль срезов: `reports/quality-control-2026-12-22-3.md` (вердикт OK, 25/25). Детерминированные сверки покрытия, графа, code-truth, precedent и внешнего контракта пересчитаны. External Contract Ledger отсутствует, события из закрытого перечня нет. User Task Contract pre-check: none. Code-truth pre-apply: имён процедур 1С нет. Precedent: дельта только ADDED, архивной capability `change-series-roadmap` нет, `_index.yaml` нет, Supersedes Load-Bearing нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions нет. Одна секция `## Extend — 2026-12-22` с темами G1–G10, первое упоминание. AcceptLoop 0, PatchRounds 1, TopicReopen 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. У каждого требования есть сценарий. Все 25 сценариев названы в `## Slices`. У S1 и S2 есть рабочие задачи и ровно одна приёмка. Маркеров implementation-leak в THEN нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-22-2.md`. Триггер: хэш оси изменился после ответа про пустой каталог. Classifier: G1–G10 закрыты текстом. G11 и G13 — `implementation_invariant` той же оси; в этот проход не чинились, потому что decision имеет приоритет. G12 — продуктовая развилка: два живых порядка вопросов создания при нескольких сериях. Сверка plan-review: `reports/architecture-extend-2026-12-22.md`. Альтернативы, отменяющие закрытые решения без нового факта, отброшены.
- **Layer 5 (Implementation Readiness):** WARNING. Отчёт: `reports/architecture-task-readiness-2026-12-22-2.md`. Триггер: новая связь навыков с каталогом серий и смена текста задач. Вердикт ГОТОВО С ЗАМЕЧАНИЯМИ: R1 совпадает с G11, R2 совпадает с G12. Нереализуемой as-is задачи нет. Маркер «в Конфигураторе» — тип исключения статуса узла, не ручная конфигурация. Предпосылки закрытых решений не опровергнуты.

### Каскад дельты

- **verify_depth:** full (ответ заказчика меняет правило просмотра; хэш оси изменился; новые заголовки сценариев).
- **recomputed:** hygiene, external-validity, scenario-coverage, code-truth, precedent-regression, loop-detection, problem-solution-trace, slice-coherence, design-challenge, task-readiness, premise-reconciliation.
- **reused:** нет. Прошлый контроль `quality-control-2026-12-22-2.md` не взят: заголовки сценариев изменились.
- **escalated:** design-challenge (axis-hash-changed), task-readiness (new-cross-module), QC полный на S1 и S2.

### Авто-исправлено (Layer 1)

не применялось

### Очередь уточнений той же оси (после ответа)

Не выносились в чат: ответы на них не меняют выбор порядка вопросов создания при нескольких сериях и не отменяют закрытую ось.

- G11 — создание при пустом каталоге без папок серий не спрашивает карту: единственное прочтение `empty_catalog_not_a_map` и `create_asks_stage`.
- G13 — предложение обновить имя узла только после согласия привязать заявку к конкретному узлу с другим именем; для одной известной карты прочтение единственное. Охват поиска имени при нескольких сериях ждёт ответа по пункту 1.

### Развёрнутые карточки развилок

Единственная развилка прогона — § «Решения до apply», пункт 1. Класс decision. Repair Loop не запускался.

### Контроль простоты

`architecture-new-2026-12-22.md` (`plan-review`), `architecture-2026-12-22-slice-decomposition.md`, `architecture-2026-12-22-task-decomposition.md`: секция Simplicity Check есть, два и более варианта есть. «Why not simpler» не ссылается на `EC-*`, `ADR-NNNN`, `путь:строка`, требование spec, пункт proposal или отчёт с проверенным поведением. Строка к сведению, в постановку не пишется.

`architecture-extend-2026-12-22.md` (`plan-review`): Simplicity Check есть; выбран вариант не записывать G12 как единственное прочтение.

## Источники

- `openspec/changes/series-roadmap-status/reports/quality-control-2026-12-22-3.md`
- `openspec/changes/series-roadmap-status/reports/design-challenge-2026-12-22-2.md`
- `openspec/changes/series-roadmap-status/reports/architecture-task-readiness-2026-12-22-2.md`
- `openspec/changes/series-roadmap-status/reports/architecture-extend-2026-12-22.md`
- `openspec/changes/series-roadmap-status/reports/verification-2026-12-22.md`
- Алерты: `external-contract` не поднимался; `manual-config-incomplete` не поднимался (фраза про Конфигуратор — тип узла); `implementation_invariant` G11 и G13 отложены; decision — создание при нескольких сериях.
