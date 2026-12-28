---
verify_mode: pre-apply
change: kit-explicit-minor-edit
date: 2026-12-28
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
    proposal.md: "2026-12-28T10:11:28"
    design.md: "2026-12-28T10:12:06"
    tasks.md: "2026-12-28T10:12:06"
    debug.md: "2026-12-28T10:10:54"
    specs/explicit-named-edit/spec.md: "2026-12-28T10:11:22"
    specs/split-form-layout-modes/spec.md: "2026-12-28T10:11:24"
  last_challenge_at: "2026-12-28T10:40:00+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 93406dc383994f3441348595c020be9094077c0f5a4495d8026a1ada43bbbac0
    design.md: dadbc66842a057ff19e216adc43882d05b16cb74fbf0b8f956835960499cd40e
    tasks.md: f1856eecbea8e635119d4fc67e17beb1e462be6cc11ec436afb11f9dca592555
    debug.md: 6ad015d9e3c27de2fbde05ab6b05cd07cdb6d447dc639dbca4386012200d540f
    debug.md#without-slice-gate: 846bccc972642bc57b4934e40807a9bd6fad23034edaafdd186d8dc5efd59d2d
    tasks.md#normalized: f1856eecbea8e635119d4fc67e17beb1e462be6cc11ec436afb11f9dca592555
    specs/explicit-named-edit/spec.md: b0813a31a9a7c0063600b968bfb83f5a7572479422bca0b2b1cf77a4e79c8374
    specs/split-form-layout-modes/spec.md: 25e7de320744690b56f5827551d3dd378dbd89c7052fd58797955aa63ca9b75e
    design.md#axis: 9b4094c5e944775d9e64546d74971ebb50f594b33bf24fa29c856a607a74b167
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
  extend_fingerprints: {}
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
      report: reports/design-challenge-2026-12-28.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-28-2.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-28.md
      result: FAIL
  invalidation_map:
    design-challenge: first verify, cache miss
    quality-control: first verify; prior new-stage control stale after customer answer
    task-readiness: unknown property-write contract
---

## Резюме для разработчика

kit-explicit-minor-edit — apply пока нельзя: в постановке не сказано, откуда берётся точная запись свойства объекта и где хозяин разрешения читается при восстановлении файлов.

**Следующий шаг:** проверка сама дописывает эти места, затем можно запускать apply.

План уже держит узкие калитки: восстановление названных путей из git, правка схемы и макета прежним инструментом, отдельная просьба на синоним и иное существующее свойство, пол на идентификатор конфигурации. До старта не хватает источника «запись известна точно», короткой нормы restore в всегда читаемом диспетчере и одной фразы, кто остаётся источником просьбы править схему и макет.

## Что доработать в постановке

### Рекомендации

- **Источник записи свойства:** в решении и задачах навыка свойств записать каталог известных форм уже существующего узла. Нет формы в каталоге — файл не меняется. Синоним патчится только в названном языке уже существующего многоязычного узла. Кодировка и соседние языки не переписываются. Полный эталонный редактор метаданных не подключается: он создаёт отсутствующее свойство и умеет генерировать идентификатор.
- **Хозяин restore:** короткая норма «восстановление названных путей не есть сырая запись XML или кода» стоит в всегда читаемом диспетчере, со ссылкой на хозяина. Одной строки про XML недостаточно, если восстанавливают модуль.
- **Схема и макет:** текущий источник просьбы в правиле режима сохраняется и ссылается на хозяина слов текущего сообщения. Второй расходящийся хозяин не заводится.
- **Очистка дерева:** решение про restore называет и очистку неотслеживаемых файлов, как уже сказано в требовании.

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита, не выгрузка 1С.

**Точки изменения:**

