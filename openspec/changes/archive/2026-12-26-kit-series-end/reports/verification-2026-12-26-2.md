---
verify_mode: pre-apply
change: kit-series-end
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
          closed_at: "design.md Decision 2 and 3; Existing Mechanisms; Behavior Contract 4; tasks.md S1.4, S2.3"
          advanced: true
        - id: G2
          closed_at: "design.md Decision 3; Behavior Contract 4; tasks.md S2.3, S2.4"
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
    proposal.md: "2026-12-26T12:29:56"
    design.md: "2026-12-26T12:52:32"
    tasks.md: "2026-12-26T12:52:37"
    debug.md: "2026-12-26T12:52:41"
    specs/change-series-roadmap/spec.md: "2026-12-26T12:33:07"
  last_challenge_at: "2026-12-26T12:51:44"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: cd6653fdc344177d46bac2f26ecd895680eb21296748f8f8f3158de413ead9db
    design.md: c8af994500118d60006e4ea01ae392d9f641ff1c4ab0602b3ad58f4e484f3806
    tasks.md: 60de8125cf4514c662004b947c84fda5a8c308f8de7d3133777ecc1fead28a69
    debug.md: d2fc9e599e6467276def081923a36cd8153acf051f7bd998a52989032cd8cc21
    debug.md#without-slice-gate: ee11c4182ca4d3af68781617aa330a3ff41a1d7c7224e1f5f9fe0c4eafcba62e
    tasks.md#normalized: 60de8125cf4514c662004b947c84fda5a8c308f8de7d3133777ecc1fead28a69
    specs/change-series-roadmap/spec.md: f183e77c39bc18694d37d0ca1d8b95c8e894f74ec98c06f94a4bb60d33824480
    design.md#axis: 66dae70187dec50265425d3d88c3e887c1165e7a63c88cca4f0e26d202f38c85
    design.md#chosen-variant: b5919f25d89d8172731dd40b1cea2ffece2f71de18e4e43dd73c7631b6c8c991
    proposal.md#why: fb1d80804a794f2f67dabd0b713d9e0af1275b476b3e67ec1f487e051e592e04
    specs/change-series-roadmap/spec.md#requirement:Законченную серию убирают после согласия: b1f8c562b6ae12a65952fcc192c57c2b22683a0189892149d4c003ea76feac09
    specs/change-series-roadmap/spec.md#requirement:Закрытие записывает состояние шагов в очередь, смена имени папки карту не меняет: a22c78d81f50218d7b0a1d59aede9f103b059e52b623b1e913bad462714a7264
    specs/change-series-roadmap/spec.md#requirement:Имя новой серии не совпадает с уже убранной: 0be126637d38e0bba85ff10b5a387bbdc75328caa387078920c4828daa78acd6
    specs/change-series-roadmap/spec.md#requirement:Исследование узла читает сохранённый бриф: 6546c3e5e73e6c76a72245742f52638201eabc3a7a7a773d6ebc5d8392ec35bd
    specs/change-series-roadmap/spec.md#requirement:Карта серии хранится отдельно от заявок и паспорта: 32a3e9f0a07b87eb9c3696f0ac320d8e72a452a4a88d9a6114af56b0afb9b544
    specs/change-series-roadmap/spec.md#requirement:Карточка закрытия шага серии называет закрытый и доступный шаг: 95b4084996947e7f1bbfb3e80a7a940f205465072a8752f72d60e8a9e2e88570
    specs/change-series-roadmap/spec.md#requirement:Команда разбора следующего шага ждёт согласия: be010789bb07a1d9e4ad3136e1f85c400fec2a7ddc8814ac3b07264df8bed113
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: a22e60b4981f6dc4994a848241f48a992838f6fdb10761ec6b27e9e57665cc8d
    specs/change-series-roadmap/spec.md#requirement:Поздняя архивация убирает законченную серию: 8fdae5f98c79d1a49f240b05bf3444a7997b4c0bcfd1bd695a2a3813639020cd
    specs/change-series-roadmap/spec.md#requirement:Пользовательский порядок не обещает лишних шагов карты: 74b0c1f816262e2ba0476c4472d00e9569aff163b2e1d61635a40c3eb4974acf
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии отбрасывает служебное и не подменяет снимок одной заявки: 5a8b5f5c8514f3176644cda3135974d09933a73a4804c755fb48bc812e006613
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: 8714e864c1e2da0dbd1f5e3c1d1279a6b5534d2f09da429a2a73d6f66660d284
    specs/change-series-roadmap/spec.md#requirement:Серия считается законченной: 7fdd1b4a80bea5179e5a340eb849ceca9bbd67fca7677421b0d8141f17f0308b
    specs/change-series-roadmap/spec.md#requirement:Соседние тексты поставки указывают на тот же порядок: f3938a39dd674e764eef1d26d2703777cfd50eb56bdc5871e582d82fc868b32a
    tasks.md#slice:S1: 9bc29bcc656cd5b06e2024976c551f5c0bf3044d68f42d0c54c85e16cb1247bc
    tasks.md#slice:S2: 809de8a55518519b421355f9010e9429a2d7654a478117760a1889bc4fe3fa3c
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 3bcd2b38dfe16f5e705c6f3063d54804e3310287d0b5676ae969343ac2d6a18b
  promise_unchanged: []
  series_fingerprint: {}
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
      report: reports/quality-control-2026-12-26.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-26.md
      result: PASS
  invalidation_map:
    design-challenge: rule-unchanged-no-targeted-look
    quality-control: reused-scenario-titles-and-primary-unchanged
    task-readiness: no-new-tasks-after-repair
