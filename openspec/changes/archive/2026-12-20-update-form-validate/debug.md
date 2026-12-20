# Debug

## Verify decision ledger

### 2026-12-20 — пакет развилок

- id: delivery-remainder
  choice: 1B
  premise:
    claim: текущая правка формы умеет только добавлять поля, команды и события; эталон правки умеет ещё снимать и менять
    anchor: .cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811
  result: инструмент правки актуализируется по эталону; то, чего он после этого не умеет, в том же ходе передаётся пользователю. Режим не откатывается, дописка заявки не предлагается.
  confirmed_by: user
  confirmed_at: 2026-12-20

- id: programmatic-switch
  choice: 2A
  premise:
    claim: явная просьба править форму напрямую уже встречалась на форме с программной поставкой
    anchor: C:/GitHub/TRS33/openspec/changes/trs-dump-port/debug.md:811
  result: та же просьба переводит форму с программной поставки на автоматическую и оставляет пометку, что режим сменил пользователь.
  confirmed_by: user
  confirmed_at: 2026-12-20

- id: slice-model
  choice: chat
  premise:
    claim: нарезка срезов берёт старшую модель общей ячейкой плана; отдельного замера, что модель чата её не выдерживает, нет
    anchor: .cursor/rules/model-selection.mdc:194
  result: нарезка срезов вызывается на модели чата.
  confirmed_by: user
  confirmed_at: 2026-12-20

- id: layout-steps-chat
  choice: chat
  premise:
    claim: нарезка задач, переход к следующему срезу и перестройка срезов берут старшую модель той же общей ячейкой плана
    anchor: .cursor/rules/model-selection.mdc:194
  result: эти три шага вызываются на модели чата.
  confirmed_by: user
  confirmed_at: 2026-12-20

- id: close-steps-medium
  choice: medium
  premise:
    claim: проверка расползания заявки, извлечение решений и отбор правил при закрытии дороже по цене ошибки, чем раскладка, и сейчас берут полное усилие общей ячейкой
    anchor: .cursor/rules/model-selection.mdc:194
  result: эти шаги вызываются на среднем усилии старшей версии. Если среднего усилия нет, вызов идёт на модели чата и на полное усилие не поднимается.
  confirmed_by: user
  confirmed_at: 2026-12-20
  superseded_by: close-steps-medium ответ 2026-12-20T11:54:00

- id: keep-models
  choice: keep
  premise:
    claim: создание плана, разбор постановки, сверка с прошлым договором, качество фикса, глубокий разбор и проверка заявки из нескольких срезов выбирают решение или страхуют несколько срезов
    anchor: .cursor/rules/model-selection.mdc:186
  result: эти шаги остаются на своих нынешних моделях.
  confirmed_by: user
  confirmed_at: 2026-12-20

- id: close-steps-medium
  choice: 1B
  premise:
    claim: шаг закрытия сам читает отчёты и пишет файлы решений; отдельного вызова в этом шаге нет
    anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
  result: среднее усилие остаётся у проверки расползания и отбора правил. Извлечение решений делает само закрытие.
  confirmed_by: user
  confirmed_at: 2026-12-20T11:54:00
  source: verify-user-answer

- id: layout-drawings
  choice: 2A
  premise:
    claim: текущие скрипты сборки и разбора макета не сохраняют рисунки и настройки печати; эталон сборки их сохраняет
    anchor: .cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1
  result: макет с рисунком, картинкой или настройкой печати не меняется; в том же ответе сказано, что правку делает человек.
  confirmed_by: user
  confirmed_at: 2026-12-20T11:54:00
  source: verify-user-answer
  superseded_by: tools-import

- id: tools-import
  choice: 2
  premise:
    claim: импортированный круг макета побайтно совпал в 1 случае из 4
    anchor: reports/design-challenge-2026-12-20-2.md
  result: в поставку входят инструменты эталона для форм, табличных макетов и схем компоновки. Режим не откатывается. Автоматически делается умеемая часть, остальное с пояснением делает человек. Макет меняется, только если импортированный круг вернул тот же файл побайтно. Заготовка и удаление формы не копируются.
  confirmed_by: user
  confirmed_at: 2026-12-20T12:54:00
  source: user-extend
  supersedes: layout-drawings
  fingerprint: c570b8df1094d33b87bc74c06fcdafe89c7e897f66e8193d29d038edb334e77c

## Premise conflicts

- decision_id: close-steps-medium
  refuting_anchor: .cursor/skills/openspec-archive-change/SKILL.md:243
  report: reports/architecture-task-readiness-2026-12-20.md
  detected_at: 2026-12-20
  fingerprint: 40a96bb733dda123e84fa931f96192a2bc0ccc060b45e0f8091a254d867aa5d7
  решение опиралось на: извлечение решений при закрытии сейчас берёт полное усилие общей ячейки плана
  код показывает: шаг извлечения решений читает отчёты и пишет файлы решений сам; отдельного вызова в этом шаге нет

