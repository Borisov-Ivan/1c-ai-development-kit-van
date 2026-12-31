---
verify_mode: pre-apply
change: kit-skill-read-limit
date: 2026-12-31
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: WARNING
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 3
  closure_rounds:
    - round: 1
      progressed: true
      closed:
        - item: G2
          where: "design Decision 8, Risks, Open Questions, proposal Decisions п.4"
        - item: G3
          where: "design Decision 8: уникальный ход сначала остаётся у хозяина"
        - item: G4
          where: "design Decision 6, Behavior Contract п.6, spec «Пустой отказ дочитывает тело протокола», tasks S1.10–S1.12, S1.accept"
        - item: G6
          where: "design Decision 8: пересказ, не-исключение, единственная копия хода"
        - item: readiness-G1
          where: "tasks S1.9 ссылается на D4, D5 и Behavior Contract п. 8"
        - item: readiness-G2
          where: "design Decision 5: реализацию ужимать после проверки"
    - round: 2
      progressed: true
      closed:
        - item: G5
          where: "Goal, proposal Acceptance Criteria п.2, spec «Протокол команды читается одним вызовом», tasks S1.2, S1.7, S1.accept, Decision 8 дожим реализации"
    - round: 3
      progressed: true
      closed:
        - item: G1
          where: "design «Бюджет чтения»: 9649 = 4083 + 5566, сумма пулов 27744"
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
    proposal.md: "2026-12-31T12:50:28"
    design.md: "2026-12-31T12:57:32"
    tasks.md: "2026-12-31T12:50:40"
    debug.md: "2026-12-31T13:00:24"
    specs/command-skill-read/spec.md: "2026-12-31T12:50:30"
    specs/kit-protocol-coherence/spec.md: "2026-12-31T11:50:36"
  last_challenge_at: "2026-12-31T12:33:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: a054421373a2048470520481b9b8439d9d580eb3604049055f70cbeca70ea5d7
    design.md: 9ac81077d2519e821e75708c6624997d0940957f692cee8a6e6edebce31cd926
    tasks.md: 7dd3e6c3816c74b1f197b42fecc11cf6b01466b7575d34640c0d342ee2f03b2d
    debug.md: 4b5e4a97bda483103ef664743724db5daf0ff9312fea450d875f476264c7c2ee
    debug.md#without-slice-gate: fa5a9300b1d6b813daec8da6b87463e8f777cdff3d447ab79e3a6860a034935d
    tasks.md#normalized: 7dd3e6c3816c74b1f197b42fecc11cf6b01466b7575d34640c0d342ee2f03b2d
    specs/command-skill-read/spec.md: 7b2150751150f842508c7a404f8f23bf916b5cbda5a5b89e711b595f04dce6db
    specs/kit-protocol-coherence/spec.md: f06374b9a6d327f80f5c84f89efdb4067ca86393d0327a49b996e7a33a57e415
    design.md#axis: ec9708319e2d0ec16edbdbe932400b16fc1517d64cf52cf1c119445062e7c162
    design.md#chosen-variant: c32b906218339b7c4f341a006a43d1d479c92d30e47028ec972f7afb80d6c026
    design.md#open-question:Нет продуктовых развилок. Если после снятия пересказов файл не читается или запас меньше 10 тысяч, дожим идёт по Decision 8: на месте, без выноса таблицы и цикла.: 25139226c7a13767b4161d479437bc7ce065a124481e696b231933a856fa0418
    proposal.md#why: 7afdcbbdbc91bc25a2fb9f47053d5cd5166ac2f1977fe264477cf34d98eebaba
    specs/command-skill-read/spec.md#requirement:Глубина и закрытие списка читаются вместе с шагами: 7c81201936c62ac9c2650740bb4b15094976fc2a065a58d88d627266b6b93273
    specs/command-skill-read/spec.md#requirement:Протокол команды читается одним вызовом: 76d689b6e82efbe4832900ae176aa1af937a77dd551ca838db8d71aeb70713d0
    specs/command-skill-read/spec.md#requirement:Пустой отказ дочитывает тело протокола: e339980ff394a97d19ba60bdffd37ac8f21f615822dfb9b83882b7eaac2732d9
    specs/kit-protocol-coherence/spec.md#requirement:Хозяин правила читается без внутренних пересказов: 82f9c44c4f37e17dca2c70bf472c18241073dfe4e28e0665092bfc95807ad6da
    tasks.md#slice:S1: cdd532bb66a7f815ddb04c12cad1029f753e83f3bf65552079b6bd4df2f9958c
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 8b576fb3535b7e865c287db860711b46c68949c0a18fe5a0abca234a7edcf4f3
    extend-2: 1b9f627971f6b893ab002650c5a0b73474f6f0a813a5131f70fa047494d315b5
    extend-3: 6975119c1a6320b452e0337e628192f83b4af92b0eae2e19a482b9cada6ca3be
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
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
      report: reports/design-challenge-2026-12-31.md
      result: CHALLENGE
    design-challenge-glance-1:
      report: reports/design-challenge-2026-12-31-2.md
      result: CHALLENGE
    design-challenge-glance-2:
      report: reports/design-challenge-2026-12-31-3.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-31.md
      result: OK
      reused: true
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-31.md
      result: WARNING
  invalidation_map:
    design-challenge: auto-repair-rule-changed; two glances; arithmetic closed without a third glance
    quality-control: scenario titles unchanged; Primary unchanged; reused
    task-readiness: no new task ids; citation and order closed by text
  changed_before_verify: []
  kit_written_nodes:
    - proposal.md Decisions п.4, What Changes п.4, Capabilities, Scope п.3, Acceptance Criteria п.2 и п.6
    - design.md#axis
    - design.md#Бюджет чтения
    - specs/command-skill-read/spec.md#requirement:Пустой отказ дочитывает тело протокола
    - specs/command-skill-read/spec.md#requirement:Протокол команды читается одним вызовом
    - tasks.md#slice:S1
    - tasks.md#normalized
