---
verify_mode: pre-apply
change: kit-explicit-minor-edit
date: 2026-12-28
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
  repair_attempt: 4
  closure_rounds:
    - round: 1
      items: [G1, G2, G3, G4, G5, G6, G-R1, G-R2, G-R3, G-R4, G-R5]
      closed_at: design.md D2 D3 D5 Behavior Contract 5; tasks.md S1.1 S1.3 S2.1 S2.7 S3.1 S3.2 S3.3
      progressed: true
    - round: 2
      items: [G7, G8, G9]
      closed_at: design.md D3 Behavior Contract 5 Risks; tasks.md S3.1 S3.2 S3.3 S3.10
      progressed: true
    - round: 3
      items: [G7, G10]
      closed_at: design.md D3 Risks; tasks.md S3.1 S3.2 S3.10
      progressed: true
    - round: 4
      items: [G-R6, G-R7, G-R8]
      closed_at: design.md D3 Behavior Contract 5 Risks; tasks.md S3.1 S3.2 S3.10
      progressed: true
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
    proposal.md: "2026-12-28T10:11:28"
    design.md: "2026-12-28T10:43:27"
    tasks.md: "2026-12-28T10:40:54"
    debug.md: "2026-12-28T10:40:55"
    specs/explicit-named-edit/spec.md: "2026-12-28T10:11:22"
    specs/split-form-layout-modes/spec.md: "2026-12-28T10:11:24"
  last_challenge_at: "2026-12-28T10:32:25+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 93406dc383994f3441348595c020be9094077c0f5a4495d8026a1ada43bbbac0
    design.md: 6915739205c5e0a78f745aea881a43778e878978aa79b61586f8a26d417d897b
    tasks.md: d8c6c73fbe4a59512854bc87908b7c39d5e2f6b0669d3925797e8bd9e9c4220e
    debug.md: 357accbbb4684460c4677f91e712a72d3af0376bfc38a51b1869dc4bd6ff102b
    debug.md#without-slice-gate: 1f7214a4ad58de716de5360cdad9000446c8512a7b229afdaae278efb7da1c84
    tasks.md#normalized: d8c6c73fbe4a59512854bc87908b7c39d5e2f6b0669d3925797e8bd9e9c4220e
    specs/explicit-named-edit/spec.md: b0813a31a9a7c0063600b968bfb83f5a7572479422bca0b2b1cf77a4e79c8374
    specs/split-form-layout-modes/spec.md: 25e7de320744690b56f5827551d3dd378dbd89c7052fd58797955aa63ca9b75e
    design.md#axis: 782729e4cd6a961ca6092f007a3cf9da0e091d1266b62e9284135eca62a460c6
    design.md#open-question:Нет открытых продуктовых развилок.: d98999e463b1d1ce846e8e70728a755767154bd1c8b4c43e957bdbc0e21bca3e
    proposal.md#why: 3a21ebdddfbd4936e697e2f5d199e0c14055738d3cadb9ae8a8f6fad82ef91d1
    specs/explicit-named-edit/spec.md#requirement:Без явной просьбы запреты записи остаются: 6051513ff82a590d806cafc971144717a4ffe6adcfdcf064df5c87c75fedd92d
    specs/explicit-named-edit/spec.md#requirement:Идентификатор конфигурации кит не создаёт: c7df923fdd106bfd583a443351d5c78845d0a76fec6ac77855cf0af074986b31
    specs/explicit-named-edit/spec.md#requirement:Названное существующее свойство меняется только по отдельной просьбе: 1c6ab3cce3851829a45482c3f7534357522a80c7a8a75c87bbcb8ff50d1b926d
    specs/explicit-named-edit/spec.md#requirement:Отдельная просьба меняет синоним существующего объекта: 11e2284e3402649f9a6f87cabb6068db5de869716204588ff3eb58b1620d79cc
    specs/explicit-named-edit/spec.md#requirement:Явная просьба восстанавливает названные пути из git: fcae23b60c248d76fef25b71b7b6b9d8e82816750119d2e0e5eeb56be8d51116
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных: d83e28f4fb9f9017797df572dd53e88d4652c940bea2fc308eebc12c3f409319
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет инструментами kit: 7cef6f4bda82d13853de0e969e4cdfb56cb5b77b439f520a2c10c0259039bb79
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит схему компоновки: 102dd08373c180706ffa4b758f45c074d715a85c1f9a67b52031986f2120d1a6
    tasks.md#slice:S1: 73cb859b58855ecf89682079f0a69be949a046efdafb420676da2ceb5270c52f
    tasks.md#slice:S2: 8ab1ad4581e12dd6e69e36ddc3722450b2bc18e5bc6c18c12bc95fbfecad1697
    tasks.md#slice:S3: c612b499392b127ae3d489ad72898bff15ec49eb8a7d905c158bcca44c089dee
    design.md#chosen-level: absent
    design.md#chosen-variant: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 77bc9823ca11ea490593409e8a14393473ffe721f651a42281cfa31d2ba45a97
    extend-2: 1a155e38e5d7f64d54c80bd2c398460bbff3dd9a0c2767a23cb6ccb9d8a82515
    extend-3: f37287df8be2b0a2c42a34925535c0d08d4a27eb1bfbd333b6702500c3d4953a
    extend-4: 11f76752e3e6e1161967a855a7e7d077f57e83df06fda2451be4fa9cd96d2e9a
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: 4a925c03c1dce44fde7dccdda011f15fa95780bb45e36aad2adb33aefa5be807
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: d82ca20566e00b86b68cb005326f49df03ca40cbac772cc841144a4087fdcb33
    .cursor/rules/vertical-slices.mdc: 19b05307029d276ee308faf7198a1e81cce297ea8fb6d9ff460d87699b756eef
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: d71a8ec116c6b8e0fc9efdc28b1dd4a722418b3fcb10542e8ed214014f556e5e
    .cursor/rules/precedent-regression-gate.mdc: 53a936a2eda09bc8b478777ae789ff8103d0c78e84f1df280179b6dfb0f9962b
    .cursor/rules/architect-gate.mdc: ead04d236f46e2e618beb32251ad29f3b6de0ae2bf1e63d3d6145218b0242ebe
  check_cache:
    design-challenge:
      report: reports/design-challenge-2026-12-28-3.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-28-2.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-28-3.md
      result: PASS
  invalidation_map:
    design-challenge: auto-repair-rule-changed; looks on changed nodes only
    quality-control: reused; scenario titles and Primary unchanged
    task-readiness: S3 write contract clarified after first FAIL
