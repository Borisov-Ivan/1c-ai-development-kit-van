---
verify_mode: pre-apply
change: paid-fact-stays-paid
date: 2026-12-17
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
  repair_attempt: 0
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
    proposal.md: "2026-12-17T08:56:27+09:00"
    design.md: "2026-12-17T09:10:01+09:00"
    tasks.md: "2026-12-17T09:09:47+09:00"
    specs/change-marker-placement/spec.md: "2026-12-17T08:56:25+09:00"
    specs/kit-protocol-coherence/spec.md: "2026-12-17T08:56:23+09:00"
    specs/subagent-model-mapping/spec.md: "2026-12-17T08:56:26+09:00"
  last_challenge_at: "2026-12-17T09:07:10+09:00"
  artifact_hashes:
    proposal.md: c0e5b6b724a3aaec955a80e609295c898c10cab5b457020ba3f66f247472c2b8
    design.md: 4ca8eaad4cd4d9594416257af16583de25901d2d9aedd133d148b1bb14bfc3ac
    tasks.md: a86fcb78ffa125b56c4e2cd495d959dd6bc90b7d8ca3f045d7db50ec2aea6166
    tasks.md#normalized: a86fcb78ffa125b56c4e2cd495d959dd6bc90b7d8ca3f045d7db50ec2aea6166
    debug.md#without-slice-gate: d09fceba2af2c9ee189452520f19a9efdc0a6acbf5c8408b44dc2d08b6f8e9f6
    specs/change-marker-placement/spec.md: a35fcd52de86bd43eb730e3c7fee248f0f5bbc5f963fef97587c2d5700703db1
    specs/kit-protocol-coherence/spec.md: dff0f7260e510200e07ce836000a2c7fd6435d7e527793572fdebd46e68d3c9c
    specs/subagent-model-mapping/spec.md: 944bcc37b4878261be8e1496c7ad2ac773f22078492aa94e567b5f33b0517807
    design.md#axis: e5471932cf2db7012868473fbb0b1d74b1d586cbdbc87d9793a9b5f37d61e71f
    design.md#chosen-variant: 06261dda6c18825388d2e429949491668cf99c7a139ee5bf30d5cd55de952fa5
    design.md#chosen-level: 6d974416958d34b9ae037909f3315935f1e10303834b1bf5fc5f2a5368ffe991
    proposal.md#why: 0af636b44db031c2609d4848f3881d29246c4ac9403dfb6eae289504d5c80572
    specs/change-marker-placement/spec.md#requirement:Правка одной строки помечается одним хвостом: ee74ff206147a6e8793f984fcebabb2a03b796fcb02f6a7d9e877f4a3ac2c4c1
    specs/kit-protocol-coherence/spec.md#requirement:Оплаченный факт не открывается снова: 42a4f9d283ac4ef23b8cd6f1fc653451c9c2d2a262ac169c3ab87dc3187be600
    specs/subagent-model-mapping/spec.md#requirement:Голый перехват не держит старшее усилие: c0b8ee99361e223c535549789a9c91e47607d1fe9f3d6f3f8affe9de2f10f3b0
    tasks.md#slice:S1: e6f5ad283c7f67a5dda057c1213345be07b443e5d80cc821bafb573d90c60516
    tasks.md#slice:S2: bd09f2cbc706ff4be080c3d76e2a3858d529cd492b193d63b39d61ed3b1353ac
    tasks.md#slice:S3: 9582c19aa7f979cbb028be946f186c3e390ca01f5d0895f05fe0d37b0f79fce3
  extend_fingerprints:
    "Extend — 2026-12-17": 9c6c22b8f70d7263ed60bbc2189d6975fe775a9458a2ec083ac6dbb5facb81b9
  promise_unchanged: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: 845743b67ef578986f4ddf8c6720c8bd5c491b345ebb43422ca50eb63a69c180
    .cursor/rules/vertical-slices.mdc: 28d39f0daead7bcdf0a6fe38de8ee9bd458898ba2fa2a92b425a92cc442c8d81
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
    .cursor/docs/marker-canon.md: 8ddbdeb27724c7b1cad96a02dfbadfe68188f8c2fec79f16b4f61cc83bb7b279
  check_cache:
    hygiene-checkboxes: 7526919b874871d5d8dca163894327c664a79c5a26f94cf7ff7a225e2819f0be
    slice-gate-markers: 68b36bc6611a6491ac0efb742da74db4abdcdf063a48c1f28ad4954640f85f85
    user-task-contract: b674321e3826f43ad02ea464d995781316f93f16006d8f79bf87b8cba080a17d
    external-contract-schema: ce342b796e36943b2e48ee211dac47e6b64b6fb7e4a8b14e6e1f0b9dc1e63258
    external-validity: ca217d1623bea5af852294de542564eac151c31ffc5345b3f278f4975f9f83cf
    scenario-coverage: 70344e73dfcdaf2c93c4e43c2fa0cd715f204782d7e9ad40292bbadf2a10074c
    code-truth: a0f4274764c36fd096b21974ad230ce51491ad31a038a5d621bf5a1ded8ed113
    precedent-regression: 27d96b4190fa6540a6a10b3e4e1def5dcd8bfbbd5d88e109a9b22b9da1da4dae
    loop-detection: 9cec1a0149954aab2253de75d5766e43812a04daab53ec2493412e0cd277286c
    problem-solution-trace: 89ce04bb312cdefc31f7a83fd629033d544dcefea537c5a268e5e1ac32e02f43
    design-challenge: 082af5a03b1f7ff753b823a67f3bfbdadef206ef7d3d4dc57f81e440176b1334
    task-readiness: 98845bb5164a3d134621f74200fc498fb9ffdea9e6db04b33a5a9c14a0cd4f0e
    premise-reconciliation: afd0f9358c382d75f7cf5d3d3c36545207ca2cb05f764c88879fec1b5df7531c
  invalidation_map:
    scenario-coverage: "обязательная приёмка первого среза сужена до закрытия во втором проходе дописки"
    task-readiness: "изменены приёмка первого среза и сверка строки нескольких срезов"
    design-challenge: "ось менялась в первом проходе и заново одобрена; второй проход разделы решений и контракта поведения не менял"