---

## Резюме для разработчика

kit-skill-read-limit — можно запускать apply.

План ужимает протоколы проверки и реализации на месте. Таблица глубины и цикл закрытия списка остаются в том же файле. Если файл всё же не открывается целиком, страховка дочитывает тело с начала файла.

Подправил в постановке: записан бюджет символов, дожим срабатывает и при запасе меньше 10 тысяч, страховка читает тело с начала, реализацию ужимают после проверки и оставляют место под будущую дописку качества.

**Следующий шаг:** `/opsx:apply kit-skill-read-limit`

Снятие пересказов может не дать нужный запас само по себе: тогда ужатие продолжается на месте, исключения и единственную копию хода оставляют целиком. Запас реализации после ужатия должен покрыть будущую дописку открытой заявки качества.

Полный отчёт: openspec/changes/kit-skill-read-limit/reports/verification-2026-12-31-2.md

Первый отчёт этого запуска зафиксирован до дописки: `reports/verification-2026-12-31.md`. Этот файл — итог после закрытия списка.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Правки только в текстах кита.

**Точки изменения:**

- `.cursor/skills/openspec-verify-change/SKILL.md` — снять внутренние пересказы; таблица глубины и цикл закрытия остаются.
- `.cursor/skills/openspec-apply-change/SKILL.md` — один местный шаг печати сдачи и ссылки на `.cursor/docs/opsx-output-style.md` §5.2.
- `.cursor/rules/command-skill-gate.mdc` — пустой отказ дочитывает тело протокола с начала файла.
- `.cursor/rules/session-discipline.mdc` и `.cursor/docs/delivery-integrity.md` — та же страховка, без второй процедуры.

**Что НЕ меняется:** исходы глубины, закрытия списка и состав карточки сдачи; путь читателей таблицы; код конфигурации 1С; открытая заявка `quality-gate-before-final-slice`.