---

## Резюме для разработчика

kit-explicit-minor-edit — можно запускать apply. Постановка теперь называет, откуда берётся запись свойства, и восстановление файлов видно даже для модулей. После последнего взгляда каталог ещё уточнили: ищется только свойство самого объекта, комментарий с точками пишется, ссылка не переписывается.

**Следующий шаг:** `/opsx:apply kit-explicit-minor-edit`

План держит узкие калитки: по явной просьбе из git возвращаются только названные пути, схема и макет правятся прежним инструментом, отдельная просьба меняет синоним или иное уже существующее свойство объекта. Идентификатор, который должна выдать конфигурация, кит сам не создаёт.

Подправил в постановке: записан каталог известных форм узла, хозяин восстановления читается и для модулей, просьба править схему и макет остаётся в правиле режима.

Полный отчёт: openspec/changes/kit-explicit-minor-edit/reports/verification-2026-12-28-2.md

Правка только текстов и нового инструмента кита. Конфигурация 1С этой заявкой не меняется. Обязательная приёмка третьего среза — отдельная просьба поправить синоним существующего отчёта на копии уже выгруженного файла.

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита, не выгрузка 1С.

**Точки изменения:**

- `.cursor/rules/1c-xml-write-guard.mdc` — хозяин узкого разрешения и норма restore.
- `.cursor/rules/1c-agent-delegation.mdc` — короткая норма restore для XML и модулей.
- `.cursor/rules/forms-mxl-mode-gate.mdc` и навыки схемы и макета — прежний инструмент, без выгрузки всей конфигурации.
- новый навык свойств и скрипт — отдельная просьба меняет уже существующее свойство корневого блока объекта, если форма узла известна.
- `ADR-0030` — просьба «напрямую» по-прежнему не открывает реквизит и состав; синоним открывает только отдельная просьба.

**Что НЕ меняется:** сырая запись XML, создание объекта, идентификатор конфигурации, побайтный круг макета, точечная правка схемы.

**Связанные ADR / KB / архив:** ADR-0030, ADR-0031, архив `2026-12-20-update-form-validate`. База знаний пуста.

### Подправил в постановке

- В решении и задачах навыка свойств записан каталог форм уже существующего узла и поиск только в корневом блоке свойств объекта.
- Короткая норма восстановления названных путей стоит в всегда читаемом диспетчере, со ссылкой на хозяина.
- Источник просьбы править схему и макет оставлен в правиле режима и ссылается на хозяина слов текущего сообщения.
- Решение про restore называет и очистку неотслеживаемых файлов.

### К сведению