- decision_id: layout-drawings
  refuting_anchor: .cursor/skills/1c-mxl/decompile/SKILL.md:49
  report: reports/design-challenge-2026-12-20-2.md
  detected_at: 2026-12-20
  fingerprint: 6e0cf8be8522151acccea5c592181d850240bae2944f4a1b0a0c073e013a1614
  решение опиралось на: обычный макет без рисунка после круга разбора и сборки совпадает с исходным и правится сразу
  код показывает: разбор выбрасывает пустые ячейки и меняет имена форматов; обратная сборка текущими скриптами не воспроизвела четыре обычных макета без рисунка
  закрыто записью: tools-import, closed_at 2026-12-20T12:54:00

decision_round: 1
open_decision_id: null

## Extend — 2026-12-20

- источник: `--from-verify` `reports/verification-2026-12-20.md`, ответы 1B и 2A
- что изменено: извлечение решений остаётся шагом самого закрытия; среднее усилие — у проверки расползания и отбора правил; макет с рисунком, картинкой или настройкой печати не меняется. В постановку дописаны порядок модуля и формы, опорный прогон проверки, карта режимов соседних форм, отказ защиты поддержки, снятие слова «только» у исключения среднего усилия и чтение навигатора шаблонов.
- disposition: accepted
- Темы: G1, G2, G3, G4, G5, G6, G7
- узлы: `proposal.md#why`; `design.md#axis`; `design.md#verify-decisions`; `specs/subagent-model-mapping/spec.md#requirement:Проверка расползания и отбор правил при закрытии идут на среднем усилии`; `specs/subagent-model-mapping/spec.md#requirement:Мэппинг ролей на актуальные модели`; `specs/subagent-model-mapping/spec.md#requirement:Самосверка enum перед вызовом с model=`; `specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет и не открывает прочие файлы метаданных`; `tasks.md#slice:S2`; `tasks.md#slice:S3`
- Architect Gate: `reports/architecture-extend-coherence-2026-12-20.md`
- Drift-check: drift-warning
- следующий шаг: полная проверка постановки

## Extend Coherence Audit — 2026-12-20

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-20-2.md`
- Решение пользователя: accepted recommendations — вариант 2 брифа; заготовка и удаление формы не копируются; схема компоновки — отдельный срез

## External Contract Ledger

```yaml
external_contract:
  - id: EC-tools-import
    topic:
      capability: split-form-layout-modes
      anchor: explicit-request-capable-part
      axis: visible-result
      reference: customer-answer-2026-12-20-variant-2
    source: entry-point:/opsx:extend@2026-12-20T12:54:00+09:00
    authority: customer-direct
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: 2026-12-20T12:54:00+09:00
    confirmed_by: user
    signals:
      - id: sig-tools-import-1
        kind: customer-correction
        primary_event_id: opsx-extend-2026-12-20-answer-2
        primary_event_at: 2026-12-20T12:54:00+09:00
        source_fingerprint: 80b3009667ac1e6f41a739fddc8d218149e86b4cff4fd913d4ae5483674fcd23
  - id: EC-reference-tools
    topic:
      capability: split-form-layout-modes
      anchor: donor-form-mxl-skd-tools
      axis: visible-result
      reference: C:/GitHub/ai_rules_1c/content/skills/1c-metadata-manage
    source: entry-point:/opsx:extend@2026-12-20T12:54:00+09:00
    authority: accepted-reference
    decision:
      parity: matches
    confirmation: confirmed
    confirmed_at: 2026-12-20T12:54:00+09:00
    confirmed_by: user
    signals:
      - id: sig-tools-import-2
        kind: reference-evidence
        primary_event_id: opsx-extend-2026-12-20-answer-2
        primary_event_at: 2026-12-20T12:54:00+09:00
        source_fingerprint: df0137da9b111d41b0bccd334834a53e5c57c575387c5bd3a1bf1e8e68944f03