**Связанные ADR / архив:** ADR-0024, ADR-0044, ADR-0045, ADR-0046, ADR-0047, ADR-0021, ADR-0022; архивы `2026-12-26-kit-skill-collapse` и `2026-12-26-kit-verify-redundancy`. Подход их не отменяет.

### Подправил в постановке

- Бюджет чтения: протокол проверки 114036, цель не длиннее 90000, снять не меньше 24036. После таблицы 9649 = хозяева 4083 + поздние абзацы 5566. Сумма смешанных пулов 27744.
- Дожим срабатывает и когда запас меньше 10 тысяч, не только когда файл не читается. Уникальный ход сначала остаётся у хозяина.
- Страховка: куски идут с начала файла; хвост и шаблоны шаги не заменяют.
- Реализацию ужимают после проверки. Запас больше 7 тысяч и больше объёма будущей дописки качества. Если не хватает, сначала повтор состава, затем приложение выгрузки.

### К сведению

- Прочие протоколы команд уже ниже лимита: создание 58033, ревью 52317, архив 48554, дополнение 47424, исследование 35789. В правку размера не входят.
- Постоянный контекст на момент замера около 19,8 КБ при потолке 34 КБ.
- Заявка вне живой серии.
- Сумма пулов 27744 не обещает снять ровно столько: внутри пулов остаётся уникальный ход. Приёмка по-прежнему требует запас не меньше 10 тысяч и дожим на месте, если запаса нет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы `[ ]` на месте. `<!-- slice-gate -->` есть. `form_mode: n/a`. Несбалансированных ограждений в proposal/design/tasks нет.
- **Layer 2 (Internal Coherence):** PASS после дописки. QC переиспользован: `reports/quality-control-2026-12-31.md`, вердикт OK, 9/9, названия сценариев и Primary не менялись. Внешняя валидность PASS: реестра нет, событий из закрытого перечня нет. User Task Contract pre-check: none. Code-truth: карточки проекта нет, имён процедур 1С нет, пути кита на диске есть. Precedent: дельты только ADDED; `## Blast Radius` заполнен; архивные контракты расширяются, не отменяются. Прежние WARNING про ссылку S1.9 и порядок Decision 5 закрыты текстом.
- **Layer 2.5 (Loop Detection):** PASS. Три секции `## Extend — 2026-12-31` с одним источником `verification-2026-12-31.md` — один раунд запуска. TopicReopen 0. PatchRounds не набирает порог 3. `S1.accept` остаётся `[ ]`.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 9 сценариев названы в `## Slices`. Новых сценариев нет. `comment_suffix` пустой при `marker_style: minimal`.
- **Layer 4 (Independent Challenge):** CHALLENGE. Полный разбор `reports/design-challenge-2026-12-31.md` вернул CHALLENGE. Взгляд 1 `reports/design-challenge-2026-12-31-2.md` закрыл G2, G3, G4, G6 и оставил G1, G5. Взгляд 2 `reports/design-challenge-2026-12-31-3.md` закрыл G5 и оставил G1 на несходящихся числах; те же замером он дал сходящееся разбиение 9649 = 4083 + 5566 и сумму 27744. Эти числа записаны в бюджет. Третьего взгляда нет: предел двух взглядов исчерпан. Наблюдаемое правило не сменилось. Classifier перевёл все пункты в repair. Проход закрытия подтвердил текст. Формула старта разрешает работу. `last_challenge_at` остаётся меткой полного разбора `2026-12-31T12:33:00`. Взгляд сам APPROVE не возвращал.
- **Layer 5 (Implementation Readiness):** WARNING. Отчёт `reports/architecture-task-readiness-2026-12-31.md`. Критерий 7 OK. G1/G2 готовности закрыты текстом S1.9 и Decision 5. Новых задач нет. Блокирующих GAP нет.

### Проход закрытия

