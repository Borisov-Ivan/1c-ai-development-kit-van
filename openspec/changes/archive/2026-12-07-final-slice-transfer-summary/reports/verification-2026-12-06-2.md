---
verify_mode: pre-apply
change: final-slice-transfer-summary
date: 2026-12-06
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
  accepted_tasks: []
  closed_decisions:
    - id: summary_includes_configurator_objects
      summary: "В сводку переноса отдельным пунктом входит объект, который человек создал или изменил в Конфигураторе."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал включать в сводку объекты из Конфигуратора отдельными пунктами."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
    - id: summary_shows_deleted_procedure
      summary: "Удалённая процедура показывается в сводке пунктом «удалить при переносе», без ссылки на строку."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал показывать удалённую процедуру пунктом «удалить при переносе» без ссылки на строку."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
    - id: summary_heading_per_main_configuration
      summary: "Если основных конфигураций больше одной, у каждой свой заголовок с именем. При одной заголовок остаётся «Основная конфигурация»."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал отдельный заголовок у каждой основной конфигурации, когда их больше одной."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
    - id: post_final_fixes_in_summary
      summary: "Правки после финального теста дописываются в карту кода. Обновлённая сводка лежит в отчёте контроля перед выкладкой, в чате одна строка с путём. Файл сдачи финального теста не переписывается."
      closed_at: "2026-12-06T13:56:00+09:00"
      source: verify-user-answer
      confirmed_by: user
      authority: customer-direct
      external_contract_id: EC-1
      premise:
        claim: "Заказчик выбрал писать поздние правки в карту кода и показывать обновлённый список в отчёте контроля перед выкладкой."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
    - id: infobase_settings_in_summary
      summary: "Пункт «настроить в базе» есть в сводке только если такой шаг в заявке был."
      closed_at: "2026-12-06T13:56:00+09:00"
      source: verify-user-answer
      confirmed_by: user
      authority: customer-direct
      external_contract_id: EC-2
      premise:
        claim: "Заказчик выбрал включать шаг настройки в базе, только когда этот шаг в заявке есть."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
  refuted_premises: []
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - id: late_fix_main_config_summary_carrier
      kind: product-fork
      summary: "Куда попадает обновлённый список, если поздняя правка в основной конфигурации, а не в расширении."
  artifacts_mtime:
    proposal.md: "2026-12-06T14:40:52+09:00"
    design.md: "2026-12-06T14:42:59+09:00"
    tasks.md: "2026-12-06T14:43:17+09:00"
    debug.md: "2026-12-06T15:00:19+09:00"
    specs/chat-surface-clarity/spec.md: "2026-12-06T14:40:56+09:00"
  last_challenge_at: "2026-12-06T14:53:54+09:00"
  artifact_hashes:
    proposal.md: "9ae778a8a9cc52bca16c4f501d7a98551faf8047ce522325d95aefd7146b41f6"
    design.md: "64eeb62b5a8e09296cd83a24fe5529147680629a12b2feb1e8afcdb69d2a6b95"
    tasks.md: "ac4c38e9cf6a3b4c5d363d6889c7aef8851b2ea8aede199d99ca92c618d12da8"
    tasks.md#normalized: "ac4c38e9cf6a3b4c5d363d6889c7aef8851b2ea8aede199d99ca92c618d12da8"
    debug.md: "61bc7c6be3bd0cdca0fb8446efb5361a6c9821dab0ee1d5e14df0fd935fb1c36"
    debug.md#without-slice-gate: "61bc7c6be3bd0cdca0fb8446efb5361a6c9821dab0ee1d5e14df0fd935fb1c36"
    specs/chat-surface-clarity/spec.md: "4c4a6dcef5e9328aae3c255fa47b0ed040284686e00609cd0b29ee3909bfaf9b"
    design.md#axis: "d16cde62718cb00c500c7e292193dd6e28a3320492628630813b98ea777a7375"
    design.md#chosen-variant: "c540b24a8e0891e637f5e63178406ee5f829ac698baf76f89736477ea4cd3559"
    design.md#verify-decisions: "32ff5fce4ef0fc42c5908d7251c290a2d55bd2c5c90cbd1a727fbec4fd2ea2dd"
    proposal.md#why: "e9e58ae31a590d8619a62bb0dd76d9d06585a10593ad7819e41e81a985a31c40"
    specs/chat-surface-clarity/spec.md#requirement:На финальном тесте есть сводка переноса: "c9e19638db88a6c22a95dacdc655802128f42f5ca391cb1231ee87e1eb0d8bd1"
    tasks.md#slice:S1: "6d7080f052824087f366128edb6a65dd1c41464177e508582d6adc8de08853e5"
    tasks.md#slice:S2: "cf9d533e94986e7b7718048cf18ce7ee90e309b19b374e5fb2104e922cd0d31d"
  extend_fingerprints:
    "Extend — 2026-12-06": "aa1bf700747d4aa04b1ebedaf1c4eece9256d2642db96e9c7da72b0c979bb81f"
    "Extend — 2026-12-06 repair": "de1202f9e9f95eb3da30fd137a0e028933a4b4e2acd9eb5c9948a314d1f59c09"
  promise_unchanged: []
  external_contract_digest: "e0cec1672aa8a773579822f0c634faf56047cadad9a1967d49e37fda1f55aff4"
  decision_fingerprints:
    summary_includes_configurator_objects: "9f63e1fe797b7a32e6569fcddec18dc84b0bc0b2eeb0192bbff2d176d5c8378d"
    summary_shows_deleted_procedure: "a66fb85b199238a6bb1dac3b355ec23bd2d6c8aeceee617df53531ea99a76390"
    summary_heading_per_main_configuration: "12c68ad36f6cdbb3952974f79b16aa0d7a5436efa486b7e5d91bcfbbfa766b94"
    post_final_fixes_in_summary: "d236874f759bfa41f8a80c2787fd5ea9773634b11463877afe7fa22e292fb28e"
    infobase_settings_in_summary: "cb730b87c2e7f9a08ae4423cc23af44532e37f35197f9edfbc54578c43521315"
  rules_versions:
    .cursor/rules/vertical-slices.mdc: "0738abbc33604efee14a8ba6666d1bea61670eb0e6ac5ee58f350442dc589a17"
    .cursor/rules/code-truth-gate.mdc: "bf8b7f6e9695a9f36b513faff3d9ba78499f283ebf2aa0ef86cacec957b9754f"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/openspec-specs-gate.mdc: "14459abbd63cdd7140cd58b8ac7d0321a563c29999d1e026805e37ec37a76610"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
    .cursor/skills/openspec-verify-change/SKILL.md: "84381ec54e55ed978b06fab3a08ecd50b8101e1947683ffadf20bfc915260469"
  check_cache:
    hygiene-checkboxes: { result: PASS, scope: tasks.md }
    slice-gate-markers: { result: PASS, scope: tasks.md }
    user-task-contract: { result: PASS, evidence: none }
    external-contract-schema: { result: PASS, evidence: "EC-1 and EC-2 confirmed" }
    external-validity: { result: PASS }
    scenario-coverage: { result: WARNING, evidence: "reports/quality-control-2026-12-06-3.md" }
    code-truth: { result: PASS, evidence: "pre-apply, no procedure anchors" }
    precedent-regression: { result: INFO, alert: precedent-documented }
    loop-detection: { result: PASS, AcceptLoop: 0, PatchRounds: 2, TopicReopen: 1 }
    problem-solution-trace: { result: PASS }
    design-challenge: { result: CHALLENGE, report: reports/design-challenge-2026-12-06-3.md }
    task-readiness: { result: PASS, evidence: "not-run-no-trigger" }
    premise-reconciliation: { result: PASS, evidence: "no refutation" }
  invalidation_map:
    hygiene-checkboxes: full
    slice-gate-markers: full
    user-task-contract: full
    external-validity: full
    scenario-coverage: full
    code-truth: full
    precedent-regression: full
    loop-detection: full
    problem-solution-trace: full
    design-challenge: full
    task-readiness: full
    premise-reconciliation: full
