---
report_type: task-readiness
generated_at: 2026-12-20
agent: onec-code-architect
mode: task-readiness
verdict: WARNING
scope:
  change: update-form-validate
  slices: [S1, S2, S3, S4, S5]
  files:
    - .cursor/skills/1c-forms/validate/scripts/form-validate.ps1
    - .cursor/skills/1c-forms/validate/SKILL.md
    - .cursor/skills/1c-forms/validate/NOTICE.md
    - .cursor/skills/1c-forms/edit/scripts/form-edit.ps1
    - .cursor/skills/1c-forms/edit/SKILL.md
    - .cursor/skills/1c-forms/edit/NOTICE.md
    - .cursor/skills/1c-forms/compile/scripts/form-compile.ps1
    - .cursor/skills/1c-forms/compile/presets/erp-standard.json
    - .cursor/skills/1c-forms/info/scripts/form-info.ps1
    - .cursor/skills/1c-forms/decompile/scripts/form-decompile.ps1
    - .cursor/skills/1c-forms/SKILL.md
    - .cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1
    - .cursor/skills/1c-mxl/decompile/scripts/mxl-decompile.ps1
    - .cursor/skills/1c-mxl/info/scripts/mxl-info.ps1
    - .cursor/skills/1c-mxl/validate/scripts/mxl-validate.ps1
    - .cursor/skills/1c-mxl/render/scripts/mxl-render.ps1
    - .cursor/skills/1c-skd/**
    - .cursor/rules/forms-mxl-mode-gate.mdc
    - .cursor/skills/openspec-apply-change/SKILL.md
    - .cursor/skills/openspec-verify-change/SKILL.md
    - .cursor/rules/1c-no-metadata-creation.mdc
    - .cursor/rules/1c-xml-write-guard.mdc
    - .cursor/docs/faq-kit.md
    - .cursor/rules/model-selection.mdc
  modules: []
  capabilities:
    - managed-form-validation
    - split-form-layout-modes
    - subagent-model-mapping
related_reports:
  - openspec/changes/update-form-validate/reports/architecture-task-readiness-2026-12-20-2.md
  - openspec/changes/update-form-validate/reports/quality-control-2026-12-20-4.md
  - openspec/changes/update-form-validate/reports/design-challenge-2026-12-20-2.md
confidence: high
open_questions_count: 0
superseded_by: null
blocking_gaps: none
gaps:
  - id: G1
    severity: warning
    blocking: false
    criterion: 4
    task: S5.15
    anchor: "отчёт#G1"
    place: ".cursor/rules/forms-mxl-mode-gate.mdc:156; .cursor/rules/1c-xml-write-guard.mdc:19; .cursor/rules/1c-xml-write-guard.mdc:61"
    summary: "S5.15 добавляет строку схемы, но не расширяет Инвариант 3 и общие фразы write-guard, которые оставляют любой Template.xml только за 1c-mxl/compile. Приёмка S5 может получить отказ."
  - id: G2
    severity: warning
    blocking: false
    criterion: 4
    task: S2.9
    anchor: "отчёт#G2"
    place: "openspec/changes/update-form-validate/tasks.md:106-107"
    summary: "S2.9 открывает явную просьбу для макета и правит Инвариант 3 до импорта инструментов макета и до побайтного круга S4.13."
---

# Task readiness — update-form-validate (третий прогон, 2026-12-20)

## KB references

Таксономия есть (`openspec/knowledge/_taxonomy.yaml`). Индекса `_index.yaml` нет. Discovery выполнен, совпадений нет. Подтверждённых фактов к сверке нет.

Прошлый отчёт `reports/architecture-task-readiness-2026-12-20-2.md` как результат этого запуска не использовался: текст задач изменился, появились импорт инструментов и срезы S4 и S5. Матрица сценариев заново не строилась. Подход не пересматривался. Вердикт — по текущему тексту proposal / design / tasks / specs, по донорам эталона и по местам в kit.

## Вердикт

**МОЖНО РЕАЛИЗОВЫВАТЬ С ПРЕДУПРЕЖДЕНИЕМ**

Рабочие задачи пяти срезов называют файл, команду `Copy-Item` или место правки текста и наблюдаемый результат. Доноры эталона на месте, хэши и размеры ключевых копий совпадают с задачами сверки. Агент может выполнить копии, сверки, NOTICE, навыки и правила без возврата за уточнением. Ручного создания метаданных 1С нет: `form_mode: n/a`. Отсутствие каталогов `1c-forms/decompile`, `1c-mxl/render` и `1c-skd` до соответствующих задач копирования — норма: путь назначения задан, каталог создаётся вместе с копией.

Два неблокирующих пробела порядка правил: схема компоновки после S5 может упереться в старую фразу «`Template.xml` только через `1c-mxl/compile`»; срез S2 заранее открывает просьбу про макет без побайтного круга. Блокирующего пробела нет. Задачи S2.3 и S5.18 — агентская сверка по коду, не поручение человеку.

Приёмочные пункты как рабочие шаги не оценивались. Выполнимость приёмки сейчас, тестовые данные и smoke вне этой оценки.

## Оценка по критериям

| # | Критерий | Вердикт | Обоснование |
|---|----------|---------|-------------|
| 1 | Реализуемость кодовых задач | OK | У каждой рабочей задачи есть файл и результат. Все 16 скриптов эталона и пресет `erp-standard.json` существуют; SHA-256, размер и метка кодировки совпадают с задачами сверки, включая `mxl-render` без BOM. Источники навыков: `form-manage.md`, `mxl-manage.md`, `skd-manage.md`. MIT и базы `8b65398` / `29a3a9e` есть в NOTICE донора. Справочники `skd-dsl-spec.md` и `modes-reference.md` на месте. Текущая копия проверки kit — 13260 байт без BOM. Текущая правка kit на строке 811 только добавляет. Места правила режима, выполнения, гигиены проверки, запрета метаданных, write-guard, FAQ и таблицы моделей находятся в текущем тексте. |
| 2 | Контракты данных | OK | Поставка kit, правок BSL нет. Защитных `Свойство()` / `ТипЗнч()` постановка не предписывает. S2.3 и S5.18 проверяют необязательный помощник `../../_common/DevEnv.ps1`: эталон подключает его только при наличии файла (`form-edit.ps1:175–177`, `skd-edit.ps1:96–98`). Контракт вызова `-FormPath` / `-JsonPath` у текущей правки и у эталона один. Для копий контракт фиксирован хэшем эталона — сверка оправдана, текст копии не правят. |
| 3 | Корень, не симптом | OK | Why: проверка без BOM не запускается и отстаёт от эталона; просьба «поправь напрямую» получала отказ; правка только добавляла; инструменты формы и макета отстают; схемы компоновки в kit нет; раскладка брала старшую модель общей ячейкой. Задачи закрывают это полной копией эталона, сменой режима по словам пользователя, импортом инструментов и отдельными строками таблицы моделей. Выборочный перенос проверок отклонён. Частичная выборка снова разъехалась бы. |
| 4 | Порядок задач | GAP (WARNING) | Внутри срезов зависимости только к более ранним задачам. S1 ни от кого не зависит. S2 ждёт S1. S3 независим. S4 ждёт S2. S5 ждёт S4. Отсутствие `1c-skd` до S5 — норма. Петли на ещё не созданный объект внутри среза нет. Два порядка правил оставляют окно отказа: G1 и G2. Рабочие задачи при этом исполнимы. |
| 5 | User Task Contract | OK | В рабочих `S<N>.<M>` нет обязанности человека гонять проверку на базе, в консоли или в отладчике. Копия, сверка хэша, правка текста и «верифицировать по коду» / «по тексту» выполняет агент. S2.3 и S5.18 прямо говорят «по коду». Слово «Конфигуратор» в рабочих задачах — содержание правил поставки, не работа пользователя внутри среза. Предварительная проверка входа нарушений не нашла. Маркеры ручной конфигурации для создания реквизитов нет. |
| 6 | Простота (критерий 7) | OK | Замечания об избыточности нет. Полная копия эталона вместо выборочного переноса предписана решением 1 и `tools-import`. Сверки «по тексту» / «по коду» предписаны чеклистом. Отдельным пунктом SUBOPTIMAL это не выносится. Импорт заготовки и удаления формы задачами не делается. |
| 7 | Precedent Coherence | OK | Раздел `## Blast Radius` в design заполнен: контракт, архивный источник, бизнес-эффект, альтернативы, обоснование. Архивные сценарии «Resume does not overwrite recorded mode» на месте. ADR-0018, ADR-0011, ADR-0025, ADR-0007 не заменяются. Инвариантных фактов базы знаний нет. |

Дополнительно: `EC-tools-import` и `EC-reference-tools` согласованы с задачами — умеемая часть сразу, неумеемое человеку, макет только при побайтном круге, заготовка и удаление формы не копируются, источник копий — `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage`.

## Изменённые задачи

| Задача | Что сделать | Можно выполнить как написано |
|---|---|---|
| S1.1–S1.2 | Скопировать проверку эталона и сверить хэш | Да. Донор: 193709 байт, SHA-256 `C9F591ED5813E209BFCEB7E1063160FD92D44111B32E5EC1285DE5FCB82BFE4E`, BOM, `# form-validate v1.45`. Текст не писать. |
| S1.3–S1.5 | NOTICE, навык проверки, «Когда вызывать» | Да. Источник `form-manage.md` § 6. База `8b65398` и MIT есть в NOTICE донора. |
| S1.6 | Сверить скрипт и навык | Да. Пустое действие — предупреждение (`form-validate.ps1:820–831`). Повтор имени — ошибка (`:384`). Неверный тип — ошибка 12 (`:1081`). Обработчик без модуля — ошибка 22 (`:2630`). |
| S2.1–S2.5 | Копия правки, сверка, проверка по коду, NOTICE, навык | Да. Донор v1.60, 595821 байт, SHA-256 `5DA413470EE360B604E1D6AC4A5F079DDEC70B430B617FEDB849E4E678A16A12`. `-FormPath` / `-JsonPath` на месте. Помощник `_common` только при наличии файла. Эмиттер встроен (`Invoke-SectionEmit`). Снятие и смена свойств есть. S2.3 — агент, не человек. |
| S2.6–S2.15 | Правило смены, выполнение, проверка заявки, запрет метаданных, FAQ, сверка текста | Да. Места правила, навыка выполнения, гигиены проверки и FAQ находятся в текущем тексте. S2.9 дополнительно открывает просьбу про макет — см. G2. |
| S2.16–S2.30 | Импорт сборки, сведений и разбора формы | Да. Хэши compile / info / decompile и пресета совпадают. Каталога `decompile` ещё нет — путь назначения задан. Заготовка и удаление в обзор не входят. |
| S3.1–S3.5 | Таблица моделей и сверка навыков | Да. Ячейка `:194` сейчас держит раскладку и закрытие на старшей Opus 5. Закрытие пишет решения само (`openspec-archive-change/SKILL.md:243`). Отбор правил — `:290`. Пояснение второго вызова — `openspec-new-change/SKILL.md:211` и `1c-agent-patterns/SKILL.md:244`; текст вне охвата пишется в `debug.md`. |
| S4.1–S4.12 | Импорт инструментов макета, NOTICE, навыки | Да. Хэши compile / decompile / info / validate / render совпадают. У `mxl-render` BOM нет — задача это учитывает. Каталога `render` ещё нет. Эталон принимает абсолютный путь вывода. |
| S4.13–S4.18 | Правило макета, отвязка от режима форм, write-guard, выполнение, FAQ, сверка | Да. S4.13 зависит от S2.7 и S4.12. Primary на `tg_МакетЗаголовок` опирается на замер эталона 1 из 4. |
| S5.1–S5.13 | Импорт схемы компоновки, справочники, NOTICE, навыки | Да. Пять скриптов и два справочника на месте, хэши совпадают. Каталога `1c-skd` ещё нет — норма до этих задач. |
| S5.14–S5.19 | Правило схемы, write-guard, выполнение, FAQ, сверка по коду и тексту | Да как запись текста. S5.18 — агент, не человек: после S5.4 читает `skd-edit.ps1`. S5.15 не расширяет Инвариант 3 — см. G1. |

## Проверка предпосылок закрытых решений

| Решение | Якорь | Что видно сейчас | Итог |
|---|---|---|---|
| delivery-remainder | `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811` | Строка 811: `# === 10. Add elements ===`. Эталон v1.60 умеет снятие и смену. | Предпосылка держится. |
| programmatic-switch | `C:/GitHub/TRS33/openspec/changes/trs-dump-port/debug.md:811` | Просьба править напрямую на форме с программной поставкой была; режим остался «только модуль». | Предпосылка держится. |
| slice-model | `.cursor/rules/model-selection.mdc:194` | Ячейка «Все остальные режимы» называет `slice-decomposition` и ставит старшую Opus 5. | Предпосылка держится. |
| layout-steps-chat | тот же `:194` | `task-decomposition` назван; переход и перестройка попадают в ту же ячейку как остальные. | Предпосылка держится. |
| close-steps-medium, исходная запись | тот же `:194` плюс шаг извлечения | Ячейка называет расползание и отбор правил. Извлечение решений ячейка не вызывает: закрытие пишет решения само. | Для расползания и отбора правил предпосылка держится. Для извлечения решений исходное основание опровергнуто — не довод против альтернатив. |
| close-steps-medium, ответ 2026-12-20 | `.cursor/skills/openspec-archive-change/SKILL.md:243` | Шаг 5 сам читает отчёты и пишет файлы решений. Вызова архитектора в этом шаге нет. Отбор правил — шаг 5.5.b (`:290`). | Предпосылка держится. |
| keep-models | `.cursor/rules/model-selection.mdc:186` | Тяжёлый разбор на старшей Opus 5; соседние строки держат обычный разбор, сверку, глубокий разбор, план и проверку нескольких срезов. | Предпосылка держится. |
| tools-import | `reports/design-challenge-2026-12-20-2.md` | Эталон `mxl-compile` v1.64 с `mxl-decompile` v1.32 побайтно воспроизвёл 1 из 4 (`tg_МакетЗаголовок`). Доноры этих версий сейчас на месте, хэши совпадают с задачами S4. | Предпосылка держится. |

## Классификация выводов

Леджер прошлого прогона готовности: G1–G3 того отчёта закрыты текстом ещё до этого запуска (извлечение решений, второй вызов, навигатор). Этот прогон их не поднимает: текст S3 с прошлого раза модель-ось не менял, кроме уже записанного.

- **G1** — новый — открыт — S5.15 добавляет строку схемы в write-guard и запрет метаданных, но Инвариант 3 `forms-mxl-mode-gate.mdc:156` и общие фразы `1c-xml-write-guard.mdc:19` и `:61` оставляют любой `Template.xml` только за `1c-mxl/compile`. Схема компоновки тоже лежит в `Template.xml`. После S5 правило спорит само с собой; приёмка S5 может получить отказ. Не блокирует запись задач S5.1–S5.19.
- **G2** — новый — открыт — S2.9 велит добавить явную просьбу в «Форму разрешения» макета и записать в Инвариант 3, что разрешение включает явную просьбу. Импорт инструментов макета и побайтный круг появляются только в S4. Пока S4 не выполнен, просьба про макет уже считается разрешением без защиты круга. Срез S2 принимается по форме, не по макету. Не блокирует запись задач S2.

## Дельта закрытого и открытого

- Закрыто текстом: G1, G2, G3 прошлого отчёта готовности.
- Открыто: G1, G2 этого прогона.

## Пробелы

- **G1** — в S5.15 (или рядом) расширить Инвариант 3 и общие фразы write-guard на навык схемы компоновки. В S5.19 добавить проверку, что `Template.xml` схемы не оставлен только за `1c-mxl/compile`.
- **G2** — пункты про макет из S2.9 перенести в S4.13, когда уже есть импортированные инструменты и побайтный круг. В S4.18 добавить сверку, что «Форма разрешения» и Инвариант 3 называют явную просьбу и не обходят круг.

Оба пункта не требуют вопроса заказчику и не останавливают apply рабочих задач.

## Согласованность с архивом

- Сценарий архива «Resume does not overwrite recorded mode» и формулировка «не перезаписывать логикой пропуска» сохраняются; S2.9 велит отнести их к логике пропуска и пустому режиму.
- ADR-0018 не заменяется: молчаливый выбор режима запрещён, источник смены — слова пользователя.
- ADR-0011: исключения модели остаются в одной таблице шагов; S3.1–S3.3 правят эту таблицу.
- ADR-0025: проверка нескольких срезов остаётся на старшей модели; S3.4 это сверяет.
- ADR-0007: правок BSL нет, `developer: n/a` уместен.

## Источники

- `openspec/changes/update-form-validate/proposal.md` — Why, What Changes, Acceptance Criteria, `form_mode: n/a`
- `openspec/changes/update-form-validate/design.md` — решения 1–7, Behavior Contract, Blast Radius, Slices
- `openspec/changes/update-form-validate/tasks.md` — срезы S1–S5
- `openspec/changes/update-form-validate/specs/managed-form-validation/spec.md`
- `openspec/changes/update-form-validate/specs/split-form-layout-modes/spec.md`
- `openspec/changes/update-form-validate/specs/subagent-model-mapping/spec.md`
- `openspec/changes/update-form-validate/debug.md` § Verify decision ledger, External Contract Ledger
- `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811`
- `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` — текущая копия без BOM, 13260 байт
- `.cursor/rules/model-selection.mdc:186`, `:194`
- `.cursor/rules/forms-mxl-mode-gate.mdc:129–136`, `:156`
- `.cursor/rules/1c-xml-write-guard.mdc:19`, `:24`, `:61`
- `.cursor/rules/1c-no-metadata-creation.mdc:44`
- `.cursor/skills/openspec-archive-change/SKILL.md:243`, `:290`
- `.cursor/skills/openspec-new-change/SKILL.md:211`
- `.cursor/skills/1c-agent-patterns/SKILL.md:244`
- `.cursor/skills/openspec-verify-change/SKILL.md` § Layer 1
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-form-validate\scripts\form-validate.ps1`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-form-edit\scripts\form-edit.ps1:16–19`, `:175–177`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-skd-edit\scripts\skd-edit.ps1:96–98`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\docs\form-manage.md`, `mxl-manage.md`, `skd-manage.md`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\NOTICE.md`
- `C:\GitHub\TRS33\openspec\changes\trs-dump-port\debug.md:811`
- `openspec/changes/update-form-validate/reports/design-challenge-2026-12-20-2.md` — замер эталона 1 из 4
- `openspec/adrs/ADR-0011`, `ADR-0018`, `ADR-0025`, `ADR-0007`