- `.cursor/rules/1c-xml-write-guard.mdc` — хозяин узкого разрешения и норма restore.
- `.cursor/rules/1c-agent-delegation.mdc` — короткая норма restore для XML и модулей.
- `.cursor/rules/forms-mxl-mode-gate.mdc` и навыки схемы и макета — прежний инструмент, без выгрузки всей конфигурации.
- новый навык свойств и скрипт — отдельная просьба меняет уже существующее свойство, если форма узла известна.
- `ADR-0030` — просьба «напрямую» по-прежнему не открывает реквизит и состав; синоним открывает только отдельная просьба.

**Что НЕ меняется:** сырая запись XML, создание объекта, идентификатор конфигурации, побайтный круг макета, точечная правка схемы.

**Связанные ADR / KB / архив:** ADR-0030, ADR-0031, архив `2026-12-20-update-form-validate`. База знаний пуста.

### К сведению

- Живой серии у заявки нет.
- Карточки проекта нет — штатно для кита.
- Прежний контроль срезов при создании заявки устарел после ответа про состав свойств; новый контроль срезов замечаний, держащих старт, не нашёл.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и `<!-- slice-gate -->` на месте. `form_mode: n/a`. Несбалансированных fences в design/tasks нет.
- **Layer 2 (Internal Coherence):** PASS; QC отчёт: `reports/quality-control-2026-12-28-2.md` (verdict OK, critical 0, warning 0, suggestion 2). External validity PASS: EC-1 confirmed, fingerprint SIG-1 совпал. User Task Contract pre-check: none. Code-Truth: карточки проекта нет, символов 1С в backticks нет. Precedent: `precedent-documented` — Blast Radius заполнен, MODIFIED `split-form-layout-modes` сужает архивный сценарий «Синоним напрямую не правится» явно. KB Discovery: списка фактов нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions и секций Extend нет. TopicReopen 0, PatchRounds 0.
- **Layer 3 (Problem-Solution Trace):** PASS. 23 сценария названы в `## Slices`. Why покрыт требованиями. implementation-leak в THEN нет. `comment_suffix` пуст при `marker_style: minimal`.
- **Layer 4 (Independent Challenge):** CHALLENGE; отчёт: `reports/design-challenge-2026-12-28.md`; trigger: first-axis и precedent (сужение ADR-0030).
- **Layer 5 (Implementation Readiness):** FAIL; отчёт: `reports/architecture-task-readiness-2026-12-28.md`; trigger: unknown-signature. Маркеров ручной конфигурации не найдено. Блокеры G-R1, G-R2, G-R3; G-R5 вместе с G-R1; G-R4 не блокер.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** `design-challenge@full`, `quality-control@S1+S2+S3`, `task-readiness@all` — первый прогон, кэша нет.
- **reused:** none.
- **escalated:** design-challenge, quality-control, task-readiness.
- **changed_before_verify:** none.
- **series:** живых серий нет, имя узла не найдено.

### Post-challenge classifier

- G1, G3, G4, G5, G6 и G-R1…G-R5 — `implementation_invariant`: правка design/tasks без смены закрытой оси `named-property-scope` и EC-1.
- G2 альтернатива «узкий импорт эталона» не отменяет закрытый состав свойств. План уже выбрал свой скрипт и запрет копировать чужую выгрузку. Альтернатива не идёт в чат; в design фиксируется отказ от полного эталона и от узкого импорта.
- Premise `named-property-scope` не опровергнута. `refuted_premises` не дописывался.
- Decision-карточка не открывается: живая ветвь одна — дописать источник записи и место хозяина внутри уже выбранных калиток.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправной продуктовой развилки после classifier нет. Открытые пункты до дописки: G1 источник записи, G2 отказ от эталона, G3 место хозяина, G4 `git clean` в D5, G5 кодировка и языки, G6 один источник просьбы схемы и макета.

## Источники

- `reports/quality-control-2026-12-28-2.md`
- `reports/design-challenge-2026-12-28.md`
- `reports/architecture-task-readiness-2026-12-28.md`
- Коды: `implementation_invariant`, `precedent-documented`, `external-contract` EC-1 confirmed