---

## Резюме для разработчика

final-slice-transfer-summary — до старта нужен ваш выбор по логике обновлённого списка после финального теста.

Уже зафиксировано: объекты из Конфигуратора входят отдельным пунктом; «удалить при переносе» — только для процедуры, которая была до заявки; у каждой основной конфигурации свой заголовок, когда их больше одной; правки после финального теста дописываются в карту, обновлённый список лежит в отчёте контроля перед выкладкой, в чате одна строка с путём, файл сдачи финального теста не переписывается; пункт «настроить в базе» есть только если такой шаг был.
Новый вопрос: куда попадает этот список, если поздняя правка в основной конфигурации, а не в расширении. Прежние решения не пересматриваются.

**Что решить: где человек увидит список после правки основной конфигурации**

Контроль перед выкладкой по заявке берёт модули только внутри расширения, замечания к основной конфигурации ему запрещены (`review/SKILL.md:96`). Такую правку после финального теста делает обычное ревью заявки, а текст плана запрещает этому ревью печатать список. Строка в карту пишется, обновлённого списка нет, и перенос идёт по файлу финального теста.

- **A. Список в отчёте ревью, которое правку уже сделало.** В чате одна строка с путём, файл сдачи финального теста остаётся прежним. Но список для основной конфигурации может лежать в отчёте ревью, а не только в отчёте контроля перед выкладкой.
- **B. Список по-прежнему только в отчёте контроля перед выкладкой.** Ревью дописывает строку в карту и одной строкой называет этот контроль. Для заявки без расширения контроль пишет список и не останавливается на вопросе, что модулей расширения нет. Но нужен ещё один запуск: если его нет, список останется старым.

