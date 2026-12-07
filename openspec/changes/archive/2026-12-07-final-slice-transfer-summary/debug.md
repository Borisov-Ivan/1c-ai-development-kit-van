# Debug — final-slice-transfer-summary

## Verify decision ledger

```yaml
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
  - id: post_final_summary_printed_in_chat
    summary: "Когда работа закончена, в чате виден сам список «Что переносить». Тот же текст сохраняется в отчёте шага, который дописал правки. Файл сдачи финального теста не переписывается. Список после правки основной конфигурации печатает ревью, которое правку сделало."
    closed_at: "2026-12-06T20:05:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    authority: customer-direct
    external_contract_id: EC-1
    premise:
      claim: "Заказчик заменил строку с путём на сам список в чате и копию в отчёте этого шага."
      anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
  - id: no_slice_question_on_create
    summary: "При создании заявки вопрос принять, поправить или пересобрать нарезку не задаётся. Нарезка принимается сразу. Если она не годится, один раз пересобирается без вопроса."
    closed_at: "2026-12-06T20:05:00+09:00"
    source: user-extend-confirm
    confirmed_by: user
    authority: customer-direct
    external_contract_id: EC-3
    premise:
      claim: "Заказчик попросил убрать вопрос о нарезке при создании заявки и оставить это в заявке сводки переноса."
      anchor: "openspec/changes/final-slice-transfer-summary/design.md#Решения verify (зафиксировано)"
open_decision_id: null
decision_round: 2
decision_round_max: 2
verify_depth: full
assumptions_accepted: []
open_known_questions: []
refuted_premises: []
```

## External Contract Ledger

```yaml
external_contract:
  - id: EC-1
    topic:
      capability: chat-surface-clarity
      anchor: "сводка переноса после финального теста"
      axis: timing
      reference: "правки после финального теста дописываются в карту кода; обновлённый список печатается в чате шага, который их дописал, и сохраняется в отчёте этого шага; файл сдачи финального теста не переписывается"
    source: "entry-point:/opsx:extend@2026-12-06T13:56:00+09:00"
    authority: customer-direct
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: "2026-12-06T20:05:00+09:00"
    confirmed_by: user
    signals:
      - id: sig-post-final
        kind: customer-return
        primary_event_id: answer-1b-2026-12-06
        primary_event_at: "2026-12-06T13:06:00+09:00"
        source_fingerprint: "1d443e83b2510f0529214c83e5de0954fbeab16742bb8e0523108ad89236205d"
      - id: sig-post-final-chat-list
        kind: customer-return
        primary_event_id: answer-list-in-chat-2026-12-06
        primary_event_at: "2026-12-06T20:05:00+09:00"
        source_fingerprint: "75182f50219d3f91c9bc17a41144bd5e707e2ceff40c48212ca8ab77115d9c5b"
  - id: EC-3
    topic:
      capability: kit-protocol-coherence
      anchor: "вопрос о нарезке при создании заявки"
      axis: absence
      reference: "вопрос принять, поправить или пересобрать нарезку не задаётся; нарезка принимается сразу"
    source: "entry-point:/opsx:extend@2026-12-06T20:05:00+09:00"
    authority: customer-direct
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: "2026-12-06T20:05:00+09:00"
    confirmed_by: user
    signals:
      - id: sig-no-slice-question
        kind: customer-return
        primary_event_id: answer-keep-slice-rule-2026-12-06
        primary_event_at: "2026-12-06T20:05:00+09:00"
        source_fingerprint: "75182f50219d3f91c9bc17a41144bd5e707e2ceff40c48212ca8ab77115d9c5b"
  - id: EC-2
    topic:
      capability: chat-surface-clarity
      anchor: "пункт настройки в базе"
      axis: absence
      reference: "пункт «настроить в базе» есть только если шаг в заявке был"
    source: "entry-point:/opsx:extend@2026-12-06T13:56:00+09:00"
    authority: customer-direct
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: "2026-12-06T13:56:00+09:00"
    confirmed_by: user
    signals:
      - id: sig-infobase
        kind: customer-return
        primary_event_id: answer-2a-2026-12-06
        primary_event_at: "2026-12-06T13:06:00+09:00"
        source_fingerprint: "ccbf96f5b416b682b414532047aa2e5632f1b4aa7349592c31cc290c31e89c60"
```

## Extend — 2026-12-06