changed_before_verify: []
---

## Резюме для разработчика

kit-series-end — можно запускать apply.

Когда все шаги серии закрыты, отменены или заменены до конца, закрытие последней заявки оставляет папку серии на месте и предлагает её убрать. Папка уходит в архив серий только после согласия. Позже ту же серию убирает та же архивация, снова после вопроса. Пока папка на месте, просмотр называет этот способ и сам папку не двигает.

Вызов архивации сам по себе папку серии не уносит: сначала спрашивают согласие. Если открытой заявки с этим именем нет и живая серия закончена, закрытие заявки не запускается.

**Следующий шаг:** `/opsx:apply kit-series-end`

Без согласия папка остаётся в каталоге живых серий. Пакетное закрытие серию не предлагает и не уносит: после пакета конец видно на просмотре.

Полный отчёт: openspec/changes/kit-series-end/reports/verification-2026-12-26-2.md

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита. Код конфигурации, формы и макеты не затрагиваются.

**Точки изменения:**

- `.cursor/skills/openspec-archive-change/SKILL.md` — карточка конца серии, согласие, перенос папки, поздний разбор имени серии.
- `.cursor/skills/openspec-bulk-archive-change/SKILL.md` — очередь пишет, серию не предлагает и не уносит.
- `.cursor/skills/openspec-status/SKILL.md` — показ законченной серии и вопрос заявки после переноса единственной серии.
- `.cursor/skills/openspec-explore/SKILL.md` — бриф только из живой папки; имя уже убранной серии новой серии не дают.
- `.cursor/skills/openspec-new-change/SKILL.md` — поиск живых очередей остаётся в каталоге живых серий.
- `.cursor/commands/opsx-archive.md` — имя может быть серией, если открытой заявки нет.
- `.cursor/docs/quick-start.md`, `.cursor/docs/faq-kit.md`, `.cursor/docs/glossary.md` — конец серии без новой команды.
- `openspec/adrs/ADR-0033-series-map-lives-outside-changes.md`, `openspec/adrs/ADR-0037-series-map-changes-only-after-confirm.md` — уточнение без отмены.
- `openspec/specs/change-series-roadmap/spec.md` — живой контракт догоняет дельту при закрытии заявки.

**Что НЕ меняется:** карта переживает закрытие заявки, включая последнюю; отдельной команды карты нет; при «начинать нечего» команды разбора нет; пакет блок серии не печатает; просмотр открывает папку серии; карту пишут после подтверждения.

**Связанные ADR / архив:** ADR-0033, ADR-0037, ADR-0040; архивы `2026-12-23-series-roadmap-status`, `2026-12-24-archive-close-card`, `2026-12-23-series-workflow-docs`. Класс относительно прецедентов: расширение, не отмена.

### Подправил в постановке

- Записал, что автосогласие закрытия заявки на перенос папки серии не действует: согласие убрать серию — отдельный вопрос и на карточке конца, и на позднем входе.
- Записал, что поздний вход с именем законченной серии не запускает шаги закрытия заявки; после согласия выполняется только перенос папки серии.

### К сведению

