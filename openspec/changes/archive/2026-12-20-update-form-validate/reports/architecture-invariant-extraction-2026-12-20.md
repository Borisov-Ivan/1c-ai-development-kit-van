---
report_type: invariant-extraction
generated_at: 2026-12-20
agent: onec-code-architect
mode: invariant-extraction
scope:
  change: update-form-validate
  planned_archive: openspec/changes/archive/2026-12-20-update-form-validate/
  files:
    - openspec/changes/update-form-validate/proposal.md
    - openspec/changes/update-form-validate/design.md
    - openspec/changes/update-form-validate/specs/split-form-layout-modes/spec.md
    - openspec/changes/update-form-validate/specs/subagent-model-mapping/spec.md
    - openspec/changes/update-form-validate/specs/managed-form-validation/spec.md
confidence: high
open_questions_count: 0
candidates_total: 5
adr_create: 3
kb_create: 0
rejected: 2
---

# Invariant Extraction — update-form-validate

## KB references

- Discovery выполнен, совпадений нет. Ссылок на KB нет.

## Кандидаты

| № | Кандидат | Откуда | Классификация |
|---|---|---|---|
| K1 | Записанную поставку формы меняют только слова пользователя в текущем сообщении выполнения. Без просьбы режим остаётся прежним. Голая цифра, передача и решение агента режим не меняют | Goals 2–4; Decision 2 «Источник»; Behavior Contract 3, 4, 8 | **Load-bearing ADR** → ADR-0030 |
| K2 | После смены режим не откатывается из-за неумеемой части. Эта часть называется человеку в том же ответе, дописка заявки не предлагается, проверка заявки пометку расхождением не считает | Goals 3, 6; Decision 2 «Операция вне навыка», Decision 4; Behavior Contract 3, 9, 10 | **Load-bearing ADR**, вливается в ADR-0030: это то же решение, без K1 теряет смысл |
| K3 | Макет меняется, только если разбор и обратная сборка побайтно вернули тот же файл. Форма и схема компоновки правятся точечно, полная сборка поверх живого файла запрещена. Сырой записи XML оркестратором нет | Goals 5, 8, 9; Decision 2 «Макет», Decisions 6–7; Behavior Contract 5, 5a, 6 | **Load-bearing ADR** → ADR-0031 |
| K4 | Раскладка срезов и задач идёт на модели чата. Проверка расползания и отбор правил при закрытии — на среднем усилии. Извлечение решений отдельного вызова не получает. Остальные шаги сохраняют модели | Goals 7–8; Decision 5; Behavior Contract 12–14 | **Load-bearing ADR** → ADR-0032 |
| K5 | Проверка формы — полная копия эталона через `Copy-Item` со сверкой хэша, размера и метки кодировки. Частичный перенос проверок запрещён | Decisions 1, 6; Behavior Contract 5b, 7 | **Отклонить** |

Отдельно рассмотрен и не выделен в кандидата Behavior Contract 11: просьба «напрямую» не открывает синоним, реквизит и состав объекта. Этот запрет уже держат `.cursor/rules/1c-no-metadata-creation.mdc` и `1c-xml-write-guard.mdc`. Он записан строкой инварианта в ADR-0030 как граница решения, а не отдельным решением.

## Обоснование классификации

### K1 + K2 → ADR-0030 (Load-bearing: yes)

- Решение ограничивает будущие заявки в области «режим формы»: новое требование меняет прежний контракт «записанный режим держится до конца заявки» (архив `2026-09-02-skip-form-mode-module-only`, решения 6–7; в design это строка Blast Radius).
- Рассмотрены четыре альтернативы с неочевидным выбором: новая заявка, дописка текущей, вопрос из трёх вариантов, запись только в журнал без карточки.
- Без ADR будущая заявка, которая снова запретит перезапись режима на продолжении, молча отменит поздний выбор пользователя. Это два живых отказа на срезе «Аналоги и ресурсы бурения».
- ADR-0018 не заменяется. У него другой предмет: источник признака «только модуль» при создании заявки. Класс источника общий — слова пользователя, а не решение агента, — поэтому ADR-0018 указан в связях.
- Прежний контракт был решением в design архивной заявки, а не ADR. Поэтому «Supersedes» и раздел Blast Radius в ADR не нужны, Blast Radius уже есть в design заявки.

### K3 → ADR-0031 (Load-bearing: yes)

