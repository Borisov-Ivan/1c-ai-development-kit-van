---
verify_mode: pre-apply
change: kit-series-remarks
date: 2026-12-26
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: FAIL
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
    proposal.md: "2026-12-26T11:48:53"
    design.md: "2026-12-26T11:55:57"
    tasks.md: "2026-12-26T11:58:10"
    specs/change-series-roadmap/spec.md: "2026-12-26T11:50:50"
  last_challenge_at: "2026-12-26T12:00:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 6128fa6af04e51ef61106e42f0ec60922dc341650edb51160aebe1a6f386656b
    design.md: efb2037d60ef34eae34ad3310eeada6c144c8225da58f826e14b131b297957e2
    tasks.md: 23375beb8fb30092cf33a0e5f366492de7e33e58887bf67a454077e45b2f5458
    tasks.md#normalized: 23375beb8fb30092cf33a0e5f366492de7e33e58887bf67a454077e45b2f5458
    specs/change-series-roadmap/spec.md: fb244910eb4fb323d26c4c4eccd3f6a408774692852cad25bcc0a6a0adbed068
    design.md#axis: 49fa0c89a16d8b27aff93f24b92554db7ae9ec98798744d120406baef7a05c80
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
  extend_fingerprints: {}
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
    design-challenge: first verify, cache miss
    quality-control: first verify, slices S1 and S2
    task-readiness: new cross-skill links, all work tasks
changed_before_verify: []
---

## Резюме для разработчика

kit-series-remarks — apply пока нельзя: в задачах не сказано, кто после просмотра серии принимает «да», и как отличить команду с именем серии от обычного текста.

**Следующий шаг:** проверка дописывает эти правила в постановку и затем снова сверяет план.

После просмотра серии или закрытия шага человек видит имя серии, суть шага и команду разбора без номера. Ответ «да» открывает сохранённый бриф ближайшего доступного шага. Заявка этого шага создаётся под именем из очереди. Явный заход с серией и номером остаётся.

Серия `kit-coherence`, шаг 4, зависимость от шага 3 закрыта (заявка `kit-delivery-align` в архиве). Шаг можно начинать, когда постановка будет дописана. Собственный статус заявки — в работе. Шаги 1–3 закрыты.

## Что доработать в постановке

### Рекомендации

- **Кто принимает «да» после просмотра.** Контракт уже обещает, что после подсказки просмотра ответ «да» начинает разбор. Задача просмотра велит только напечатать подсказку. Навык просмотра остаётся чтением и разбор не начинает. У закрытия правило уже есть: «да» на следующем ходе — вызов показанной команды. То же правило нужно записать в задачу просмотра.
- **Как узнать команду без номера.** Третий вход чтения брифа назван, но не сказано, что один аргумент совпадает с папкой серии и номера нет. Иначе команда с именем серии неотличима от свободного текста.
- **Живая спека второго среза.** Второй срез не должен обещать входы «да» и команду без номера, пока первый срез их не перенёс. Приёмка второго среза по явному заходу с серией и номером от первого не зависит.
- **Имя из очереди.** Задача создания уже ставит чтение очереди раньше вывода имени из темы. Обязательный исход остаётся именем в команде создания; появление каталога остаётся необязательным, если каталог шага уже есть.
- **Какое слово считается согласием.** Согласие после подсказки шага — ответ «да», как у закрытия. «Ок» и «продолжаем» относятся к другому приглашению и шаг серии не начинают.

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

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и `<!-- slice-gate -->` на месте. `form_mode: n/a`. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 2 (Internal Coherence):** PASS; QC отчёт: `reports/quality-control-2026-12-26-2.md` (OK, 35/35). Code-truth: символов 1С нет, пути навыков существуют. External validity: реестра нет, событий из закрытого перечня нет. Precedent: `precedent-documented` — `## Blast Radius` заполнен, Supersedes ADR-0036 нет. User Task Contract: none.
- **Layer 2.5 (Loop Detection):** PASS. `debug.md` нет, `TopicReopen` 0, `PatchRounds` 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями, у каждого требования есть сценарий, сценарии названы в срезах, у срезов есть рабочие задачи и одна приёмка. `scenario-implementation-leak` нет.
- **Layer 4 (Independent Challenge):** CHALLENGE; отчёт: `reports/design-challenge-2026-12-26.md`; trigger: first-axis и precedent. Classifier: G1–G5 — `implementation_invariant`, развилки A/B нет. `last_challenge_at` обновлён.
- **Layer 5 (Implementation Readiness):** FAIL; отчёт: `reports/architecture-task-readiness-2026-12-26.md`; trigger: new-cross-module. G1 и G2 держат старт. Критерий 7: OK, SUBOPTIMAL нет.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** `design-challenge@full`, `quality-control@S1+S2`, `task-readiness@all` — первая проверка, кэша нет.
- **reused:** нет.
- **escalated:** quality-control, design-challenge, task-readiness — первая проверка.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Развилок с двумя живыми ветвями нет. Открытые пункты до дописки: G1 приём «да» после просмотра; G2 признак команды без номера; G3 спека второго среза не обещает входы первого; G4 порядок имени из очереди уже назван задачей создания, исход каталога остаётся необязательным; G5 согласие — слово «да».

### Серия

- Серия `kit-coherence`, узел 4, зависимости: 3, закрыта (архив `2026-12-26-kit-delivery-align`).
- Узлы 1 `kit-route-owner` и 2 `kit-skill-collapse` закрыты архивом.
- Ручного исключения нет. Повтора имени нет.
- Расхождение записи очереди «можно начинать» со статусом «в работе» по папке расхождением карты не считается.

## Источники

- `reports/quality-control-2026-12-26-2.md`
- `reports/design-challenge-2026-12-26.md`
- `reports/architecture-task-readiness-2026-12-26.md`
- Алерты: `precedent-documented`, `external-contract` absent, `manual-config` none, `task-readiness` G1 G2
