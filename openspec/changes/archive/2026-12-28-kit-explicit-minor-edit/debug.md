# Debug

## Verify decision ledger

### 2026-12-28 — пакет развилок

- id: named-property-scope
  choice: B
  premise:
    claim: заказчик просил менять синоним или параметр метаданных без выгрузки тысяч файлов; вариант «только комментарий» оставлял остальные уже существующие поля ручными
    anchor: openspec/changes/kit-explicit-minor-edit/reports/architecture-2026-12-28-kit-user-override.md
  result: отдельная просьба меняет любое уже существующее свойство названного объекта, если для правки не нужен новый идентификатор конфигурации и способ записи этого свойства известен точно. Свойство, значение, разметку и идентификатор кит не выдумывает. Если способ записи неизвестен, файл не меняется. Реквизит, тип, состав и имя остаются закрытыми, как было сказано в вопросе.
  confirmed_by: user
  confirmed_at: 2026-12-28T10:09:00+09:00

## External Contract Ledger

```yaml
external_contract:
  - id: EC-1
    topic:
      capability: explicit-named-edit
      anchor: platform-generated-identifier
      axis: absence
      reference: kit-never-generates-platform-uid
    authority: customer-direct
    source: entry-point:/opsx:new@2026-12-28T09:07:00+09:00
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: 2026-12-28T09:07:00+09:00
    confirmed_by: user
    signals:
      - id: SIG-1
        kind: policy-change
        primary_event_id: chat-t3u-uid-floor
        primary_event_at: 2026-12-28T09:07:00+09:00
        source_fingerprint: 728c7dc3873d509c15156598a69eb2945aea27f23f53e9c78839419115ba1d20
```

Зеркало указания: запрет остаётся на случаи, когда конфигурация должна сгенерировать идентификатор. Кит никогда не делает это за неё сам.

## Slice Gate Decisions

### Slice S1 — Явная просьба восстанавливает названные файлы из git (2026-12-28)
Срез: S1 — Явная просьба восстанавливает названные файлы из git
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-28.md

### Slice S1 — Явная просьба восстанавливает названные файлы из git (2026-12-28)
Срез: S1 — Явная просьба восстанавливает названные файлы из git
Решение: отложено до финального теста
Обоснование: ответ «3» на сдаче; приёмка не отмечена; общий тест остаётся на конце заявки.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-28.md

