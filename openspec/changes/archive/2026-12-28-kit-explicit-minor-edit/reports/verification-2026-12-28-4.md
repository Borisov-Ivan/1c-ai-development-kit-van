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
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
  closure_rounds:
    - round: 1
      items: [G-R9, G11, G12, G13, G14]
      closed_at: design.md D3 Behavior Contract 2 4 5; оба spec; tasks.md S3.1 S3.2 S3.4 S3.5 S3.8 S3.10 S3.accept
      progressed: true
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
    proposal.md: "2026-12-28T12:00:48"
    design.md: "2026-12-28T12:01:01"
    tasks.md: "2026-12-28T12:01:59"
    debug.md: "2026-12-28T12:01:30"
    specs/explicit-named-edit/spec.md: "2026-12-28T12:01:09"
    specs/split-form-layout-modes/spec.md: "2026-12-28T12:01:11"
  last_challenge_at: "2026-12-28T11:53:04+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: 08dd79962fb49cc6b73c876b636bc38025ff10926d0beed600dd22e7f65708d3
    design.md: 2c2ba79bb11659b1b9e0333725781d2ea33a7d52f04d6b3cdaf1ab73541a9ffc
    tasks.md: 1bf17c9af5062e95b66a2de0b3286a7a26169e44bce88f2c3f4421768ef0d1c6
    debug.md: 9d54844ff8e486e053d02faa97c9a48b50000626d376df25703d1eedb47dae59
    debug.md#without-slice-gate: fb7ffc02a629c08ac36aeeb9c854dbea412fd190662f4cede019f1e94ef35856
    tasks.md#normalized: 9e7c98dd5d482eb64d1b23bb7a7f52230125330c5e21fec055ee6327924e578d
    specs/explicit-named-edit/spec.md: 5a4ffd91a2dbb1bd75ef9265011c5560726c8b995a053d901ba00ccc923c74e0
    specs/split-form-layout-modes/spec.md: 1388acf5666f0da101c68d0f87c7c881a84a1e14fa3fc3e2aec1d1eb2d0f6d0a
    design.md#axis: 0d200b46521ab699df56d68aeaa2ff6a081cd5458e1958d3cdd7b2c38e1f9680
    design.md#open-question:Нет открытых продуктовых развилок.: d98999e463b1d1ce846e8e70728a755767154bd1c8b4c43e957bdbc0e21bca3e
    proposal.md#why: 3a21ebdddfbd4936e697e2f5d199e0c14055738d3cadb9ae8a8f6fad82ef91d1
    specs/explicit-named-edit/spec.md#requirement:Без явной просьбы запреты записи остаются: 6051513ff82a590d806cafc971144717a4ffe6adcfdcf064df5c87c75fedd92d
    specs/explicit-named-edit/spec.md#requirement:Идентификатор конфигурации кит не создаёт: 0ff5dc27971bbc0fb0888b85b580534423be2e77cb8da19cd41b133a5ee016ad
    specs/explicit-named-edit/spec.md#requirement:Названное существующее свойство меняется только по отдельной просьбе: 8d766d898ad724ed6490b284adcdda7773d1227fb51808e6ca9838cebb4f9c67
    specs/explicit-named-edit/spec.md#requirement:Отдельная просьба меняет синоним существующего объекта: 27ce4cd5093fc36c75c00d0ca410fd3998e6c31bf673b5e823d5ba90f4c2b075
    specs/explicit-named-edit/spec.md#requirement:Явная просьба восстанавливает названные пути из git: fcae23b60c248d76fef25b71b7b6b9d8e82816750119d2e0e5eeb56be8d51116
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных: 57b595e5e54308c6d615d266ccc53a3a287597577583b90986d88285581c0a5a
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет инструментами kit: 7cef6f4bda82d13853de0e969e4cdfb56cb5b77b439f520a2c10c0259039bb79
    specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит схему компоновки: 102dd08373c180706ffa4b758f45c074d715a85c1f9a67b52031986f2120d1a6
    tasks.md#slice:S1: 73cb859b58855ecf89682079f0a69be949a046efdafb420676da2ceb5270c52f
    tasks.md#slice:S2: 8ab1ad4581e12dd6e69e36ddc3722450b2bc18e5bc6c18c12bc95fbfecad1697
    tasks.md#slice:S3: e6094f14deed55ba8ab596a38fbe7c826fe95e938d9ade864a42a783d64b6164
    design.md#chosen-level: absent
    design.md#chosen-variant: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 77bc9823ca11ea490593409e8a14393473ffe721f651a42281cfa31d2ba45a97
    extend-2: 1a155e38e5d7f64d54c80bd2c398460bbff3dd9a0c2767a23cb6ccb9d8a82515
    extend-3: f37287df8be2b0a2c42a34925535c0d08d4a27eb1bfbd333b6702500c3d4953a
    extend-4: 11f76752e3e6e1161967a855a7e7d077f57e83df06fda2451be4fa9cd96d2e9a
    extend-5: 1ce13785ad2736d26fed9eb5a2bdee61c4ba796e0689d069c8602e91e78c5472
    extend-6: ad7638046cb6193acad87eadf23a18ecc7dcc746030ea50abbf6341f2128174e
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
      report: reports/design-challenge-2026-12-28-5.md
      result: APPROVE
    quality-control:
      report: reports/quality-control-2026-12-28-4.md
      result: OK
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-28-5.md
      result: PASS
  invalidation_map:
    design-challenge: look on nodes changed by repair; full review was reports/design-challenge-2026-12-28-4.md
    quality-control: S3 scenario titles changed; S1 and S2 reused
    task-readiness: S3 catalog and observable outcomes changed