```

## Extend — 2026-12-20 — инструменты эталона

- источник: `/opsx:extend`, ответ `2` на бриф дописки
- что изменено: в поставку входят инструменты эталона для форм, макетов и схем компоновки; режим не откатывается; умеемая часть делается сразу, остальное с пояснением делает человек; макет меняется только при побайтном совпадении круга; заготовка и удаление формы не копируются; схема компоновки — срез S5, макет — срез S4
- disposition: accepted
- Темы: EC-tools-import, EC-reference-tools
- узлы: `proposal.md#why`; `proposal.md#результат`; `proposal.md#what-changes`; `proposal.md#capabilities`; `proposal.md#impact`; `proposal.md#scope`; `proposal.md#acceptance`; `design.md#context`; `design.md#goals`; `design.md#non-goals`; `design.md#decision:2`; `design.md#decision:6`; `design.md#decision:7`; `design.md#existing-mechanisms`; `design.md#behavior-contract`; `design.md#blast-radius`; `design.md#slices`; `design.md#verify-decisions`; `specs/split-form-layout-modes/spec.md#requirement:Явная просьба не открывает прочие файлы метаданных`; `specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит макет инструментами kit`; `specs/split-form-layout-modes/spec.md#requirement:Явная просьба правит схему компоновки`; `specs/split-form-layout-modes/spec.md#scenario:Макет при ручных формах`; `specs/split-form-layout-modes/spec.md#scenario:Макет, который круг не воспроизводит, не меняется`; `specs/split-form-layout-modes/spec.md#scenario:Синоним напрямую не правится`; `specs/split-form-layout-modes/spec.md#scenario:Просьба править схему компоновки напрямую`; `specs/split-form-layout-modes/spec.md#scenario:Без просьбы схема компоновки не меняется`; `specs/split-form-layout-modes/spec.md#scenario:Неумеемая правка схемы — человеку в том же ответе`; `tasks.md#slice:S1`; `tasks.md#slice:S2`; `tasks.md#slice:S4`; `tasks.md#slice:S5`; `tasks.md#S1.1`; `tasks.md#S2.1`; `tasks.md#S2.8`; `tasks.md#S2.13`; `tasks.md#S2.15`; `debug.md#verify-decision-ledger`; `debug.md#premise-conflicts`; `debug.md#external-contract-ledger`
- Architect Gate: `reports/architecture-extend-coherence-2026-12-20-2.md`
- Drift-check: drift-warning
- остаток: шаблон вызова проверки расползания в `1c-agent-patterns/architect.md` этой заявкой не правится
- следующий шаг: полная проверка постановки
- охват после записи заморожен: новый тип файла или новое семейство инструментов — отдельной заявкой

## Verify repair — 2026-12-20

- источник: `--from-verify` `reports/verification-2026-12-20-3.md`
- что изменено: приёмка схемы компоновки называет копию из расширения `ТаграсОсновноеРасширение`; правило макета («Форма разрешения», Инвариант 3, проверка после правки, круг вне `src/`) перенесено в срез макета; срез схемы расширяет запрет `Template.xml` на точечную правку схемы; уточнены Primary макета, сверки хэша и формулировки S3.4/S3.5
- disposition: accepted
- Темы: G12, G9, G11, QC-1, QC-2
- узлы: `design.md#decision:2`; `design.md#slices`; `tasks.md#normalized`; `tasks.md#slice:S2`; `tasks.md#slice:S3`; `tasks.md#slice:S4`; `tasks.md#slice:S5`
- Architect Gate: не требовался
- следующий шаг: повторная проверка постановки

## Verify repair — 2026-12-20 — источник просьбы

- источник: `--from-verify` `reports/quality-control-2026-12-20-5.md`
- что изменено: задачи макета и схемы ссылаются на пункт «Источник» правила формы; сверки срезов проверяют исключения источника, проверку макета после правки и круг вне `src/`; заголовки задач схемы называют все правимые файлы; перезамер круга идёт после решения заказчика о новой версии эталона
- disposition: accepted
- Темы: slice-dependency-mismatch, R1, R2, R3, R4
- узлы: `tasks.md#normalized`; `tasks.md#slice:S4`; `tasks.md#slice:S5`
- Architect Gate: не требовался
- следующий шаг: повторная проверка постановки

## Slice Gate Decisions

### Slice S1 — Проверка выгруженной формы ловит ошибки (2026-12-20)
Срез: S1 — Проверка выгруженной формы ловит ошибки
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-20.md

### Slice S1 — Проверка выгруженной формы ловит ошибки (2026-12-20)
Срез: S1 — Проверка выгруженной формы ловит ошибки
Решение: отложено до финального теста
Обоснование: заказчик просил отложить все приёмки до финала.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-20.md

### Slice S2 — Явная просьба меняет поставку формы и сразу правит файл (2026-12-20)
Срез: S2 — Явная просьба меняет поставку формы и сразу правит файл
Решение: отложено до финального теста
Обоснование: заказчик просил отложить все приёмки до финала; рабочие задачи среза закрыты.
Изменения tasks: S2.1–S2.30 отмечены [x]; S2.accept остаётся [ ]
Связанный отчёт: нет (промежуточная сдача не печаталась)

## S3.5 — расхождения вне охвата (2026-12-20)