- Источник: `--from-verify` `reports/verification-2026-12-06.md`, ответ заказчика 1B и 2A, подтверждение брифа «да».
- Architect Gate: `reports/architecture-extend-coherence-2026-12-06.md`
- Темы: EC-1 (G7), EC-2 (G8). Уточнения без нового номера решения: G1, G2, G3, G4, G5, G6, G9, G10.
- Что изменено:
  - `proposal.md` — Why, результат, что меняется, область, критерии: поздние правки и шаг базы.
  - `specs/chat-surface-clarity/spec.md` — требование и сценарии: создана и удалена, шаг базы, блок модуля, расширения, правка после финального теста, имя каталога над `cf`.
  - `design.md` — решения 2–6, контракт поведения, срезы S1 и S2, зеркало ответов.
  - `tasks.md` — уточнены S1.2, S1.3, S1.6, S1.10, S1.11; добавлен срез S2.
- Узлы: `proposal.md#why`; `design.md#axis` (решения и контракт поведения); `design.md#chosen-variant` (Option A сохранён, дописан абзац); `design.md#verify-decisions`; `specs/chat-surface-clarity/spec.md#requirement:На финальном тесте есть сводка переноса` (сценарии добавлены); `tasks.md#slice:S1`; новый узел `tasks.md#slice:S2`.
- Disposition: G7 принят как запись в карту и сводка в отчёте контроля (вариант A сверки границ, без нового вопроса). G8 принят с условием «если шаг был». G1–G6, G9, G10 приняты как уточнение текста. C1 не оставлен открытым.
- Класс изменения: не замена значения. Меняется момент сборки сводки и добавлены сценарии.
- Следующий шаг: полная проверка постановки.

## Extend Coherence Audit — 2026-12-06

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-06.md`
- Решение пользователя: accepted recommendations — место обновлённой сводки взято из уже данного ответа (отчёт контроля, в чате строка с путём), второй срез записан без нового вопроса.

## Extend — 2026-12-06 repair

- Источник: repair-from-verify, `reports/design-challenge-2026-12-06-2.md` и `reports/quality-control-2026-12-06-2.md`.
- Architect Gate: не требовался
- Темы: G2, G6, G7, G10, G11, G12. Повтор без нового номера: предупреждение единственного хозяина фразы в задаче скилла реализации.
- Что изменено:
  - `proposal.md` — область: правило сверки символов; пункт про строку ревью до финального теста.
  - `specs/chat-surface-clarity/spec.md` — фраза и сценарий «Правка ревью до финального теста».
  - `design.md` — решения 2, 4 и 6, контракт поведения, срез, риски, зеркало: сверка удаления, вид точки, строка без перечня, секция «До финального теста», когда пишется сводка контроля. Фраза про потолок итога контроля переписана. Ограничение «не обходом файлов» отделено от ответа заказчика.
  - `tasks.md` — S1.2, S1.6, S1.10, S1.11, S1.12, S2.1, S2.2; обязательные пункты приёмки говорят, что открывается правило, а не готовая карточка; маркеры срезов стоят после приёмки.
  - `debug.md` — якоря трёх ранних решений переведены на раздел зеркала.
- Узлы: `design.md#axis`; `design.md#verify-decisions`; `specs/chat-surface-clarity/spec.md#requirement:На финальном тесте есть сводка переноса`; `tasks.md#slice:S1`; `tasks.md#slice:S2`; `proposal.md` область и что меняется.
- Disposition: G2, G6, G7, G10, G11, G12 приняты как уточнение текста внутри уже выбранного пути. Ось и ответы заказчика не менялись.
- Класс изменения: не замена значения. Добавлен сценарий ревью до финального теста.
- Следующий шаг: проверка постановки продолжается в том же проходе.

## Extend — 2026-12-06 chat-list

- Источник: `--from-verify` `reports/verification-2026-12-06-2.md`, ответ заказчика «список в чате, копия в отчёте», подтверждение брифа «да», затем выбор оставить вопрос о нарезке в этой заявке.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-06-2.md`
- Темы: EC-1 (второй сигнал, часть «в чате одна строка с путём» заменена), EC-3 (новый), G13, G1, G6, G7, G11. Предупреждения контроля срезов без номера контракта: привязка сценария ревью до финала и потолок короткой секции.
- Что изменено:
  - `proposal.md` — результат, Why, что меняется, область, критерии, решения: список в чате; вопрос о нарезке как вторая цель.
  - `specs/chat-surface-clarity/spec.md` — абзац и сценарий правки после финального теста; сценарий правки основной конфигурации.
  - `specs/kit-protocol-coherence/spec.md` — новое требование: нарезка без вопроса.
  - `design.md` — цели, границы, решения 4–7, контракт поведения, радиус, срезы S1–S3, зеркало.
  - `tasks.md` — S1.2, S1.3, S1.6, S1.7, S1.10, S1.11; S2 переписан; добавлен срез S3.
- Узлы: `proposal.md#why`; `design.md#axis`; `design.md#verify-decisions`; `specs/chat-surface-clarity/spec.md#requirement:На финальном тесте есть сводка переноса`; `specs/kit-protocol-coherence/spec.md#requirement:При создании заявки нарезка принимается без вопроса`; `tasks.md#slice:S1`; `tasks.md#slice:S2`; новый узел `tasks.md#slice:S3`.
- Disposition: список в чате принят. Вопрос о нарезке оставлен в этой заявке вопреки рекомендации вынести его: риск записан, это вторая цель без общей приёмки со сводкой. G1, G6, G7, G11 и оба предупреждения контроля срезов записаны в текст решения 6 и задач, без нового вопроса.
- Класс изменения: не замена значения. Меняется, кто печатает список и что видно в чате; добавлены сценарии и вторая область требований.
- Следующий шаг: полная проверка постановки.