**Следующий шаг:** ответьте в чате (A или B). После настоящего ответа шаг называется по таблице глубины для этой дельты: короткая сверка изменённого так и называется; смена формулы, момента правила, порядка шагов или сценария называет полную проверку; починка с прежним результатом называет реализацию.

Полный отчёт: openspec/changes/final-slice-transfer-summary/reports/verification-2026-12-06-2.md#1-где-лежит-обновлённый-список-после-правки-основной-конфигурации

План не меняет конфигурацию 1С. Меняется текст сдачи кита: сводка переноса на финальном тесте и обновлённый список после поздних правок. От выбора зависит, в каком отчёте окажется список, когда правка сделана в основной конфигурации.

## Решения до apply

### 1. Где лежит обновлённый список после правки основной конфигурации

**В чём проблема.** Контроль перед выкладкой по заявке не правит основную конфигурацию, а обычное ревью, которое эту правку делает, список не печатает.

**На что влияет.** Человек переносит заявку по файлу финального теста, в котором поздней правки основной конфигурации нет.

**Если выбрать A / B.** A — список появляется в отчёте того ревью, которое правку уже сделало, но носителей может быть два. B — список остаётся в одном отчёте контроля перед выкладкой, но без ещё одного запуска его не будет.

**Что в тексте сейчас.** `design.md:91` — операционное ревью пишет только строки карты. `design.md:93` — обновлённая сводка пишется в отчёт контроля перед выкладкой, в чате одна строка с путём, файл сдачи финального теста не переписывается. `tasks.md:141` повторяет запрет печатать сводку в операционном ревью. Контроль перед выкладкой по заявке берёт `.bsl` только внутри расширения; модули вне расширения — контекст, замечания по ним запрещены (`review/SKILL.md:96`). После финала кит предлагает этот контроль, когда охват маркеров — расширение или смесь (`openspec-apply-change/SKILL.md:431`). Для заявки только по основной конфигурации этот шаг не предлагается.

**Что предлагает план.** Поздняя правка дописывается строкой в `reports/code-map.md`. Обновлённый список обещан в отчёте контроля перед выкладкой. Для правки основной конфигурации этот отчёт не возникает, а ревью, которое правку делает, список печатать не должно.

**Почему это развилка.** Обе ветви оставляют уже сказанное: строка в карте, в чате одна строка с путём, файл сдачи финального теста не переписывается. Они расходятся в том, чей отчёт держит список и нужен ли второй запуск.

**Варианты решения.**

- **A. Список в отчёте ревью, которое правку уже сделало.** Когда ревью после финального теста записало строки «После финального теста», оно же кладёт обновлённый список в свой отчёт. В чате одна строка с путём. Для разработчика: правка в `tasks.md` S2.1 п.5 и S2.2 п.4, запрет «ревью список не печатает» снимается только в этом случае. Для того, кто переносит: список есть сразу, но он может лежать и в отчёте ревью, и в отчёте контроля перед выкладкой.
- **B. Список по-прежнему только в отчёте контроля перед выкладкой.** Ревью пишет строку карты и одной строкой называет следующий запуск контроля. Контроль пишет список и для заявки без расширения, не спрашивая про пустой охват. Для разработчика: кроме S2 затрагиваются шаги охвата и вопроса в скилле ревью, которых сейчас нет в области заявки. Для того, кто переносит: список один, в прежнем отчёте; если второй запуск пропустить, список останется текстом финального теста.