### Slice S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов (2026-12-28)
Срез: S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Приёмка S1 отложена до финального теста.
Изменения tasks: нет (S2.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-28.md

### Slice S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов (2026-12-28)
Срез: S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов
Решение: отложено до финального теста
Обоснование: ответ «3» на сдаче; приёмка не отмечена; общий тест остаётся на конце заявки.
Изменения tasks: нет (S2.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-28.md

### Slice S3 — Отдельная просьба меняет названное существующее свойство объекта (2026-12-28)
Срез: S3 — Отдельная просьба меняет названное существующее свойство объекта
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Приёмки S1 и S2 отложены до финального теста.
Изменения tasks: нет (S3.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S3-2026-12-28.md

### Slice S1 — Явная просьба восстанавливает названные файлы из git (2026-12-28)
Срез: S1 — Явная просьба восстанавливает названные файлы из git
Решение: принят
Обоснование: ответ «1» на финальном тесте; замечаний нет.
Изменения tasks: S1.accept = [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-28.md

### Slice S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов (2026-12-28)
Срез: S2 — Явная просьба правит схему и макет без выгрузки тысяч файлов
Решение: принят
Обоснование: ответ «1» на финальном тесте; замечаний нет.
Изменения tasks: S2.accept = [x]
Связанный отчёт: reports/slice-acceptance-S2-2026-12-28.md

### Slice S3 — Отдельная просьба меняет названное существующее свойство объекта (2026-12-28)
Срез: S3 — Отдельная просьба меняет названное существующее свойство объекта
Решение: принят
Обоснование: ответ «1» на финальном тесте; замечаний нет.
Изменения tasks: S3.accept = [x]
Связанный отчёт: reports/slice-acceptance-S3-2026-12-28.md

## Knowledge extraction — 2026-12-28

- Состояние: No candidates after filters
- Отчёты обследования описывают кит до этой заявки. Якоря procedure / event-name / metadata-object / query-pattern в `src/` нет: конфигурация 1С не обследовалась.
- Кандидат «просьба напрямую не открывает синоним» из `reports/exploration-2026-12-28-kit-override-exceptions.md` текущим текстом правил не подтверждается: отдельная просьба уже меняет названное свойство. Не записан.
- Остальные наблюдения обследования покрыты ADR-0054 и спеками, отдельным фактом не стали.

## Extend — 2026-12-28

- Источник: `--from-verify` `reports/verification-2026-12-28.md` (repair-from-verify).
- Темы: G1 источник записи свойства; G2 отказ от эталонного редактора; G3 место хозяина restore; G4 очистка неотслеживаемых в D5; G5 кодировка и языки; G6 один источник просьбы схемы и макета.
- Что изменено: `design.md` D2, D3, D5, Behavior Contract 5, Implementation Options, Existing Mechanisms, Risks. `tasks.md` S1.1, S1.3, S2.1, S2.7, S3.1, S3.2, S3.3.
- Disposition: G1 accepted, G2 accepted (свой скрипт, эталон не копируется), G3 accepted, G4 accepted, G5 accepted, G6 accepted. Закрытая ось состава свойств и EC-1 не менялись.
- Узлы: `design.md#axis` (D2, D3, D5, Behavior Contract 5); `tasks.md#slice:S1`; `tasks.md#slice:S2`; `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: не требовался (уточнение уже выбранных калиток, не смена подхода).
- Следующий шаг: взгляд на изменённые узлы, затем итог проверки.

## Extend — 2026-12-28 (круг 2)

- Источник: `--from-verify` `reports/verification-2026-12-28.md`; взгляд `reports/design-challenge-2026-12-28-2.md`.
- Темы: G7 род записи простого текстового узла; G8 вход скрипта только путём к файлу; G9 отсутствующий язык синонима не добавляется.
- Что изменено: `design.md` D3, Behavior Contract 5, Risks. `tasks.md` S3.1, S3.2, S3.3, S3.10.
- Disposition: G7 accepted (род читается по уже записанному узлу; пустым пишется только комментарий; перечисление без канона не пишется), G8 accepted, G9 accepted. Закрытая ось состава свойств и EC-1 не менялись. Кит выбрал уточнение каталога без вопроса человеку: видимый результат остаётся «менять существующее свойство при точной записи, иначе отказ».
- Узлы: `design.md#axis` (D3, Behavior Contract 5); `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: не требовался (уточнение каталога записи, не смена подхода).
- Следующий шаг: второй взгляд на узлы, изменённые после первого взгляда.

## Extend — 2026-12-28 (круг 3)

- Источник: `--from-verify` `reports/verification-2026-12-28.md`; взгляд `reports/design-challenge-2026-12-28-3.md`.
- Темы: G7 свободная строка по роду узла, не по запрету точки; G10 текст вида UUID не пишется свободной строкой.
- Что изменено: `design.md` D3, Risks. `tasks.md` S3.1, S3.2, S3.10.
- Disposition: G7 accepted, G10 accepted. Закрытая ось состава свойств и EC-1 не менялись. Кит выбрал уточнение каталога без вопроса человеку: комментарий с точками пишется, ссылка и UUID не пишутся.
- Узлы: `design.md#axis` (D3); `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: не требовался.
- Предел взглядов этого запуска исчерпан. Уточнение каталога после второго взгляда остаётся непросмотренным местом без смены подхода.
- Следующий шаг: дешёвые сверки и итог проверки.

## Extend — 2026-12-28 (круг 4)

- Источник: `--from-verify` `reports/verification-2026-12-28.md`; готовность `reports/architecture-task-readiness-2026-12-28-2.md`.
- Темы: G-R6 поиск только в корневом `Properties`; G-R7 «синоним» → `Synonym`; G-R8 путь метаданных из двух и более сегментов.
- Что изменено: `design.md` D3, Behavior Contract 5, Risks. `tasks.md` S3.1, S3.2, S3.10.
- Disposition: G-R6 accepted, G-R7 accepted, G-R8 accepted. Закрытая ось состава свойств и EC-1 не менялись.
- Узлы: `design.md#axis` (D3, Behavior Contract 5); `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: не требовался.
- Следующий шаг: повторная оценка готовности изменённых задач третьего среза.

## Extend Coherence Audit — 2026-12-28

- Триггер: counter
- Drift-check из брифа: pass
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-28.md`
- Решение пользователя: accepted recommendations — правило названного свойства, синоним только пример; срезы не выносить

## Extend — 2026-12-28 (круг 5)

- Источник: user-extend, подтверждённый бриф «правило универсальное, синоним — пример».
- Темы: G-R7 (ссылка «синоним» → `Synonym` остаётся примером, не списком свойств).
- Что изменено: `proposal.md` результат, What Changes 4 и 6, Capabilities, Scope, Acceptance, Decisions. `design.md` Goals, D3, Option A, Behavior Contract 4, Existing Mechanisms, Design Rationale, Blast Radius, шапка и критерии среза S3. `specs/explicit-named-edit/spec.md` purpose, requirement примера синонима, сценарий идентификатора. `specs/split-form-layout-modes/spec.md` requirement границы «напрямую». `tasks.md` шапка S3, S3.1, S3.4, S3.5, S3.7, S3.8, S3.9, S3.10, S3.accept, slice-gate.
- Disposition: accepted. Choice B и EC-1 не переоткрывались. Non-Goals не менялись. Обязательный пример приёмки S3 остаётся синонимом.
- Узлы: `proposal.md#capabilities`; `design.md#axis` (D3, Behavior Contract 4); `design.md#slice:S3`; `specs/explicit-named-edit/spec.md#requirement:synonym-example`; `specs/explicit-named-edit/spec.md#scenario:identifier`; `specs/split-form-layout-modes/spec.md#requirement:direct-request`; `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-28.md`
- Следующий шаг: проверка постановки.

## Extend — 2026-12-28 (круг 6)

- Источник: `--from-verify` `reports/verification-2026-12-28-3.md` (repair-from-verify).
- Темы: G-R9 целое число в каталоге навыка; G11 исход просьбы со словом «напрямую» рядом с названным свойством; G12 поиск файла по имени объекта; G13 имя иного свойства как узел в файле; G14 отказ одиночному латинскому идентификатору как неизвестный способ записи.
- Что изменено: `proposal.md` What Changes 4, Acceptance 4. `design.md` D3, Behavior Contract 2, 4, 5, Risks, шапка и покрытие среза S3, чеклист S3. `specs/explicit-named-edit/spec.md` requirement примера синонима и requirement названного свойства, сценарии «Просьба назвать синоним напрямую меняет синоним», «Имя свойства не как в файле свойство не меняет», WHEN неизвестной записи. `specs/split-form-layout-modes/spec.md` requirement границы «напрямую», сценарий «Отдельная просьба напрямую меняет синоним отчёта», WHEN иного свойства. `tasks.md` шапка S3, S3.1, S3.2, S3.4, S3.5, S3.10, S3.accept.
- Disposition: G-R9 accepted (род числа — целое или десятичное с одним разделителем, как в D3), G11 accepted (названные свойство и значение открывают калитку даже со словом «напрямую»; форма, макет и схема напрямую свойство не открывают), G12 accepted (человек называет объект; единственный файл находится; несколько кандидатов — один вопрос; скрипт получает путь), G13 accepted (иное свойство называется как узел в файле; бытовое имя кроме «синоним» файл не меняет), G14 accepted (латинский идентификатор — неизвестный канон, файл не меняется; литерал без канона не пишется). Закрытая ось состава свойств и EC-1 не менялись. Кит выбрал запись уже выбранного пути без вопроса человеку: видимый результат остаётся «менять названное существующее свойство при точной записи, иначе отказ».
- Узлы: `proposal.md` What Changes 4 и Acceptance 4; `design.md#axis` (D3, Behavior Contract 2, 4, 5); `design.md` шапка среза S3 и покрытие; `specs/explicit-named-edit/spec.md#requirement:Отдельная просьба меняет синоним существующего объекта`; `specs/explicit-named-edit/spec.md#requirement:Названное существующее свойство меняется только по отдельной просьбе`; `specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных`; `tasks.md#slice:S3`; `tasks.md#normalized`.
- Architect Gate: не требовался (запись уже выбранных исходов, не смена подхода).
- Следующий шаг: взгляд на изменённые узлы, затем итог проверки.