## Extend Coherence Audit — 2026-12-06 chat-list

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: scope-violation
- Отчёт: `reports/architecture-extend-coherence-2026-12-06-2.md`
- Решение пользователя: рекомендацию вынести вопрос о нарезке отклонил — оставить в этой заявке отдельной частью, риск записан. Список в чате и уточнения карты записаны в том же проходе.

## Threshold stop — 2026-12-06

- Вопрос: оставить текст или переписать срезы.
- Ответ заказчика: оставить текст.
- Слова заказчика рядом с ответом: в первую очередь важны объекты; описание краткое, чтобы ориентироваться; полную карту излагать не надо. С записанным контрактом это уже совпадает: объекты отдельным пунктом, у пункта одно предложение, блок карты на финальном тесте не печатается.

## Extend — 2026-12-06 list-visible

- Источник: repair-from-verify, `reports/design-challenge-2026-12-06-4.md` и `reports/quality-control-2026-12-06-4.md`. Заказчик перед этим оставил текст правил сводки.
- Architect Gate: не требовался
- Темы: G13, G14.
- Что изменено:
  - `design.md` — фраза плана перехода: список печатается в чате шага и в отчёте этого шага, старый файл сдачи не переписывается.
  - `proposal.md` — в область добавлен короткий текст бюджета, который применяется всегда.
  - `tasks.md` — S2.2 называет случай «замечаний нет»; S2.4 и S2.6 называют оба файла бюджета.
- Узлы: `tasks.md#normalized`. Разделы решений и контракта поведения не менялись. Обязательные пункты приёмки не менялись. Новых сценариев нет.
- Disposition: G13 и G14 приняты как уточнение уже записанного результата «список в чате». G1 и G7 не трогались: заказчик оставил этот текст. G15, G16, G17 не трогались: вопрос из трёх кнопок уже снят задачей, проверка после списка задач остаётся, остановка сообщением уже записана.
- Класс изменения: не замена значения. Дописаны места, где список объектов не должен сжиматься в одну строку.
- Следующий шаг: короткая сверка изменённого.
## Slice Gate Decisions

### Slice S1 — Сводка переноса на финальном тесте (2026-12-07)
Срез: S1 — Сводка переноса на финальном тесте
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-07.md

### Slice S1 — Сводка переноса на финальном тесте (2026-12-07)
Срез: S1 — Сводка переноса на финальном тесте
Решение: отложено до финального теста
Обоснование: приёмка не отмечена; общий тест остаётся на конце.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-07.md

### Slice S2 — Правки перед выкладкой попадают в сводку (2026-12-07)
Срез: S2 — Правки перед выкладкой попадают в сводку
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S2.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-07.md