---

## Резюме для разработчика

kit-explicit-minor-edit — можно запускать apply.

По явной просьбе кит возвращает названные файлы из git, правит схему и макет прежним инструментом и меняет названное существующее свойство объекта. Обязательный пример — синоним отчёта. Идентификатор конфигурации кит не создаёт.

**Следующий шаг:** `/opsx:apply kit-explicit-minor-edit`

Целое число в свойстве пишется как число. Просьба назвать свойство и значение меняет только его, даже со словом «напрямую». Просьба править форму, макет или схему напрямую это свойство не открывает.

Полный отчёт: openspec/changes/kit-explicit-minor-edit/reports/verification-2026-12-28-4.md

## Что меняется в постановке

**Расширение / конфигурация:** репозиторий кита, не выгрузка 1С.

**Точки изменения:**

- Правила записи и запрета создания объектов — узкие разрешения: восстановление названных путей, свойство существующего объекта.
- Навыки схемы и макета — прежний инструмент, без выгрузки всей конфигурации.
- Новый навык свойств — названное существующее свойство, синоним как пример.

**Что НЕ меняется:** сырая запись XML, создание объекта, пол идентификатора, побайтный круг макета, точечная правка схемы, реквизит, состав и имя.

**Связанные ADR / KB / архив:** ADR-0030 сужается задачей третьего среза. ADR-0031 сохраняется. Архив `2026-12-20-update-form-validate`. База знаний пуста.

### К сведению

- У отчёта раскладки срезов нет секции сравнения простоты. На запуск это не влияет.
- Поиск файла по имени объекта записан в решении, приёмке и задаче навыка. В общем требовании свойства его можно дописать позже: исход тот же.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три `<!-- slice-gate -->` на месте. `form_mode: n/a`. Несбалансированных fences в design/tasks нет.
- **Layer 2 (Internal Coherence):** PASS. QC: `reports/quality-control-2026-12-28-4.md` OK. Опора на прошлый контроль среза S1 и S2: взят прошлый результат `reports/quality-control-2026-12-28-3.md`, новый полный контроль с нуля не создавался. 26 сценариев названы в `## Slices`. External validity PASS: EC-1 confirmed. User Task Contract: none. Code-Truth: карточки проекта нет, фантомов процедур нет. Precedent: `precedent-documented`.
- **Layer 2.5 (Loop Detection):** PASS. AcceptLoop S1=1, S2=1, S3=0. PatchRounds S3=3 (прошлый авторемонт, user-extend, этот круг). TopicReopen < 2.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт. implementation-leak нет.
- **Layer 4 (Independent Challenge):** APPROVE. Полный разбор: `reports/design-challenge-2026-12-28-4.md` (CHALLENGE, trigger axis-hash-changed). Взгляд на изменённые узлы: `reports/design-challenge-2026-12-28-5.md` (APPROVE, trigger auto-repair-rule-changed). Открытых разрывов нет. `last_challenge_at` остаётся меткой полного разбора.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт `reports/architecture-task-readiness-2026-12-28-5.md`. G-R9 закрыт текстом. Маркеров ручной конфигурации нет.

### Каскад дельты

- **verify_depth:** full
- **changed_before_verify:** debug.md#without-slice-gate, design.md#axis, specs идентификатора, specs примера синонима, specs границы «напрямую», tasks.md#normalized, tasks.md#slice:S3
- **kit-written nodes:** debug.md#without-slice-gate (extend-6), design.md#axis, specs названного свойства, specs примера синонима, specs границы «напрямую», tasks.md#normalized, tasks.md#slice:S3
- **было → стало (правило решения не сменилось):** род числа в задаче навыка: «число с одним разделителем» → «целое или десятичное с одним разделителем», как уже было в D3
- **правило дописано и просмотрено взглядом:** исход «напрямую» рядом с названным свойством; поиск единственного файла; имя иного свойства как узел в файле; отказ латинскому идентификатору
- **recomputed:** design-challenge look; quality-control S3; task-readiness S3
- **reused:** quality-control S1 и S2
- **escalated:** design-challenge, quality-control, task-readiness
- **series:** живых серий нет
- **premise:** named-property-scope не опровергнута
- **unreviewed:** нет

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Равноправной продуктовой развилки нет. Пункты G-R9, G11, G12, G13, G14 закрыты текстом и подтверждены взглядом.

## Источники

- `reports/quality-control-2026-12-28-4.md`
- `reports/design-challenge-2026-12-28-4.md`
- `reports/design-challenge-2026-12-28-5.md`
- `reports/architecture-task-readiness-2026-12-28-5.md`
- `reports/verification-2026-12-28-3.md`
- Коды: `implementation_invariant`, `precedent-documented`, EC-1 confirmed
