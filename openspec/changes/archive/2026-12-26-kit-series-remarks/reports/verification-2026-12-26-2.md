---
verify_mode: pre-apply
change: kit-series-remarks
date: 2026-12-26
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
  closure_rounds:
    - round: 1
      items:
        - id: G1
          closed_at: "design.md Decision 3; tasks.md S1.2, S1.6"
          advanced: true
        - id: G2
          closed_at: "design.md Decision 2; tasks.md S1.4"
          advanced: true
        - id: G3
          closed_at: "design.md Slices independence; tasks.md S2.1"
          advanced: true
        - id: G4
          closed_at: "tasks.md S2.3 verification"
          advanced: true
        - id: G5
          closed_at: "design.md Decision 2; tasks.md S1.2, S1.4"
          advanced: true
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
    proposal.md: "2026-12-26T11:48:53"
    design.md: "2026-12-26T12:13:07"
    tasks.md: "2026-12-26T12:14:26"
    debug.md: "2026-12-26T12:14:20"
    specs/change-series-roadmap/spec.md: "2026-12-26T11:50:50"
  last_challenge_at: "2026-12-26T12:00:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 6128fa6af04e51ef61106e42f0ec60922dc341650edb51160aebe1a6f386656b
    design.md: 023dbda1689cecf0da3176d90e239fe94a679d2932495ee6fa6a600f2c1edce1
    tasks.md: f8b1bf11fb5558994eefeb5a3beff0f6b438e40de854c6da476e44d7beb41bfd
    debug.md: b7f9389d99f422d6fcfb95e1226b4e487c9520bc106b6cbb2eaa254055debfdd
    debug.md#without-slice-gate: 13769670abeba2464ed8cae3a85493fc79bc13d67f49c0cfe041ce4bd7ce9413
    tasks.md#normalized: f8b1bf11fb5558994eefeb5a3beff0f6b438e40de854c6da476e44d7beb41bfd
    specs/change-series-roadmap/spec.md: fb244910eb4fb323d26c4c4eccd3f6a408774692852cad25bcc0a6a0adbed068
    design.md#axis: 0cb4f7b225460e16f3fb1d2850e513495caba1820ebe0634e420d618348fde89
    design.md#chosen-variant: e7885b9b4c59fa78b69886d64117c7e703bc30951e0b285c4fbea113e8e1facc
    proposal.md#why: 72a5da6642e91b7792ca10564472c430834ff4bb918710b98d605f58e3a6a917
    specs/change-series-roadmap/spec.md#requirement:Имя заявки стоит только в одной серии: d96cf2ffdaeb6cf96bac7bd3996c254210b96d2f723c777cc428c524f4e20078
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: a3388bbe4e703f3d945639bad28c6941638e154537b1f9ec50e93b9551e489ec
    specs/change-series-roadmap/spec.md#requirement:Команда разбора следующего шага ждёт согласия: f3761c541677d63d52fa434382012c093830c66218c1b2f629457abf5fb93fcf
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: 70a00f1c85aabfa1f4df675cbbfce0781157e7ea1cd4ddff502f1d0f60a33961
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: ff9a51e567c3b6e283f73b2531985f05d560d5d88a4911e316bd12106de5f4e2
    specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало: 64eba4b074ba7f87aa47179665a6bd89850f25c2531113f57abd5bb183a40d8a
    specs/change-series-roadmap/spec.md#requirement:Соседние тексты поставки указывают на тот же порядок: 31de6879736ffa272476fefbdd02c48c9a37712ce5ee3073beaf234d1a2be0d7
    tasks.md#slice:S1: 7fab733d0e9b791735e3243e81fafbc0da3d88662db72e92c48d86f375e576ef
    tasks.md#slice:S2: 01cb63cb556c2cdac020f318c66e8ecc69f975184cb0668deae2f4071953028a
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 385eed5ab476584c903cd5405f72a284e909aa33497c9b00e6a4eae3cdcca2d9
  promise_unchanged: []
  series_fingerprint:
    series: kit-coherence
    node: 4
    dependencies: [3]
    dependency_closed: {3: true}
    manual_exclusion: none
    duplicate_name_nodes: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: 25b9905efc1faef386af333261f126987bf1ec615152e8889501ef6474432edd
    .cursor/rules/vertical-slices.mdc: 19b05307029d276ee308faf7198a1e81cce297ea8fb6d9ff460d87699b756eef
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: d71a8ec116c6b8e0fc9efdc28b1dd4a722418b3fcb10542e8ed214014f556e5e
    .cursor/rules/precedent-regression-gate.mdc: 53a936a2eda09bc8b478777ae789ff8103d0c78e84f1df280179b6dfb0f9962b
    .cursor/rules/architect-gate.mdc: ead04d236f46e2e618beb32251ad29f3b6de0ae2bf1e63d3d6145218b0242ebe
  check_cache:
    design-challenge:
      report: reports/design-challenge-2026-12-26.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-26-2.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-26.md
      result: FAIL
  invalidation_map:
    design-challenge: rule-unchanged-no-targeted-look
    quality-control: reused-scenario-titles-and-primary-unchanged
    task-readiness: closure-confirmed-G1-G2-in-tasks