### Slice S2 — Правки перед выкладкой попадают в сводку (2026-12-07)
Срез: S2 — Правки перед выкладкой попадают в сводку
Решение: отложено до финального теста
Обоснование: приёмка не отмечена; общий тест остаётся на конце.
Изменения tasks: нет (S2.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-07.md

### Slice S3 — Нарезка при создании заявки без вопроса (2026-12-07)
Срез: S3 — Нарезка при создании заявки без вопроса
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Это финальный тест: открытых рабочих задач срезов нет.
Изменения tasks: нет (S3.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S3-2026-12-07.md

### Slice S1 — Сводка переноса на финальном тесте (2026-12-07)
Срез: S1 — Сводка переноса на финальном тесте
Решение: принят
Обоснование: без замечаний; основной тест был на карточке финального теста
Изменения tasks: приёмка отмечена [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-07.md

### Slice S2 — Правки перед выкладкой попадают в сводку (2026-12-07)
Срез: S2 — Правки перед выкладкой попадают в сводку
Решение: принят
Обоснование: без замечаний; основной тест был на карточке финального теста
Изменения tasks: приёмка отмечена [x]
Связанный отчёт: reports/slice-acceptance-S2-2026-12-07.md

### Slice S3 — Нарезка при создании заявки без вопроса (2026-12-07)
Срез: S3 — Нарезка при создании заявки без вопроса
Решение: принят
Обоснование: без замечаний
Изменения tasks: приёмка отмечена [x]
Связанный отчёт: reports/slice-acceptance-S3-2026-12-07.md

### Slice S4 — Карточка в сообщении с кнопками (2026-12-07)
Срез: S4 — Карточка в сообщении с кнопками
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Это финальный тест: открытых рабочих задач срезов нет.
Изменения tasks: нет (S4.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S4-2026-12-07.md

### Slice S4 — Карточка в сообщении с кнопками (2026-12-07)
Срез: S4 — Карточка в сообщении с кнопками
Решение: принят
Обоснование: без замечаний
Изменения tasks: приёмка отмечена [x]
Связанный отчёт: reports/slice-acceptance-S4-2026-12-07.md

## Extend Coherence Audit — 2026-12-07

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-07.md`
- Решение пользователя: accepted recommendations — дописать текст сдачи в эту заявку новым срезом, подписи S1–S3 не снимать

## Extend — 2026-12-07

- Источник: постановка из чата исследования, бриф дополнения подтверждён заказчиком
- Что добавлено: сообщение сдачи с кнопками содержит место, состав и шаги; на финале там же сводка и проверки отложенных срезов; повторный запуск без ответа показывает эту карточку; заголовок — фраза места
- Disposition: accepted
- Темы: EC-1
- Architect Gate: `reports/architecture-extend-coherence-2026-12-07.md`
- Узлы: `proposal.md` (Why, What Changes п.13, критерии приёмки, Impact, capabilities); `design.md` (решение 8, Behavior Contract п.5 и п.8, Blast Radius, срез «Карточка в сообщении с кнопками», Primary acceptance, матрица); `specs/chat-surface-clarity/spec.md` (фраза в требовании сводки, MODIFIED «Сдача называет состав среза и основные тесты», сценарии повторного запуска и сводки в сообщении с кнопками); `tasks.md` (срез S4)
- Следующий шаг: `/opsx:verify final-slice-transfer-summary`

## External Contract Ledger

```yaml
external_contract:
  - id: EC-1
    topic:
      capability: chat-surface-clarity
      anchor: "Requirement: Сдача называет состав среза и основные тесты"
      axis: visible-result
      reference: "сообщение сдачи с кнопками содержит место, состав и шаги"
    source: "entry-point:/opsx:extend@2026-12-07T10:11:00+09:00"
    authority: customer-direct
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: "2026-12-07T10:11:00+09:00"
    confirmed_by: user
    primary_event_id: extend-2026-12-07-acceptance-card
    primary_event_at: "2026-12-07T10:11:00+09:00"
    source_fingerprint: "7b095876e4d4172c22eb1edba00725376228592d45faaee11913f6ee2e8597ae"
    signals:
      - id: sig-1
        kind: customer-correction
        primary_event_id: extend-2026-12-07-acceptance-card
        primary_event_at: "2026-12-07T10:11:00+09:00"
        source_fingerprint: "7b095876e4d4172c22eb1edba00725376228592d45faaee11913f6ee2e8597ae"
```

## Extend — 2026-12-07 repair

- Источник: `--from-verify` `reports/quality-control-2026-12-07.md`, `reports/design-challenge-2026-12-07.md`
- Architect Gate: не требовался
- Темы: G18, G19, G20, G22
- Что изменено:
  - `design.md` — решение 8 и пункт 8 контракта: фраза места всегда первая строка, повтор только печатает и читает сводку из текущей карты; Blast Radius честно называет дополнение требования сдачи; у среза карточки зависимость от сводки; в матрицу внесены четыре прежних сценария сдачи
  - `tasks.md` — в открытый срез карточки дописаны пункты задач и сверка четырёх прежних сценариев; обязательная приёмка не менялась
  - `proposal.md` — в пункт 13 и в область дописано, что повтор печатает карточку и не пишет второй файл сдачи
- Узлы: `design.md#axis` (решение 8 и пункт 8 контракта); `tasks.md#slice:S4`; `tasks.md#normalized`; `proposal.md` пункт 13
- Disposition: G18, G19, G20, G22 приняты как уточнение уже записанного результата. G21 не тронут: номер соглашения эта починка не переписывает. G1, G7, G13, G15, G16, G17 не тронуты.
- Класс изменения: не замена значения. Нового сценария нет. Обязательная приёмка среза карточки не менялась.
- Следующий шаг: повторная сверка изменённого

## Verify repair — slice acceptance

- Дата: 2026-12-07
- Alerts: `slice-accept-not-self-achievable`, `slice-incomplete`, `undeclared-dependency`, `accept-bullets-missing-scenario`, `rework-risk`
- Files: `tasks.md` (срез карточки), `design.md` (срезы, матрица, радиус), `proposal.md` (пункт 13, область)
- Подписанные срезы не менялись. Новая приёмка не добавлялась.