---

## Резюме для разработчика

paid-fact-stays-paid — можно запускать apply. Код конфигурации не меняется: правятся тексты правил комплекта.

Уже записанный факт не требует ту же работу второй раз. На закрытии заявки при тех же узлах новый файл проверки не создаётся, даже если в старом снимке режим был до разработки, а сейчас после. Пометка правки стоит внутри блока вставки, строка конца сравниваемого метода остаётся как в исходном тексте, а голый перехват при одном месте и известном составе вызова старшее усилие не включает.

Подправил в постановке: обязательная приёмка закрытия — один проход, отдельный запуск при смене режима остался необязательной проверкой.

**Следующий шаг:** `/opsx:apply paid-fact-stays-paid`

Отдельный запуск проверки при смене режима отчёт всё же пишет. Карточка в чате, смысл пометки, порог объёма и старшая модель заявки из нескольких срезов этой правкой не снимаются.

Полный отчёт: `openspec/changes/paid-fact-stays-paid/reports/verification-2026-12-17.md`

## Что меняется в постановке

**Расширение / конфигурация:** код конфигурации не меняется. Меняются тексты правил комплекта в `.cursor/`.

**Точки изменения:**

- Принципы рабочего процесса — одна норма: уже записанный факт не открывает ту же работу снова. Соседи ссылаются на неё и вторую процедуру не держат.
- Вход команды реализации — продолжение той же команды инструкцию заново не читает.
- Закрытие заявки и файл проверки — при совпавших узлах новый файл не создаётся, в том числе если в снимке режим был до разработки, а текущий — после. Отдельный запуск при смене режима отчёт пишет, карточка берёт следующий шаг из текущих отметок.
- Сдача — повтор без нового ответа печатает ту же карточку и второй файл не пишет. Когда сдача стала финальным тестом, сводка кладётся в уже записанный файл один раз.
- Канон пометки — строка конца сравниваемого метода равна исходной. Пометка стоит на добавленной строке внутри блока вставки. Если добавленной строки нет, пара пишется внутрь этого блока. Блок вставки сразу после конца удаления разрешён.
- Таблица усилия — голый перехват не включает старшее усилие, когда место одно и состав вызова известен.