- Живые навыки до реализации ещё держат прежние формулировки: это работа задач, не пробел постановки.
- Пустая серия не закончена: правило одно, карточка и просмотр смотрят его в разных местах.
- Общий файл навыка архивации сам по себе зависимость приёмки сверх названной не создаёт: первый срез пишет карточку конца, второй добавляет разбор имени серии.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Все рабочие и приёмочные отметки `[ ]`. Два `slice-gate` на месте. `form_mode: n/a`. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 2 (Internal Coherence):** PASS. Контроль срезов переиспользован: `reports/quality-control-2026-12-26.md`, результат OK. Названия сценариев и Primary не менялись. External validity: секции реестра нет, событий из закрытого перечня нет. User Task Contract: none. Code-truth: имён процедур 1С нет, пути навыков, команды, текстов поставки и ADR существуют, `openspec/project.md` нет. Precedent: `precedent-documented` — `## Blast Radius` заполнен, Supersedes ADR-0033 и ADR-0037 нет. `_index.yaml` нет, файлов фактов нет.
- **Layer 2.5 (Loop Detection):** PASS. Одна секция `## Extend — 2026-12-26`, `TopicReopen` 1, `PatchRounds` 0. Раундов приёмки нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 79/79 сценариев. У срезов рабочие задачи и одна приёмка. `scenario-implementation-leak` нет. Дельта спеки не менялась.
- **Layer 4 (Independent Challenge):** CHALLENGE на полном разборе `reports/design-challenge-2026-12-26.md`. Classifier: G1 и G2 — `implementation_invariant`, развилки A/B нет. После дописки правило прежнее: формула, момент, порядок, условия сценария и исход не менялись; сценарий и строка приёмки не добавлялись. Узкий взгляд не запускался. `last_challenge_at` оставлен временем полного разбора.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт `reports/architecture-task-readiness-2026-12-26.md`, вердикт ГОТОВО. Новых задач дописка не добавила. Критерий 7: OK.

### Проход закрытия

| Пункт | Закрыт местом | Норма не спорит | Остальные места |
|---|---|---|---|
| G1 согласие убрать серию не равно автосогласию закрытия заявки | Decision 2 и 3; Existing Mechanisms; Behavior Contract 4; S1.4; S2.3 | дельта «Поздняя архивация убирает законченную серию» и «Законченную серию убирают после согласия»; ADR-0037 — карта пишется после подтверждения; живой Auto-yes `.cursor/skills/openspec-archive-change/SKILL.md` строка 16 относится к закрытию заявки | S1.4 уже держал то же правило для карточки конца; Primary S2 требует повторный вопрос |
| G2 ветка серии без шагов закрытия заявки | Decision 3; Behavior Contract 4; S2.3; S2.4 | дельта «Открытая заявка с тем же именем закрывается раньше серии»; шаг 1 живого навыка сейчас считает имя заявкой — постановка велит отдельную ветку | Behavior Contract 5; Decision 3 по-прежнему ищет имя сначала среди открытых заявок |

Пары «было → стало»:

- G1. Было: согласие на следующем ходе и снова согласие на позднем входе; папку до согласия не двигать. Стало: то же; вызов архивации сам по себе этим согласием не является, автосогласие закрытия заявки на перенос папки серии не действует. Формула, момент, порядок и исход те же.
- G2. Было: поздний вход — та же архивация, снова согласие и тот же перенос. Стало: тот же исход; если открытой заявки нет и живая серия закончена, шаги закрытия заявки не выполняются, после согласия выполняется только перенос папки серии. Primary S2 тот же.

Правило прежнее. Подход не сменился: вариант A.

Строка разборов: полный разбор — `reports/design-challenge-2026-12-26.md`. Взгляда на изменённое не было: правило не менялось. Подтверждающего полного разбора не было. Непросмотренных смен правила нет.

Отчёт первой проверки: `reports/verification-2026-12-26.md`. Узлы, которые дописал кит: `design.md` Existing Mechanisms, Behavior Contract строка 4, Decisions 2 и 3; `tasks.md` S2.3, S2.4. Дельта спеки, Why и Primary не менялись.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** hygiene, external-validity, precedent, scenario-coverage — дешёвые сверки после дописки.
- **reused:** quality-control@S1+S2 — названия сценариев и Primary те же; design-challenge@full — правило прежнее, узкий взгляд не требовался; task-readiness@all — новых задач нет.
- **escalated:** нет.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправных развилок нет.

### Серия

Заявка `kit-series-end` в очередях серий не стоит. Проверка идёт как заявка вне серии.

## Источники

- `reports/verification-2026-12-26.md`
- `reports/quality-control-2026-12-26.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/architecture-task-readiness-2026-12-26.md`
- Алерты: `precedent-documented`. Блокеров внешней валидности нет.