changed_before_verify: []
---

## Резюме для разработчика

kit-series-remarks — можно запускать apply. План теперь говорит, кто после просмотра серии принимает «да», и как узнаётся команда только с именем серии.

После просмотра серии или закрытия шага видны имя серии, суть шага и команда разбора без номера. Ответ «да» открывает сохранённый бриф ближайшего шага, который можно начинать. Заявка этого шага создаётся под именем из очереди. Явный заход с серией и номером остаётся.

Подправил в постановке: после подсказки просмотра «да» запускает показанный разбор; команда без номера узнаётся по папке серии; живая спека второго среза не обещает входы, которых ещё нет в навыке.

**Следующий шаг:** `/opsx:apply kit-series-remarks`

Серия `kit-coherence`, шаг 4, в работе. Зависимость от шага 3 закрыта. Шаги 1–3 закрыты.

Явный заход с серией и номером по-прежнему читает бриф названного шага. Пакетное закрытие подсказку не печатает: после пакета открывают просмотр. Ответы «ок» и «продолжаем» шаг серии не начинают.

Полный отчёт: openspec/changes/kit-series-remarks/reports/verification-2026-12-26-2.md

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита. Код конфигурации, формы и макеты не затрагиваются.

**Точки изменения:**

- `.cursor/skills/openspec-status/SKILL.md` — подсказка следующего шага и приём «да».
- `.cursor/skills/openspec-archive-change/SKILL.md` — команда закрытия без номера.
- `.cursor/skills/openspec-explore/SKILL.md` — три входа чтения брифа и имя папки в команде создания.
- `.cursor/skills/openspec-new-change/SKILL.md` — имя из очереди раньше имени из темы.
- `.cursor/docs/opsx-output-style.md`, `.cursor/docs/quick-start.md`, `.cursor/docs/faq-kit.md` — та же команда и обычный путь через «да».
- `openspec/specs/change-series-roadmap/spec.md` — живой контракт догоняет дельту.

**Что НЕ меняется:** явный заход с серией и номером; бриф узла не переписывается; пакетное закрытие блок серии не печатает; словарь, индекс и файл поставки остаются ссылками.

**Связанные ADR / архив:** ADR-0036 (чтение брифа сохраняется, вход расширяется); архивы `2026-12-23-series-workflow-docs`, `2026-12-24-archive-close-card`, `2026-12-23-series-roadmap-status`. Отмена обычного пути «разбирать шаг по серии и номеру» названа в `design.md`.

### Подправил в постановке

- Записал, что после подсказки просмотра «да» на следующем ходе считается вызовом показанной команды, по образцу закрытия.
- Записал признак команды без номера: один аргумент совпадает с папкой серии, номера нет.
- Уточнил, что второй срез не обещает в живой спеке входы «да» и команду без номера, пока первый срез их не перенёс.
- Уточнил сверку создания: имя из очереди читается раньше вывода имени из темы; появление каталога остаётся необязательным, если каталог шага уже есть.
- Записал, что согласие на подсказке шага — слово «да».

### К сведению

