---
verify_mode: pre-apply
change: kit-series-end
date: 2026-12-26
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
  closure_rounds: []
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
    design.md: "2026-12-26T12:37:49"
    tasks.md: "2026-12-26T12:40:30"
    debug.md: "2026-12-26T12:52:09"
    specs/change-series-roadmap/spec.md: "2026-12-26T12:33:07"
  last_challenge_at: "2026-12-26T12:51:44"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: cd6653fdc344177d46bac2f26ecd895680eb21296748f8f8f3158de413ead9db
    design.md: eedbd63018a8b2f7800899f0062dde7c4bbe086c2729c2ebfa8c5ae7dbae96c8
    tasks.md: 0b98c8aecf4e96f93c7c218bdd80c950c77f6e4dce9afe0715e1677a8206f399
    debug.md: 4bad3850448659cdaf95c658fb8a3c36b81bd2e89b97db0fff29b25c123c49a4
    debug.md#without-slice-gate: 50a9d2b8c5b86d009d5cc5cb429ae32b5c5703947c8c0ab0b9ecda7ef0774f2c
    tasks.md#normalized: 0b98c8aecf4e96f93c7c218bdd80c950c77f6e4dce9afe0715e1677a8206f399
    specs/change-series-roadmap/spec.md: f183e77c39bc18694d37d0ca1d8b95c8e894f74ec98c06f94a4bb60d33824480
    design.md#axis: bfe5a1701a86468cfa3859358c2d9154be8aebc4ad297fbaedb15971b8fd418e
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
  extend_fingerprints: {}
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
    design-challenge: first verify, cache miss
    quality-control: reused from new, same scenario titles and Primary
    task-readiness: new cross-skill links, all work tasks
changed_before_verify: []
---

## Резюме для разработчика

kit-series-end — apply пока нельзя: в постановке не отделены согласие убрать серию от действующего автосогласия закрытия заявки и ветка серии от шагов закрытия заявки.

**Следующий шаг:** проверка дописывает эти правила в постановку и затем снова сверяет план.

Когда каждый шаг серии закрыт, отменён или заменён до конца, одиночное закрытие последней заявки оставляет папку серии на месте, говорит что серия закончена и предлагает убрать папку. Согласие на следующем ходе кладёт папку в архив серий. Другой ответ оставляет папку. Позже та же архивация с именем серии снова спрашивает согласие. Просмотр, пока папка на месте, называет архивацию и папку не двигает. Пакет серию не предлагает.

## Что доработать в постановке

### Рекомендации

- **Согласие убрать серию.** Требования уже требуют снова спросить согласие и не двигать папку до ответа. Живой навык закрытия считает сам вызов архивации согласием на рекомендуемый путь закрытия заявки. В решениях не сказано, что это правило на перенос папки серии не действует. Иначе поздний вызов с именем серии может унести папку без вопроса.
- **Ветка законченной серии.** Поздний вход назван существующей архивацией. Живой шаг выбора имени сразу считает переданное имя заявкой и дальше идёт по шагам закрытия заявки. В решениях не сказано, что ветка законченной серии эти шаги не запускает. Иначе поздний вход либо падает, либо ищет несуществующую заявку.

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

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и `<!-- slice-gate -->` на месте. `form_mode: n/a`. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 2 (Internal Coherence):** PASS; QC отчёт: `reports/quality-control-2026-12-26.md` (OK, 79/79), переиспользован: названия сценариев и Primary те же. Code-truth: символов 1С нет, пути навыков, команды, текстов поставки и ADR существуют, `openspec/project.md` нет. External validity: реестра нет, событий из закрытого перечня нет. Precedent: `precedent-documented` — `## Blast Radius` заполнен, класс `extends`, Supersedes ADR-0033 и ADR-0037 нет. User Task Contract: none. Маркеров ручной конфигурации как инструкции Конфигуратора нет: «в Конфигураторе» — статус шага серии.
- **Layer 2.5 (Loop Detection):** PASS. До этого отчёта `debug.md` не было, `TopicReopen` 0, `PatchRounds` 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями, у каждого требования есть сценарий, 79 сценариев названы в срезах, у срезов есть рабочие задачи и одна приёмка. `scenario-implementation-leak` нет.
- **Layer 4 (Independent Challenge):** CHALLENGE; отчёт: `reports/design-challenge-2026-12-26.md`; trigger: first-axis и precedent. Classifier: G1 и G2 — `implementation_invariant`, развилки A/B нет. `last_challenge_at` обновлён.
- **Layer 5 (Implementation Readiness):** PASS; отчёт: `reports/architecture-task-readiness-2026-12-26.md`; trigger: new-cross-module. Вердикт ГОТОВО. Критерий 7: OK, SUBOPTIMAL нет. G1 частично уже есть в S1.4; G2 в S2.3 не записан явно.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** `design-challenge@full`, `task-readiness@all` — первая проверка, кэша нет.
- **reused:** `quality-control@S1+S2` — прошлый контроль создания заявки OK, тот же упорядоченный набор названий сценариев, тот же нормализованный текст обязательного пункта приёмки.
- **escalated:** design-challenge, task-readiness — первая проверка; quality-control не запускался повторно.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Развилок с двумя живыми ветвями нет. Открытые пункты до дописки: G1 автосогласие закрытия заявки не равно согласию убрать серию; G2 поздний вход с именем серии — отдельная ветка до шагов закрытия заявки.

### Серия

Заявка `kit-series-end` в очередях серий не стоит. Проверка идёт как заявка вне серии. Карту не меняли.

## Источники

- `reports/quality-control-2026-12-26.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/architecture-task-readiness-2026-12-26.md`
- Алерты: `precedent-documented`, `external-contract` absent, `manual-config` none