По каждому изменённому узлу: пункт закрыт названным местом; новая норма не спорит с действующими требованиями дельты и с ADR-0024, ADR-0044, ADR-0045, ADR-0046, ADR-0047, ADR-0021, ADR-0022; остальные места плана говорят то же. Таблица глубины и цикл закрытия не выносятся.

- **G1.** `design.md` «Бюджет чтения». Сверка: Goal запаса 10 тысяч, Primary, S1.6, Decision 8.
- **G2.** Decision 8, Risks, Open Questions, proposal Decisions п.4. Сверка: Primary уже требовал запас не меньше 10 тысяч.
- **G3.** Decision 8. Сверка: S1.3 и S1.4 оставляют хозяина целиком.
- **G4.** Decision 6, Behavior Contract п.6, требование и сценарий страховки, S1.10–S1.12, optional S1.accept. Сверка: proposal What Changes п.4, Scope п.3, Acceptance Criteria п.6.
- **G5.** Goal, Acceptance Criteria п.2, требование «Протокол команды читается одним вызовом», сценарий «Реализация читается с запасом», S1.2, S1.7, S1.9, Decision 8. Сверка: заявку `quality-gate-before-final-slice` не правят.
- **G6.** Decision 8. Сверка: S1.3 и S1.4 не укорачивают исключения и цикл.
- **Готовность.** S1.9 → D4, D5, Behavior Contract п. 8. Decision 5: сначала проверка, потом реализация.

Пары «было → стало» при том же правиле:

- Дожим проверки: было «только если файл не читается» → стало «если файл не читается или запас меньше 10 тысяч». Исход Primary тот же.
- Страховка: было «тело кусками» → стало «тело кусками с начала файла, хвост и шаблоны шаги не заменяют». Исход тот же: дочитывается тело протокола.
- Порядок: было «реализацию ужимать до правки проверки желательно после проверки» → стало «реализацию ужимать после проверки». Порядок среза тот же.
- Запас реализации: было «больше 7 тысяч» → стало «больше 7 тысяч и больше объёма будущей дописки качества». Порог «больше 7 тысяч» сохранён, добавлено место под уже названную дописку.
- Бюджет: было 5508 / 27686 / 811 → стало 5566 / 27744 / 816 с переводами строк. Разбиение 9649 = 4083 + 5566. Дефицит по-прежнему 24036, сумма пулов по-прежнему больше дефицита.

Круг продвинулся: открытых пунктов, державших старт, стало ноль.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** design-challenge@change — first-axis; два взгляда `auto-repair-rule-changed`.
- **reused:** quality-control@S1 — названия сценариев и Primary те же.
- **escalated:** нет после закрытия. Третий взгляд не назначался.
- **серия:** имени заявки в живых сериях нет.
- **changed_before_verify:** пусто. Узлы, которые кит дописал, перечислены в `kit_written_nodes`.
- **файлы разбора:** полный — `reports/design-challenge-2026-12-31.md`; взгляды — `reports/design-challenge-2026-12-31-2.md`, `reports/design-challenge-2026-12-31-3.md`. Непросмотренных узлов после записи чисел нет.
- **дешёвые сверки после дописки:** гигиена PASS; внешний контракт PASS; 9 сценариев связаны со срезом; имена сценариев совпадают.

### Авто-исправлено (Layer 1)

mechanical-замечаний не обнаружено.

### Развёрнутые карточки развилок

Равноправных путей нет. Все пункты закрыты текстом внутри выбранного ужатия на месте.

## Источники

- `reports/verification-2026-12-31.md`
- `reports/quality-control-2026-12-31.md`
- `reports/design-challenge-2026-12-31.md`
- `reports/design-challenge-2026-12-31-2.md`
- `reports/design-challenge-2026-12-31-3.md`
- `reports/architecture-task-readiness-2026-12-31.md`
- Алерты: закрытые G1–G6; readiness G1/G2 закрыты текстом.