- Это контракт с видимым для пользователя эффектом: вендорский макет не получает разницу шире самой правки. Замер показал, что импортированный круг побайтно воспроизвёл 1 макет из 4 (`reports/design-challenge-2026-12-20-2.md`).
- Будущая заявка, которая «упростит» правку макета до сборки без проверки круга или разрешит полную сборку живой формы или схемы, сломает файлы заказчика незаметно. Этот риск — прямое основание для статуса несущего.
- Есть альтернативы с trade-off: оставить макет и схему ручными навсегда, собирать без проверки круга, писать XML напрямую.

### K4 → ADR-0032 (Load-bearing: yes)

- ADR-0011 сам требует: исключения шагов живут в одной таблице, а шаг, не названный исключением, идёт на старшей модели. Эта заявка добавляет семь названных исключений и снимает слово «только» у исключения среднего усилия. ADR-0011 от этого не меняется, поэтому его не заменяем, а исключения закрепляем отдельным ADR, как разрешил оркестратор.
- Закреплять стоит потому, что выбор сделан заказчиком (design «Решения заказчика»: `slice-model`, `layout-steps-chat`, `close-steps-medium`), а общая ячейка плана уже однажды молча подняла эти шаги на старшую модель.
- Соседние решения той же области, ADR-0025 и ADR-0028, несущие. Для единообразия ставим `yes`.
- ADR-0025 не заменяется: проверка нескольких срезов остаётся на старшей модели Opus 5.

### K5 — отклонено

- Это техническое ограничение поставки: способ копирования, хэш, кодировка. Свой эффект для пользователя — проверка запускается и ловит ошибки — закреплён требованием `managed-form-validation` (оно будет в основных спецификациях после переноса).
- ADR повторил бы требование. KB-факт не проходит Reuse Value Test: пункт 2 — допустимого якоря нет, файл `.cursor/skills/...` лежит вне `src/`; пункт 4 — уже покрыто требованием.

### KB — ни одного

По `knowledge-format.mdc` допустимые якоря — `procedure`, `event-name`, `metadata-object`, `query-pattern` внутри `src/`, а путь вне `src/` пропускается. Все пять кандидатов описывают поставку kit (`.cursor/**`, `openspec/**`). Reuse Value Test проваливается по пункту 2 (нет устойчивого якоря) и по пункту 4 (покрыто требованиями `split-form-layout-modes`, `subagent-model-mapping` и ADR ниже). Итог — `Deferred — reuse value not justified` по всем кандидатам, без вывода в чат.

## Команды оркестратору

### 1. Создать `openspec/adrs/ADR-0030-user-words-change-recorded-delivery.md`

Текст ADR-0030 передан оркестратору в ответе отбора и записан в файл.

### 2. Создать `openspec/adrs/ADR-0031-live-ui-file-edited-no-wider-than-request.md`

Текст ADR-0031 передан оркестратору в ответе отбора и записан в файл.

### 3. Создать `openspec/adrs/ADR-0032-layout-steps-on-chat-close-checks-medium.md`

Текст ADR-0032 передан оркестратору в ответе отбора и записан в файл.

### 4. Обновить `openspec/adrs/README.md` — добавить три строки

Строки ADR-0030, ADR-0031 и ADR-0032.

### 5. Не делать

- ADR-0011, ADR-0018 и ADR-0025 не менять и статус `Superseded` не ставить.
- KB-факты не создавать. Состояние шага — `Deferred 5 — reuse value not justified`, в чат не выводится.
- Если закрытие переносит номера и свободный номер окажется не 0030, сдвинуть все три номера и ссылки между ними (0030 ↔ 0031) согласованно.

## Источники

- `openspec/changes/update-form-validate/proposal.md` — What Changes 2–10, Acceptance 3–15
- `openspec/changes/update-form-validate/design.md` — Goals, Decisions 1–7, Behavior Contract 1–14, Blast Radius, «Решения заказчика»
- `openspec/changes/update-form-validate/specs/split-form-layout-modes/spec.md` — ADDED Requirements
- `openspec/changes/update-form-validate/specs/subagent-model-mapping/spec.md` — ADDED и MODIFIED Requirements
- `openspec/changes/update-form-validate/specs/managed-form-validation/spec.md`
- `openspec/specs/split-form-layout-modes/spec.md` — «Resume does not overwrite recorded mode», «Layout non-manual requires recorded apply permission»
- `openspec/specs/subagent-model-mapping/spec.md:10`, `:73` — прежнее «только» у среднего хвоста
- `openspec/adrs/ADR-0011`, `ADR-0018`, `ADR-0025`; `.cursor/rules/adr-format.mdc`; `.cursor/rules/knowledge-format.mdc` § Reuse Value Test, §Edge cases (anchor вне `src/`)