**Что НЕ меняется:** карточка в чате, суждение о смысле пометки, порог объёма, петля приёмки среза, старшая модель заявки из нескольких срезов, хвост на одной добавленной строке вне сравниваемого текста. ADR-0019, ADR-0020, ADR-0021, ADR-0022, ADR-0025, ADR-0003 и ADR-0011 не отменяются.

**Связанные ADR / архив:** ADR-0019 (хвост одной строки, load-bearing, не снимается), ADR-0020 (повторная проверка только при смене узла), ADR-0021 и ADR-0022 (повтор сдачи), ADR-0025 (заявка из нескольких срезов), ADR-0003 (смысл пометки), ADR-0011 (таблица усилия).

### Подправил в постановке

- Обязательная приёмка закрытия сужена до одного прохода: заявку закрывают, новый файл проверки не создаётся. Отдельный запуск при смене режима перенесён в необязательный пункт того же сценария.
- Пара при удалении без добавленной строки стоит внутри блока вставки. Блок сразу после конца удаления разрешён. Если блока нет, он создаётся и содержит только пару.
- Запрет судить то же равенство второй раз записан как обязательная проверка текста, не как необязательный пункт приёмки.
- Сверка строки нескольких срезов больше не ищет карточку и файл сдачи в этой строке.
- Шаг возобновления сдачи тоже не пишет второй файл. В первой скобке заготовки снят пересказ хвоста в строке конца процедуры.

### К сведению

В таблице срезов плана ячейка приёмки первого среза по-прежнему говорит «снова запускает проверку». Обязательный проход в задачах — закрытие без нового файла. Второго обязательного прохода эта ячейка не создаёт.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Хвостовых пробелов 0, ограждений кода 0, маркеров `<!-- slice-gate -->` 3, `<!-- phase-gate -->` 0, приёмок 3, неотмеченных задач 26, отмеченных 0. Автоправки гигиены не применялись.
- **Layer 2 (Internal Coherence):** PASS. Полный контроль `reports/quality-control-2026-12-17-2.md`, вердикт OK, алертов нет. Прежний `reports/quality-control-2026-12-17.md` (acceptance-simplicity-overload) не переиспользован: текст обязательной приёмки изменился. `precedent-documented` (INFO): MODIFIED `change-marker-placement` против архива `openspec/changes/archive/2026-11-10-handoff-empty-explore/specs/change-marker-placement/spec.md` описан в `design.md` § Blast Radius; ADR-0019 load-bearing не снимается. Индекса инвариантов нет. Внешний реестр не заводился: структурированных событий нет. Code-truth: имён процедур конфигурации в постановке нет, `КонецПроцедуры` — ключевое слово языка.
- **Layer 2.5 (Loop Detection):** PASS. `## Slice Gate Decisions` нет, AcceptLoop 0. Секций `## Extend —` одна, она меняла задачи трёх срезов: PatchRounds 1 при пороге 3. TopicReopen 0: темы G1–G6 и замечания готовности названы в этой же секции, повторного раунда после первого упоминания нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт тремя требованиями и их сценариями. Сценарии названы в таблице покрытия `design.md`. Маркеров утечки реализации в THEN нет. Пустой `comment_suffix` при `marker_style: minimal` допустим.
- **Layer 4 (Independent Challenge):** APPROVE. Отчёт `reports/design-challenge-2026-12-17-2.md`, `design_mtime` на момент разбора `2026-12-17T08:57:20+09:00`, `last_challenge_at` — время файла отчёта `2026-12-17T09:07:10+09:00`. Первый прогон `reports/design-challenge-2026-12-17.md` был CHALLENGE (G1–G6, все implementation_invariant, равноправной развилки не было) и закрыт текстом. Поздняя правка `design.md` (mtime `2026-12-17T09:10:01+09:00`) меняла таблицу срезов, критерий и чеклист, не разделы Decisions и Behavior Contract. Хэш оси `e5471932cf2db7012868473fbb0b1d74b1d586cbdbc87d9793a9b5f37d61e71f` остаётся базой. Повторный разбор оси не запускался.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт `reports/architecture-task-readiness-2026-12-17-3.md`, вердикт ГОТОВО, blocking_gaps none, gaps пусты. Триггер: инвалидация текста приёмки первого среза и сверки строки нескольких срезов. Прошлые замечания G1, G2 и G3 закрыты текстом и новым пробелом не стали. Задачи, чей текст с `reports/architecture-task-readiness-2026-12-17-2.md` не менялся, заново не оценивались.