**Что изменится после выбора.** В постановке будет назван отчёт, где человек видит обновлённый список после правки основной конфигурации. Файл сдачи финального теста по-прежнему не переписывается. Запись ответа идёт отдельным шагом доработки постановки, не правкой кода 1С.

**Источники** *(техническое):* G13, `reports/design-challenge-2026-12-06-3.md` § Architectural alternatives. EC-1 не закрывается и не переоткрывается.

## Что доработать в постановке

Ждёт ответа на развилку выше. Вместе с записью ответа, без нового вопроса:

- **Порядок строк карты.** Каждый запуск ревью дописывает свой блок с датой в конец карты. Первая запись удаления — первая по порядку файла, иначе процедура, созданная внутри заявки, может получить пункт «удалить при переносе».
- **Виды точек.** «Процедура» в сводке — любой вид, кроме блока модуля: процедура, функция, обработчик, перехват. Иначе удалённый перехват не получит пункт «удалить при переносе».
- **Строка без перечня.** Сравнивать текст процедур модуля до и после правки, не только заголовки. Если сравнить нельзя — строка «перенести модуль целиком», чтобы вызов не остался после удалённой функции.
- **Признак «финальный тест уже был».** Нет открытых рабочих задач по определению сдачи — секция «После финального теста», иначе «До финального теста». Ссылкой, без второй копии определения.
- **Кто пишет сценарий правки до финала.** Сценарий «Правка ревью до финального теста» привязать к срезу ревью, который эту секцию карты пишет.
- **Длинная сводка в чате.** Потолок короткой секции чата не должен срезать сводку финального теста: оговорка в самопроверке реализации и в правиле длины чата.

## Что меняется в постановке

**Расширение / конфигурация:** конфигурация 1С не меняется. Меняется текст сдачи кита.

**Точки изменения:**

- `.cursor/docs/opsx-output-style.md` — сводка на финальном тесте и оговорка короткой карты.
- `.cursor/rules/chat-output-budget-full.mdc` — сводка финального теста вне потолка короткой сдачи.
- `.cursor/skills/openspec-apply-change/SKILL.md` — строки карты и сводка на финальном тесте.
- `.cursor/skills/review/SKILL.md` — секции карты до и после финального теста; место обновлённого списка зависит от выбора выше.
- `.cursor/rules/code-truth-gate.mdc` — сверка «удалено» с журналом кода.
- `.cursor/rules/vertical-slices.mdc` — одна фраза в строке конечной карточки.
- `openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md` — сводка финального теста выходит за потолок короткой сдачи.

**Что остаётся как есть:** фраза места, основные тесты, вопрос про архив отдельным сообщением, накопительная карта с номерами задач, короткая карта на промежуточной сдаче, файл сдачи финального теста после поздних правок.

**Связанные ADR / архив:** ADR-0001 (уточнение, статус Load-Bearing не снимается), ADR-0002 (охват разбора остаётся в карте), архив `2026-10-27-slice-handoff-final-tests`.

### К сведению

- Пять формулировок задач (порядок пункта, зависимость, вид точки в строке ревью) вид результата не меняют и дописываются вместе с ответом.
- Слова «в Конфигураторе» описывают строку сводки. Создавать объект метаданных в этой заявке не нужно.
- Отпечатки решений в прошлом отчёте считались другой склейкой. В этом снимке склейка — идентификатор, время закрытия и источник подряд, без разделителя.

## Технический аудит (для движка OpenSpec)