- Живой серии у заявки нет.
- Карточки проекта нет — штатно для кита.
- Контроль срезов взят с прошлого прогона: названия сценариев и обязательная приёмка не менялись.
- После двух взглядов на изменённые узлы каталог записи ещё уточнили; выбранный подход не менялся.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и `<!-- slice-gate -->` на месте. `form_mode: n/a`. Несбалансированных fences нет.
- **Layer 2 (Internal Coherence):** PASS. QC: опора на прошлый контроль среза S1+S2+S3: взят прошлый результат `reports/quality-control-2026-12-28-2.md`, новый полный контроль с нуля не создавался. External validity PASS: EC-1 confirmed. User Task Contract pre-check: none. Code-Truth: pre-apply, карточки проекта нет. Precedent: `precedent-documented`. Cheap rechecks after repair: hygiene, external contract, links, scenario coverage, names — PASS.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions нет. Repair Extend одного запуска — один раунд стопа по теме. TopicReopen 0.
- **Layer 3 (Problem-Solution Trace):** PASS. 23 сценария названы в `## Slices`. Why покрыт. Primary тексты не менялись.
- **Layer 4 (Independent Challenge):** CHALLENGE на последнем взгляде; пункты G1–G10 закрыты текстом ремонтом. Предел двух взглядов исчерпан. Непросмотренный остаток: уточнение каталога свободной строки, UUID, корневого поиска и шаблона пути после второго взгляда. Явной ошибки, отказа по безопасности или корректности нет. Старт разрешён формулой закрытия. `last_challenge_at` перенесён с последнего CHALLENGE взгляда.
- **Layer 5 (Implementation Readiness):** PASS; отчёт `reports/architecture-task-readiness-2026-12-28-3.md`; trigger: unknown data contract after S3 clarification. Маркеров ручной конфигурации нет.

### Каскад дельты

- **verify_depth:** full (первый запуск заявки; итоговый отчёт после закрытия).
- **parent:** `reports/verification-2026-12-28.md` — отчёт до дописки, не переписывался.
- **changed_before_verify:** none (вход запуска).
- **kit-written nodes:** `design.md`, `design.md#axis`, `tasks.md`, `tasks.md#normalized`, `tasks.md#slice:S1`, `tasks.md#slice:S2`, `tasks.md#slice:S3`, `debug.md`. Specs не менялись. Proposal не менялся.
- **full review file:** `reports/design-challenge-2026-12-28.md` (первый полный разбор плана).
- **looks:** `reports/design-challenge-2026-12-28-2.md` на D2 D3 D5 Behavior Contract 5 и задачи S1.1 S1.3 S2.1 S2.7 S3.1–S3.3; `reports/design-challenge-2026-12-28-3.md` на D3 Behavior Contract 5 Risks и S3.1–S3.3 S3.10.
- **unreviewed after look limit:** D3 / Behavior Contract 5 / Risks / S3.1 / S3.2 / S3.10 после кругов 3 и 4 (род свободной строки, UUID, корневой поиск, шаблон пути).
- **recomputed:** cheap rechecks; task-readiness after S3 contract change; two looks on changed nodes.
- **reused:** quality-control `reports/quality-control-2026-12-28-2.md`.
- **series:** живых серий нет.

### Пары «было → стало» где правило названо прежним

Правило записи свойства изменилось (источник «известен точно» теперь каталог). Пары прежнего правила для оси не записываются. Подход узких калиток прежний:

- restore: было «restore не есть сырая запись» без места always-apply → стало та же норма плюс always-apply диспетчер; наблюдаемый исход restore прежний.
- схема/макет: было «прежний инструмент» → стало то же плюс явная фраза, что источник просьбы остаётся в правиле режима.

### Closure pass (оркестратор)

- G1 закрыт: D3 каталог форм. Не спорит со spec «способ записи известен точно». S3.1/S3.2 говорят то же.
- G2 закрыт: Option B отказ от узкого импорта; Existing Mechanisms.
- G3 закрыт: D5 и S1.1/S1.3 always-apply норма.
- G4 закрыт: D5 называет очистку неотслеживаемых; spec уже запрещала.
- G5 закрыт: кодировка, метка, патч только `v8:content`.
- G6 закрыт: D2 и S2.1.
- G7 закрыт: род свободной строки без запрета любой точки; комментарий с точками пишется.
- G8 закрыт: вход только путь к файлу.
- G9 закрыт: отсутствующий язык не добавляется.
- G10 закрыт: UUID не пишется.
- G-R6 закрыт: поиск только в корневом `Properties`. Не спорит с Primary «меняется только синоним этого объекта».
- G-R7 закрыт: «синоним» → `Synonym`.
- G-R8 закрыт: путь из двух и более сегментов — ссылка.
- ADR-0030 инвариант 6 по-прежнему сужается задачей S3.8; ADR-0031 не отменяется. EC-1 и `named-property-scope` не менялись. `confirmed_by` / `decision_round` / `open_decision_id` ремонтом не трогались.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправной продуктовой развилки нет. Остаток после предела взглядов — уточнение уже выбранного каталога, не смена подхода.

## Источники

- `reports/verification-2026-12-28.md`
- `reports/quality-control-2026-12-28-2.md`
- `reports/design-challenge-2026-12-28.md`
- `reports/design-challenge-2026-12-28-2.md`
- `reports/design-challenge-2026-12-28-3.md`
- `reports/architecture-task-readiness-2026-12-28.md`
- `reports/architecture-task-readiness-2026-12-28-2.md`
- `reports/architecture-task-readiness-2026-12-28-3.md`
- Коды: `implementation_invariant`, `precedent-documented`, EC-1 confirmed