- `1c-agent-patterns/SKILL.md`: формула «шаг 2 = тот же агент без `model=`» для шагов раскладки, которые уже идут без явной модели, даёт второй такой же вызов. Файл вне охвата, не правился. Таблица шагов `model-selection.mdc` читается раньше.
- `openspec-new-change/SKILL.md` шаг 5: та же формула двухшаговой цепочки. Файл вне охвата, не правился.
- `openspec-archive-change/SKILL.md` шаг 5 сам читает отчёты и пишет файлы решений; отдельного вызова извлечения решений нет. Отбор правил — вызов `mode=invariant-extraction`.
- Вызовы перенесённых шагов в `openspec-extend-change/SKILL.md` и `1c-agent-patterns/architect.md` модель не закрепляют: берут её из таблицы шагов.

### Slice S3 — Раскладка на модели чата, дописка и закрытие на среднем усилии (2026-12-20)
Срез: S3 — Раскладка на модели чата, дописка и закрытие на среднем усилии
Решение: отложено до финального теста
Обоснование: заказчик просил отложить все приёмки до финала; рабочие задачи среза закрыты.
Изменения tasks: S3.1–S3.5 отмечены [x]; S3.accept остаётся [ ]
Связанный отчёт: нет (промежуточная сдача не печаталась)

### Slice S4 — Явная просьба правит макет инструментами эталона (2026-12-20)
Срез: S4 — Явная просьба правит макет инструментами эталона
Решение: отложено до финального теста
Обоснование: заказчик просил отложить все приёмки до финала; рабочие задачи среза закрыты.
Изменения tasks: S4.1–S4.18 отмечены [x]; S4.accept остаётся [ ]
Связанный отчёт: нет (промежуточная сдача не печаталась)

## S5.18 — точечная правка схемы (2026-12-20)

- Место: `.cursor/skills/1c-skd/edit/scripts/skd-edit.ps1`, сохранение после `modify-field` идёт через сериализацию всего документа.
- Прогон на копии схемы `АнализЖурналаРегистрации` во временном каталоге: заголовок поля `Дата` сменился на `ДатаСобытия`, изменилась одна строка, остальные строки файла остались. Копию не правили.
- Помощник `../../_common/DevEnv.ps1` подключается только если файл есть.

## S5.19 — скобка делегирования (2026-12-20)

- `.cursor/rules/1c-agent-delegation.mdc` говорит, что `Template.xml` собирается только при разрешении apply. Правило схемы требует точечную правку `1c-skd/edit`. Файл вне охвата, не правился.

### Slice S5 — Явная просьба правит схему компоновки (2026-12-20)
Срез: S5 — Явная просьба правит схему компоновки
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмка — финальный тест, открыты также приёмки S1–S4.
Изменения tasks: S5.1–S5.19 отмечены [x]; S5.accept остаётся [ ]
Связанный отчёт: reports/handoff-acceptance-S5-2026-12-20.md

### Slice S1 — Проверка выгруженной формы ловит ошибки (2026-12-20)
Срез: S1 — Проверка выгруженной формы ловит ошибки
Решение: принят
Обоснование: пользователь написал «принято» на финальном тесте.
Изменения tasks: отмечены [x]: S1.accept
Связанный отчёт: reports/slice-acceptance-S1-2026-12-20.md

### Slice S2 — Явная просьба меняет поставку формы и сразу правит файл (2026-12-20)
Срез: S2 — Явная просьба меняет поставку формы и сразу правит файл
Решение: принят
Обоснование: пользователь написал «принято» на финальном тесте.
Изменения tasks: отмечены [x]: S2.accept
Связанный отчёт: reports/slice-acceptance-S2-2026-12-20.md

### Slice S3 — Раскладка на модели чата, дописка и закрытие на среднем усилии (2026-12-20)
Срез: S3 — Раскладка на модели чата, дописка и закрытие на среднем усилии
Решение: принят
Обоснование: пользователь написал «принято» на финальном тесте.
Изменения tasks: отмечены [x]: S3.accept
Связанный отчёт: reports/slice-acceptance-S3-2026-12-20.md

### Slice S4 — Явная просьба правит макет инструментами эталона (2026-12-20)
Срез: S4 — Явная просьба правит макет инструментами эталона
Решение: принят
Обоснование: пользователь написал «принято» на финальном тесте.
Изменения tasks: отмечены [x]: S4.accept
Связанный отчёт: reports/slice-acceptance-S4-2026-12-20.md

### Slice S5 — Явная просьба правит схему компоновки (2026-12-20)
Срез: S5 — Явная просьба правит схему компоновки
Решение: принят
Обоснование: пользователь написал «принято» на финальном тесте.
Изменения tasks: отмечены [x]: S5.accept
Связанный отчёт: reports/slice-acceptance-S5-2026-12-20.md