- verify_depth: full. Ось `design.md#axis` разошлась со снимком `verification-2026-12-06.md` (0ec3a380… → d16cde62…): после ответа заказчика сменились Decisions и Behavior Contract, добавлен срез S2 и сценарий. Класс «замена значения» не присвоен.
- repair_attempt: 1. Тихий repair по `design-challenge-2026-12-06-2.md` уже записан (`debug.md` § Extend — 2026-12-06 repair). Второй repair (G1, G6, G7, G11 и WARNING контроля срезов) не запускался: в том же проходе есть продуктовая развилка, у неё приоритет. `decision_round` остаётся 1. `confirmed_by` / `confirmation` не менялись.
- Layer 1 Hygiene: PASS. Чекбоксы на месте, маркеры срезов после приёмки, пустых буллетов нет. `form_mode: n/a`.
- Layer 2 External validity: PASS. EC-1 и EC-2 `confirmation: confirmed`, `parity: matches`, отпечатки сигналов совпали с журналом (sig-post-final `1d443e83…`, sig-infobase `ccbf96f5…`). Парные `closed_decisions` с `closed_at` не раньше сигнала. `external_contract_digest` — SHA-256 двух строк `EC-<n>|<parity>|<confirmation>|<source_fingerprint>`, перевод строки между ними. Второго сигнала по тем же EC нет.
- Slice coherence: `reports/quality-control-2026-12-06-3.md`, Verdict WARNING. 8b PASS. WARNING 1 `scenario-forward-dependency`: сценарий «Правка ревью до финального теста» привязан к S1, пишет его S2. WARNING 2 `slice-completeness-gap`: потолок ~7 пунктов секции чата не снят для длинной сводки. «Требует решения: Нет». В чат эти пункты не выносились.
- User Task Contract: none. «Конфигуратор» — описание строки сводки, не поручение создать объект.
- Code-Truth: PASS. pre-apply, закрытых задач нет, `openspec/project.md` нет, процедурных якорей в `src/` нет.
- Precedent: дельта только ADDED. Индекса базы знаний нет. ADR-0001 Load-Bearing, Supersedes не ставится. Blast Radius заполнен. INFO `precedent-documented`.
- Layer 2.5: PASS. `## Slice Gate Decisions` нет, AcceptLoop 0. PatchRounds 2 (две секции `## Extend —` меняли задачи S1/S2) < `acceptance_loop_max` 3. TopicReopen: G6, G7, G11 = 1 (после первого упоминания их снова задела только секция repair). G13 — первое упоминание, в счёт не входит. Порог «оставить текст или переписать срез» не сработал. Находка того же номера в `design-challenge-2026-12-06-3.md` ещё не является раундом дописки.
- Layer 3: PASS. Why покрыт требованием «На финальном тесте есть сводка переноса». Новый сценарий имеет WHEN/THEN и назван в матрице. Привязка сценария к чужому срезу — WARNING слоя 2, не дыра THEN. Маркеров implementation-leak в THEN нет.
- Layer 4: CHALLENGE, `reports/design-challenge-2026-12-06-3.md`, confidence high, design_mtime 2026-12-06T14:42:59+09:00. Post-challenge classifier:
  - G2, G3, G4, G5, G8, G9, G10, G12 — закрыты текстом.
  - G1, G6, G7, G11 — сужение, `implementation_invariant`. Repair отложен до ответа: смешанный отчёт, decision важнее.
  - G13 — новый, обе ветви живые и расходятся в носителе и моменте. Обе сохраняют EC-1. `supersedes` нет: это не «да/нет поверх закрытого». В чат ушла одна карточка.
  - Живой файл сводки и сборка по git отклонены: `reopen-blocked: post_final_fixes_in_summary` и запрет обхода файлов. Ось Option A не меняется.
  - Premise reconciliation: якоря ведут на зеркало `design.md#Решения verify (зафиксировано)`. Отчёт предпосылки не опровергает. `refuted_premises` не пополнялся.
  - `last_challenge_at` обновлён: CHALLENGE ушёл в чат.
- Layer 5: PASS, not-run-no-trigger. Нет неизвестного перехвата, неподтверждённого вызова платформы и неизвестной сигнатуры. «В Конфигураторе» — предмет сводки. `manual-config-incomplete` не ставился. После ответа, если снова изменятся задачи, триггер переоценить.
- `open_decision_id` остаётся null: открытая тема не `EC-*`. Она записана в `open_known_questions` и в `debug.md`.
- Рецепт `decision_fingerprints`: SHA-256 UTF-8 от склейки `id + closed_at + source` без разделителя, после нормализации LF и снятия хвостовых пробелов. С прошлой формулой в `verification-2026-12-06.md` не сравнивать.

## Источники

- `openspec/changes/final-slice-transfer-summary/reports/quality-control-2026-12-06-3.md` — WARNING, решения заказчика не требует.
- `openspec/changes/final-slice-transfer-summary/reports/design-challenge-2026-12-06-3.md` — CHALLENGE, G13 в чат, G1/G6/G7/G11 отложены.
- `openspec/changes/final-slice-transfer-summary/reports/design-challenge-2026-12-06-2.md` — вход уже выполненного repair.
- `openspec/changes/final-slice-transfer-summary/reports/quality-control-2026-12-06-2.md` — вход уже выполненного repair.
- Отчёт готовности задач не создавался.
- Алерты: `precedent-documented`, `scenario-forward-dependency`, `slice-completeness-gap`. `manual-config-incomplete` не ставился. `external-contract-second-signal` нет. `user-task-contract-violation` нет.
