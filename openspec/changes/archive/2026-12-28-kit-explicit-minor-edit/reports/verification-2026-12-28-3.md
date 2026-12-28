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
    - S2.1
    - S2.2
    - S2.3
    - S2.4
    - S2.5
    - S2.6
    - S2.7
  closed_decisions:
    - id: named-property-scope
      summary: "отдельная просьба меняет любое уже существующее свойство, если новый идентификатор не нужен и способ записи известен точно"
      closed_at: "2026-12-28"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "заказчик просил менять синоним или параметр метаданных без выгрузки тысяч файлов"
        anchor: "openspec/changes/kit-explicit-minor-edit/reports/architecture-2026-12-28-kit-user-override.md"
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-28T11:42:29"
    design.md: "2026-12-28T11:43:00"
    tasks.md: "2026-12-28T11:43:20"
    debug.md: "2026-12-28T11:43:59"
    specs/explicit-named-edit/spec.md: "2026-12-28T11:42:36"
    specs/split-form-layout-modes/spec.md: "2026-12-28T11:42:38"
  last_challenge_at: "2026-12-28T11:53:04+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 5370e9d482c9d74979488997ca598efa3cac853980884a294334f6f5d34cd17b
    design.md: 303041e8638ada12f0359db1d3c03ae238e4af79ee24d45b1606eeb23d51e064
    tasks.md: 8216ac8d422802452224ecd87e0add5751bf2a1a723774ad32134ff6f06ace79
    debug.md: 401d65c81b7b77dba2353493edf17bc90dc08821abb42499a6c18154bf9e20f2
    debug.md#without-slice-gate: 3438d3c603bcccaf1dfcc77abf7ad07978b48de99e2ca22a1fa042321f2cd45f
    tasks.md#normalized: a14201d4679a349a24f47a9b04c030b08d45abef00198f8008feaef8f4bc6bc9
    specs/explicit-named-edit/spec.md: 8b3182fc0a2f0d008fb8de6becfdc43e4e5d3e5549b51c574dc58b08276f4424
    specs/split-form-layout-modes/spec.md: 5187bc4b37868021dbcfc3418ce5cd2c58d76ff5d0b3fc1ce357104d1a9e117a
    design.md#axis: fb6199fda1dfa556a09529fafe886778ab6e0fb1731ba9e1f83fe0e1edb20b40
    design.md#open-question:Нет открытых продуктовых развилок.: d98999e463b1d1ce846e8e70728a755767154bd1c8b4c43e957bdbc0e21bca3e
    proposal.md#why: 3a21ebdddfbd4936e697e2f5d199e0c14055738d3cadb9ae8a8f6fad82ef91d1
    specs/explicit-named-edit/spec.md#requirement:Без явной просьбы запреты записи остаются: 6051513ff82a590d806cafc971144717a4ffe6adcfdcf064df5c87c75fedd92d
    specs/explicit-named-edit/spec.md#requirement:Идентификатор конфигурации кит не создаёт: 0ff5dc27971bbc0fb0888b85b580534423be2e77cb8da19cd41b133a5ee016ad
    specs/explicit-named-edit/spec.md#requirement:Названное существующее свойство меняется только по отдельной просьбе: 1c6ab3cce3851829a45482c3f7534357522a80c7a8a75c87bbcb8ff50d1b926d
    specs/explicit-named-edit/spec.md#requirement:Отдельная просьба меняет синоним существующего объекта: 428a0d7dbae89044841a7a5005e6969fe7afcd631c27b01ca59222518930345f
    specs/explicit-named-edit/spec.md#requirement:Явная просьба восстанавливает названные пути из git: fcae23b60c248d76fef25b71b7b6b9d8e82816750119d2e0e5eeb56be8d51116
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных: 65d10f5a71740c59cefe351170e11ce2bd09f39bf4b27054de5e07c9a2fccc9c
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет инструментами kit: 7cef6f4bda82d13853de0e969e4cdfb56cb5b77b439f520a2c10c0259039bb79
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит схему компоновки: 102dd08373c180706ffa4b758f45c074d715a85c1f9a67b52031986f2120d1a6
    tasks.md#slice:S1: 73cb859b58855ecf89682079f0a69be949a046efdafb420676da2ceb5270c52f
    tasks.md#slice:S2: 8ab1ad4581e12dd6e69e36ddc3722450b2bc18e5bc6c18c12bc95fbfecad1697
    tasks.md#slice:S3: bd96557bb1aff1527a1067df1cb8f886e42fb1647068795c8f20dadec42b855f
    design.md#chosen-level: absent
    design.md#chosen-variant: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 77bc9823ca11ea490593409e8a14393473ffe721f651a42281cfa31d2ba45a97
    extend-2: 1a155e38e5d7f64d54c80bd2c398460bbff3dd9a0c2767a23cb6ccb9d8a82515
    extend-3: f37287df8be2b0a2c42a34925535c0d08d4a27eb1bfbd333b6702500c3d4953a
    extend-4: 11f76752e3e6e1161967a855a7e7d077f57e83df06fda2451be4fa9cd96d2e9a
    extend-5: 1ce13785ad2736d26fed9eb5a2bdee61c4ba796e0689d069c8602e91e78c5472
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
      report: reports/design-challenge-2026-12-28-4.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-28-3.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-28-4.md
      result: FAIL
  invalidation_map:
    design-challenge: axis-hash-changed after user-extend; full review
    quality-control: S3 title and wording changed; S1 and S2 reused
    task-readiness: S3 property tasks changed; unknown data contract