### Каскад дельты

- **verify_depth:** full. Это первый `reports/verification-*.md` по заявке.
- **recomputed:** `scenario-coverage@S1+S2+S3` — текст обязательной приёмки изменился; `design-challenge@axis` — первый проход CHALLENGE, повтор после дописки APPROVE; `task-readiness@S1.accept,S3.2` — текст задач изменился после отчёта готовности с замечанием; `hygiene-checkboxes`, `slice-gate-markers`, `user-task-contract`, `loop-detection`, `problem-solution-trace`, `code-truth`, `precedent-regression`, `external-validity`, `premise-reconciliation` — полный прогон, прошлого снимка не было.
- **reused:** задачи вне дельты готовности — вывод `reports/architecture-task-readiness-2026-12-17-2.md`, без нового пробела. Контроль простоты: `reports/architecture-new-2026-12-16.md` содержит `## Simplicity Check`; режимы design-challenge и task-readiness в перечень этого контроля не входят.
- **escalated:** quality-controller — полный контроль после смены обязательной приёмки; design-challenge — первый прогон и повтор по оси; task-readiness — три прогона по менявшимся задачам. Равноправной развилки нет, карточка выбора не собиралась.

Два внутренних прохода дописки закрыты текстом выбранного пути. Счётчик `repair_attempt` в снимке сброшен в 0, потому что вердикт GO. Журнал дописки — одна секция `debug.md` `## Extend — 2026-12-17`.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Нет. Классификатор первого CHALLENGE отнёс G1–G6 к implementation_invariant. Второй QC снял acceptance-simplicity-overload переносом второго прохода в необязательный пункт. Готовность после замены сверки строки нескольких срезов пробелов не оставила.

## Источники

- `openspec/changes/paid-fact-stays-paid/reports/quality-control-2026-12-17-2.md` — текущий контроль срезов, OK
- `openspec/changes/paid-fact-stays-paid/reports/quality-control-2026-12-17.md` — прежний CRITICAL `acceptance-simplicity-overload`, закрыт текстом
- `openspec/changes/paid-fact-stays-paid/reports/quality-control-2026-12-16.md` — не использовался после дописки
- `openspec/changes/paid-fact-stays-paid/reports/design-challenge-2026-12-17-2.md` — APPROVE
- `openspec/changes/paid-fact-stays-paid/reports/design-challenge-2026-12-17.md` — CHALLENGE, G1–G6
- `openspec/changes/paid-fact-stays-paid/reports/architecture-task-readiness-2026-12-17-3.md` — ГОТОВО
- `openspec/changes/paid-fact-stays-paid/reports/architecture-task-readiness-2026-12-17-2.md` — замечание по сверке строки нескольких срезов, закрыто текстом
- `openspec/changes/paid-fact-stays-paid/reports/architecture-task-readiness-2026-12-17.md` — замечания по шагу возобновления и пересказу хвоста, закрыты текстом
- `openspec/changes/paid-fact-stays-paid/debug.md` — одна секция дописки