- Живые навыки до реализации ещё держат прежние формулировки: это работа задач, не пробел постановки.
- Запись очереди «можно начинать» при открытой папке заявки расхождением карты не считается: собственный статус шага 4 — в работе.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Все рабочие и приёмочные отметки `[ ]`. Два `slice-gate` на месте. `form_mode: n/a`. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 2 (Internal Coherence):** PASS. Контроль срезов переиспользован: `reports/quality-control-2026-12-26-2.md`, результат OK. Названия сценариев и Primary не менялись. External validity: секции реестра нет, событий из закрытого перечня нет. User Task Contract: none. Code-truth: имён процедур 1С нет, пути навыков и документов существуют, `openspec/project.md` нет. Precedent: `precedent-documented` — `## Blast Radius` заполнен, Supersedes ADR-0036 нет. `_index.yaml` нет, файлов фактов нет. Серия `kit-coherence` узел 4, зависимость 3 закрыта.
- **Layer 2.5 (Loop Detection):** PASS. Одна секция `## Extend — 2026-12-26`, `TopicReopen` 1, `PatchRounds` 0. Раундов приёмки нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 35/35 сценариев. У срезов рабочие задачи и одна приёмка. `scenario-implementation-leak` нет. Дельта спеки не менялась.
- **Layer 4 (Independent Challenge):** CHALLENGE на полном разборе `reports/design-challenge-2026-12-26.md`. Classifier: G1–G5 — `implementation_invariant`, развилки A/B нет. После дописки правило прежнее: формула, момент, порядок, условия сценария и исход не менялись; сценарий и строка приёмки не добавлялись. Узкий взгляд не запускался. `last_challenge_at` оставлен временем полного разбора.
- **Layer 5 (Implementation Readiness):** PASS после закрытия. Исходный отчёт `reports/architecture-task-readiness-2026-12-26.md` был НЕ ГОТОВО из-за G1 и G2. Оба правила теперь записаны в S1.2 и S1.4. Новых задач дописка не добавила. Критерий 7: OK.

### Проход закрытия

| Пункт | Закрыт местом | Норма не спорит | Остальные места |
|---|---|---|---|
| G1 приём «да» после просмотра | Decision 3; S1.2; S1.6 | дельта «Согласие на следующем ходе запускает показанный разбор»; закрытие уже держит то же правило | Behavior Contract 4 и 6; S1.3 |
| G2 признак команды без номера | Decision 2; S1.4 | дельта «Команда с именем серии читает тот же бриф» | Behavior Contract 4; Primary S1 допускает повтор команды |
| G3 спека второго среза | абзац независимости срезов; S2.1 | Primary S2 через явный заход с серией и номером | S1.1 не переписывает требование имени |
| G4 порядок имени из очереди | сверка S2.3 | Decision 4; живой навык создания | Primary S2 смотрит имя в команде создания |
| G5 слово согласия | Decision 2; S1.2; S1.4 | Behavior Contract 4 и 6 уже называют «да» | закрытие принимает «да» |

Пары «было → стало»:

- G1. Было: контракт поведения уже обещал, что после подсказки «да» начинает разбор ближайшего шага; задача просмотра велела только напечатать подсказку. Стало: навык просмотра считает «да» на следующем ходе вызовом показанной команды, как уже делает закрытие. Формула, момент, порядок и исход те же.
- G2. Было: команда с именем серии без номера читает бриф ближайшего доступного шага. Стало: тот же вход; команда узнаётся как один аргумент, совпадающий с папкой серии, без номера. Свободный текст с тем же словом этим входом не считается. Исход тот же.
- G3. Было: второй срез принимается без первого; задача синхронизации переносит требование имени. Стало: тот же исход имени из очереди; живая спека не обещает входы первого среза, пока первый срез их не перенёс. Primary второго среза тот же.
- G4. Было: создание без имени после исследования шага берёт имя из очереди. Стало: то же; сверка явно говорит, что чтение очереди стоит раньше вывода имени из темы. Primary тот же.
- G5. Было: согласие — «да» в контракте поведения; иной ответ разбор не начинает. Стало: задачи называют то же слово «да»; «ок» и «продолжаем» шаг серии не начинают. Исход тот же.

Правило прежнее. Подход не сменился: вариант A.

Строка разборов: полный разбор — `reports/design-challenge-2026-12-26.md`. Взгляда на изменённое не было: правило не менялось. Подтверждающего полного разбора не было. Непросмотренных смен правила нет.

Отчёт первой проверки: `reports/verification-2026-12-26.md`. Узлы, которые дописал кит: `design.md` Decisions 2 и 3; `design.md` Slices; `tasks.md` S1.2, S1.4, S1.6, S2.1, S2.3. Дельта спеки, Why и Primary не менялись.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** hygiene, external-validity, precedent, scenario-coverage — дешёвые сверки после дописки.
- **reused:** quality-control@S1+S2 — названия сценариев и Primary те же; design-challenge@full — правило прежнее, узкий взгляд не требовался.
- **escalated:** нет.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправных развилок нет.

## Источники

- `reports/verification-2026-12-26.md`
- `reports/quality-control-2026-12-26-2.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/architecture-task-readiness-2026-12-26.md`
- Алерты: `precedent-documented`. Блокеров внешней валидности нет.