---

## Резюме для разработчика

kit-explicit-minor-edit — apply пока нельзя: каталог записи свойства в задаче навыка не узнаёт целое число, а несколько уже выбранных отказов не записаны как наблюдаемый ход.

**Следующий шаг:** постановка дописывается в этом же запуске, без отдельного вопроса.

План по-прежнему держит узкие калитки. Обязательный пример третьего среза — синоним существующего отчёта. Идентификатор конфигурации кит не создаёт.

## Что доработать в постановке

### Рекомендации

- **Целое число:** в задаче навыка число узнаётся только «с одним разделителем», в решении уже сказано «целое или десятичное». Задачу выровнять с решением.
- **Слово «напрямую» рядом с именем свойства:** просьба, которая называет свойство и значение, открывает калитку свойства. Просьба править форму, макет или схему напрямую по-прежнему свойство не открывает.
- **Путь к файлу:** человек называет объект, как в приёмке. Если путь не назван, ищется единственный файл; несколько кандидатов — один вопрос. Скрипт по-прежнему получает путь.
- **Имя иного свойства:** кроме «синоним» имя берётся как узел в файле. Несовпадение — файл не меняется.
- **Латинский идентификатор:** неизвестный канон, файл не меняется. Это уже есть в решении; то же записать в требование.

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита, не выгрузка 1С.

**Точки изменения:** правила записи и новый навык свойств. Этот отчёт фиксирует состояние до дописки.

**Что НЕ меняется:** сырая запись XML, создание объекта, пол идентификатора, побайтный круг макета, точечная правка схемы, обязательный пример — синоним.

**Связанные ADR / KB / архив:** ADR-0030, ADR-0031, архив `2026-12-20-update-form-validate`. База знаний пуста.

### К сведению

- У отчёта раскладки срезов нет секции сравнения простоты. На запуск это не влияет.
- Живой серии у заявки нет. Карточки проекта нет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три `<!-- slice-gate -->` на месте. `form_mode: n/a`. Несбалансированных fences в design/tasks нет.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-28-3.md` OK. Опора на прошлый контроль среза S1 и S2: `reports/quality-control-2026-12-28-2.md`. S3 пересчитан. External validity PASS: EC-1 confirmed, второго сигнала нет. User Task Contract pre-check: none. Code-Truth: карточки проекта нет, путей cf/cfe нет, фантомов процедур нет. Precedent: `precedent-documented` (Blast Radius на MODIFIED архивного требования и сужение ADR-0030). Подсказка S-3 старт не держит.
- **Layer 2.5 (Loop Detection):** PASS. AcceptLoop S1=1, S2=1, S3=0. PatchRounds S3=2 (один раунд автодописки прошлого запуска + user-extend). TopicReopen < 2.
- **Layer 3 (Problem-Solution Trace):** PASS. 23 сценария названы в `## Slices`. Why покрыт требованиями. implementation-leak нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт `reports/design-challenge-2026-12-28-4.md`. trigger: axis-hash-changed. Открыты G11, G12, G13, G14. G1–G10 и G-R6–G-R8 закрыты текстом. Класс — implementation_invariant, не смена закрытой оси. `last_challenge_at` обновлён: разбор выполнен.
- **Layer 5 (Implementation Readiness):** FAIL. Отчёт `reports/architecture-task-readiness-2026-12-28-4.md`. trigger: unknown data contract. Блокер G-R9: S3.1 не узнаёт целое число. Маркеров ручной конфигурации нет.

### Каскад дельты

- **verify_depth:** full
- **changed_before_verify:** debug.md#without-slice-gate, design.md#axis, specs requirements идентификатора и синонима, specs границы «напрямую», tasks.md#normalized, tasks.md#slice:S3
- **recomputed:** design-challenge full; quality-control S3; task-readiness S3
- **reused:** quality-control S1 и S2
- **escalated:** design-challenge, quality-control, task-readiness
- **series:** живых серий нет
- **premise:** named-property-scope не опровергнута. Новые отчёты после прошлого снимка не содержат Premise conflicts.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправной продуктовой развилки нет. Открытые пункты чинятся допиской уже выбранного пути. Этот файл — состояние до дописки и не переписывается.

## Источники

- `reports/quality-control-2026-12-28-3.md`
- `reports/design-challenge-2026-12-28-4.md`
- `reports/architecture-task-readiness-2026-12-28-4.md`
- `reports/verification-2026-12-28-2.md`
- Коды: `implementation_invariant`, `precedent-documented`, EC-1 confirmed, G-R9, G11, G12, G13, G14
