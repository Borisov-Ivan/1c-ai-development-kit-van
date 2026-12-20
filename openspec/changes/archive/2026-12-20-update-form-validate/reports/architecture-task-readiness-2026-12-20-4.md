---
report_type: task-readiness
generated_at: 2026-12-20
agent: onec-code-architect
mode: task-readiness
verdict: PASS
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
  - openspec/changes/update-form-validate/reports/quality-control-2026-12-20-5.md
  - openspec/changes/update-form-validate/reports/design-challenge-2026-12-20-3.md
  - openspec/changes/update-form-validate/reports/verification-2026-12-20-3.md
confidence: high
open_questions_count: 0
superseded_by: null
blocking_gaps: none
gaps: []
---

# Task readiness — update-form-validate (четвёртый прогон, 2026-12-20)

## KB references

Таксономия есть (`openspec/knowledge/_taxonomy.yaml`). Индекса `_index.yaml` нет. Discovery выполнен, совпадений нет. Подтверждённых фактов к сверке нет.

Прошлый отчёт `reports/architecture-task-readiness-2026-12-20-3.md` как результат этого запуска не использовался: текст задач изменился после ремонта приёмки схемы, правила макета и источника просьбы. Матрица сценариев заново не строилась. Подход не пересматривался. Вердикт — по текущему тексту proposal / design / tasks / specs, по донорам эталона и по местам в kit.

Профильная дельта этого запуска: `trigger_reason` = tasks-text-changed; `changed_tasks` = S1.2, S2, S3.4, S3.5, S4, S5; `affected_contract_ids` = EC-tools-import, EC-reference-tools.

## Вердикт

**МОЖНО РЕАЛИЗОВЫВАТЬ**

Рабочие задачи пяти срезов называют файл, команду `Copy-Item` или место правки текста и наблюдаемый результат. Доноры эталона на месте: SHA-256, размер и метка кодировки совпадают с задачами сверки, включая `mxl-render` и справочники схемы без метки. Агент может выполнить копии, сверки, NOTICE, навыки и правила без возврата за уточнением. Ручного создания метаданных 1С нет: `form_mode: n/a`. Отсутствие каталогов `1c-forms/decompile`, `1c-mxl/render` и `1c-skd` до соответствующих задач копирования — норма: путь назначения задан, каталог создаётся вместе с копией.

Пункты G1/G2 прошлого прогона готовности закрыты текущим текстом: S2.9 больше не открывает просьбу про макет; S4.13 и S4.18 задают «Форму разрешения», Инвариант 3 и побайтный круг; S5.15 расширяет Инвариант 3 и общие фразы write-guard на `1c-skd/edit`; S5.19 это сверяет. Primary S5 идёт по копии схемы из расширения `ТаграсОсновноеРасширение`, а не по схеме основной конфигурации на замке. Задачи S2.3 и S5.18 — агентская сверка по коду, не поручение человеку.

Приёмочные пункты как рабочие шаги не оценивались. Выполнимость приёмки сейчас, тестовые данные и smoke вне этой оценки.

## Оценка по критериям

| # | Критерий | Вердикт | Обоснование |
|---|----------|---------|-------------|
| 1 | Реализуемость кодовых задач | OK | У каждой рабочей задачи есть файл и результат. Все 16 скриптов эталона, пресет `erp-standard.json` и два справочника схемы существуют; SHA-256, размер и метка совпадают с задачами сверки. Источники навыков: `form-manage.md` § 4 и § 6, `mxl-manage.md`, `skd-manage.md`. MIT и базы `8b65398` / `29a3a9e` есть в NOTICE донора. Текущая копия проверки kit — 13260 байт без BOM. Текущая правка kit на строке 811 только добавляет. Места правила режима, выполнения, гигиены проверки, запрета метаданных, write-guard, FAQ и таблицы моделей находятся в текущем тексте. |
| 2 | Контракты данных | OK | Поставка kit, правок BSL нет. Защитных `Свойство()` / `ТипЗнч()` постановка не предписывает. S2.3 и S5.18 проверяют необязательный помощник `../../_common/DevEnv.ps1`: эталон подключает его только при наличии файла (`form-edit.ps1:175–177`, `skd-edit.ps1:96–98`). Контракт вызова `-FormPath` / `-JsonPath` у текущей правки и у эталона один. Для копий контракт фиксирован хэшем эталона — сверка оправдана, текст копии не правят. |
| 3 | Корень, не симптом | OK | Why: проверка без BOM не запускается и отстаёт от эталона; просьба «поправь напрямую» получала отказ; правка только добавляла; инструменты формы и макета отстают; схемы компоновки в kit нет; раскладка брала старшую модель общей ячейкой. Задачи закрывают это полной копией эталона, сменой режима по словам пользователя, импортом инструментов и отдельными строками таблицы моделей. Выборочный перенос проверок отклонён. |
| 4 | Порядок задач | OK | Внутри срезов зависимости только к более ранним задачам. S1 ни от кого не зависит. S2 ждёт S1. S3 независим. S4 ждёт S2. S5 ждёт S4. Отсутствие `1c-skd` до S5 — норма. Петли на ещё не созданный объект внутри среза нет. S2.9 не пишет пункты про макет. S4.13 опирается на источник S2.6 и на импорт S4.12. S5.15 расширяет запрет `Template.xml` после правила макета S4.13. Рабочие задачи исполнимы в записанном порядке. |
| 5 | User Task Contract | OK | В рабочих `S<N>.<M>` нет обязанности человека гонять проверку на базе, в консоли или в отладчике. Копия, сверка хэша, правка текста и «верифицировать по коду» / «по тексту» выполняет агент. S2.3 и S5.18 прямо говорят «по коду». Слово «Конфигуратор» в рабочих задачах — содержание правил поставки, не работа пользователя внутри среза. Маркеров создания реквизитов нет. Предварительная проверка входа нарушений не нашла. |
| 6 | Простота (критерий 7) | OK | Замечания об избыточности нет. Полная копия эталона вместо выборочного переноса предписана решением 1 и `tools-import`. Сверки «по тексту» / «по коду» предписаны чеклистом. Отдельным пунктом SUBOPTIMAL это не выносится. Импорт заготовки и удаления формы задачами не делается. |
| 7 | Precedent Coherence | OK | Раздел `## Blast Radius` в design заполнен: контракт, архивный источник, бизнес-эффект, альтернативы, обоснование. Архивные сценарии «Resume does not overwrite recorded mode» на месте. ADR-0018, ADR-0011, ADR-0025, ADR-0007 не заменяются. Инвариантных фактов базы знаний нет. |

Дополнительно: `EC-tools-import` и `EC-reference-tools` согласованы с задачами — умеемая часть сразу, неумеемое человеку, макет только при побайтном круге, заготовка и удаление формы не копируются, источник копий — `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage`.

## Изменённые задачи

| Задача | Что сделать | Можно выполнить как написано |
|---|---|---|
| S1.2 | Сверить копию проверки с эталоном по SHA-256, размеру и метке | Да. Донор: 193709 байт, SHA-256 `C9F591ED5813E209BFCEB7E1063160FD92D44111B32E5EC1285DE5FCB82BFE4E`, BOM, `# form-validate v1.45`, вторая строка — источник `cc-1c-skills`. При расхождении повторить S1.1; текст не править. Смена версии эталона — стоп среза. |
| S2.1–S2.5 | Копия правки, сверка, проверка по коду, NOTICE, навык | Да. Донор v1.60, 595821 байт, SHA-256 `5DA413470EE360B604E1D6AC4A5F079DDEC70B430B617FEDB849E4E678A16A12`. `-FormPath` / `-JsonPath` на месте. Помощник `_common` только при наличии файла. Эмиттер встроен (`Invoke-SectionEmit`, `:8452`). Снятие и смена свойств есть (`Remove-FormElements`, операции `set`). S2.3 — агент, не человек. |
| S2.6–S2.15 | Правило смены формы, выполнение, проверка заявки, запрет метаданных, FAQ, сверка текста | Да. Места правила, навыка выполнения, таблицы гигиены Layer 1 и FAQ находятся в текущем тексте. S2.9 пункты про макет не пишет. |
| S2.16–S2.30 | Импорт сборки, сведений и разбора формы | Да. Хэши compile / info / decompile и пресета совпадают. У пресета метки нет — задача сверяет хэш и размер. Каталога `decompile` ещё нет — путь назначения задан. Заготовка и удаление в обзор не входят. |
| S3.4 | Сверить таблицу моделей после S3.1–S3.3 | Да. Перечень сценариев и неизменённых строк назван. Сейчас ячейка `:194` ещё держит раскладку и закрытие на старшей Opus 5 — это предмет S3.1–S3.3, не пробел сверки. |
| S3.5 | Сверить, что навыки берут модель из таблицы шагов | Да. Закрытие пишет решения само (`openspec-archive-change/SKILL.md:243`). Отбор правил — `:290`. Пояснение второго вызова — `openspec-new-change/SKILL.md:211` и `1c-agent-patterns/SKILL.md:244`; текст вне охвата пишется в `debug.md`. |
| S4.1–S4.12 | Импорт инструментов макета, NOTICE, навыки | Да. Хэши compile / decompile / info / validate / render совпадают. У `mxl-render` BOM нет — задача это учитывает. Каталога `render` ещё нет. После решения заказчика о новой версии S4.2 и S4.4 велят перезамерить круг на `tg_МакетЗаголовок`. |
| S4.13–S4.18 | Правило макета, отвязка от режима форм, write-guard, выполнение, FAQ, сверка | Да. S4.13 зависит от S2.7 и S4.12. Источник просьбы — тот же, что S2.6. «Форма разрешения» и Инвариант 3 задаются здесь, не в S2. Круг пишется вне `src/`. Primary на `tg_МакетЗаголовок` (файл 2785 байт на месте). |
| S5.1–S5.13 | Импорт схемы компоновки, справочники, NOTICE, навыки | Да. Пять скриптов и два справочника на месте, хэши совпадают. Каталога `1c-skd` ещё нет — норма до этих задач. |
| S5.14–S5.19 | Правило схемы, write-guard, выполнение, FAQ, сверка по коду и тексту | Да. S5.14 ссылается на источник S2.6. S5.15 расширяет Инвариант 3, общие фразы write-guard и список навыков запрета метаданных. S5.18 — агент, не человек: после S5.4 читает `skd-edit.ps1`. S5.19 сверяет, что `Template.xml` схемы не оставлен только за `1c-mxl/compile`, и читает скобку `1c-agent-delegation.mdc:9` без правки файла вне охвата. |

## Primary S5 и путь схемы

| Место | Что сказано | Факт |
|---|---|---|
| `tasks.md` metadata S5 | Полный путь к `Template.xml` в `cfe\ТаграсОсновноеРасширение` | Файл есть, 154008 байт. Дескриптор: `ObjectBelonging=Adopted`, свойство `Template` — `Extended`, `ExtendedConfigurationObject` = `246571fb-38c7-4da6-929d-d8b44bc3437c`. |
| `S5.accept` Primary | Копия схемы из расширения `ТаграсОсновноеРасширение` | Совпадает с metadata и с `design.md` (Slices, критерии, матрица, маркер конца среза). |
| `design.md` матрица S5 | Копия той же схемы из основной конфигурации — по желанию: файл не меняется, отказ защиты поддержки | Файл основной конфигурации есть. UUID макета `246571fb-38c7-4da6-929d-d8b44bc3437c` записан в `Ext/ParentConfigurations.bin` как `0,0,<uuid>`. `.v8-project.json` и `.dev.env` в TRS33 нет: эталон `skd-edit` при отсутствии файла проекта выбирает отказ (`skd-edit.ps1:104`). Primary на эту копию не опирается. |

Итог: обязательная приёмка S5 правит копию из расширения. Схема основной конфигурации на замке остаётся необязательной проверкой отказа, не путём Primary.

## Проверка закрытия G1/G2 прошлого прогона готовности

| Пункт | Что требовалось | Текущий текст | Итог |
|---|---|---|---|
| G1 прошлого прогона | S5.15 расширяет Инвариант 3 и общие фразы write-guard; S5.19 проверяет, что схема не оставлена только за `1c-mxl/compile` | S5.15 называет `1c-skd/edit` в Инварианте 3, расширяет общую фразу и итоговый перечень `1c-xml-write-guard.mdc`, дополняет `1c-no-metadata-creation.mdc`. S5.19 требует, чтобы ни одна строка трёх правил не оставляла `Template.xml` схемы только за `1c-mxl/compile`. Сейчас такие места — `forms-mxl-mode-gate.mdc:156`, `1c-xml-write-guard.mdc:19`, `:24`, `:61`, `1c-no-metadata-creation.mdc:44`; все попадают под сверку. | закрыт текстом |
| G2 прошлого прогона | Пункты про макет убрать из S2.9; «Форма разрешения» и Инвариант 3 задать в S4.13; S4.18 сверить, что они называют явную просьбу и не обходят круг | S2.9: «Пункты про макет в этом срезе не писать: „Форма разрешения“ и Инвариант 3 задаются в срезе макета». S4.13 включает явную просьбу в «Форму разрешения» и в Инвариант 3, правка — навыками `1c-mxl` под защитой побайтного круга. S4.18 сверяет оба места и круг. | закрыт текстом |

Источник просьбы для макета и схемы после ремонта привязан к S2.6: S4.13, S4.18, S5.14, S5.19. Это закрывает ту же ось зависимости S4→S2 и S5→S4, не открывая новый пробел готовности.

## Проверка предпосылок закрытых решений

Закрытые решения не переоткрывались: нового подтверждённого факта против них нет.

| Решение | Якорь | Что видно сейчас | Итог |
|---|---|---|---|
| delivery-remainder | `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811` | Строка 811: `# === 10. Add elements ===`. Эталон v1.60 умеет снятие и смену. | Предпосылка держится. |
| programmatic-switch | `C:/GitHub/TRS33/openspec/changes/trs-dump-port/debug.md:811` | Просьба править напрямую на форме с программной поставкой была; режим остался «только модуль». | Предпосылка держится. |
| slice-model | `.cursor/rules/model-selection.mdc:194` | Ячейка «Все остальные режимы» называет `slice-decomposition` и ставит старшую Opus 5. | Предпосылка держится. |
| layout-steps-chat | тот же `:194` | `task-decomposition` назван; переход и перестройка попадают в ту же ячейку как остальные. | Предпосылка держится. |
| close-steps-medium, исходная запись | тот же `:194` плюс шаг извлечения | Ячейка называет расползание и отбор правил. Извлечение решений ячейка не вызывает: закрытие пишет решения само. | Для расползания и отбора правил предпосылка держится. Для извлечения решений исходное основание опровергнуто — не довод против альтернатив. Решение уже заменено ответом 2026-12-20. |
| close-steps-medium, ответ 2026-12-20 | `.cursor/skills/openspec-archive-change/SKILL.md:243` | Шаг 5 сам читает отчёты и пишет файлы решений («Automatically extract all»). Вызова архитектора в этом шаге нет. Отбор правил — шаг 5.5 (`:290`). | Предпосылка держится. |
| keep-models | `.cursor/rules/model-selection.mdc:186` | Тяжёлый разбор на старшей Opus 5; соседние строки держат обычный разбор, сверку, глубокий разбор, план и проверку нескольких срезов. | Предпосылка держится. |
| tools-import | `reports/design-challenge-2026-12-20-2.md` | Доноры `mxl-compile` v1.64 и `mxl-decompile` v1.32 на месте, хэши совпадают с задачами S4. Макет `tg_МакетЗаголовок` на месте, 2785 байт. | Предпосылка держится. Нового замера в этом прогоне не делалось: готовность задач не пересматривает закрытое без нового факта. |

Секцию `## Premise conflicts` не пишу: код не опровергает предпосылку действующего закрытого решения. Ранее записанное опровержение исходной записи close-steps-medium уже закрыто ответом 2026-12-20.

## Классификация выводов

Леджер прошлого прогона готовности: G1 и G2 того отчёта. Уже учтено оркестратором как закрытое текстом S4.13, S4.18, S5.15, S5.19; путь схемы — копия из расширения. Этот прогон перепроверил текущий текст и подтвердил закрытие.

- **G1** — повтор — закрыт текстом — S5.15 расширяет Инвариант 3 и общие фразы write-guard на `1c-skd/edit`; S5.19 это сверяет.
- **G2** — повтор — закрыт текстом — S2.9 пункты про макет не пишет; S4.13 и S4.18 задают «Форму разрешения», Инвариант 3 и побайтный круг.

Новых открытых пунктов нет.

## Дельта закрытого и открытого

- Закрыто текстом: G1, G2 прошлого прогона готовности.
- Открыто: нет.

## Пробелы

Нет. Вопроса заказчику нет. Рабочие задачи можно выполнять as-is.

К сведению, не пробел готовности: скобка `1c-agent-delegation.mdc:9` («Template.xml: compile только при разрешении apply») после S5 останется неточной для `1c-skd/edit`. Файл вне охвата. S5.19 читает скобку и записывает расхождение в `debug.md`. Повторно не открывается.

## Согласованность с архивом

- Сценарий архива «Resume does not overwrite recorded mode» и формулировка «не перезаписывать логикой пропуска» сохраняются; S2.9 велит отнести их к логике пропуска и пустому режиму.
- ADR-0018 не заменяется: молчаливый выбор режима запрещён, источник смены — слова пользователя.
- ADR-0011: исключения модели остаются в одной таблице шагов; S3.1–S3.3 правят эту таблицу.
- ADR-0025: проверка нескольких срезов остаётся на старшей модели; S3.4 это сверяет.
- ADR-0007: правок BSL нет, `developer: n/a` уместен.

## Источники

- `openspec/changes/update-form-validate/proposal.md` — Why, What Changes, Acceptance Criteria, `form_mode: n/a`
- `openspec/changes/update-form-validate/design.md` — решения 1–7, Behavior Contract, Blast Radius, Slices
- `openspec/changes/update-form-validate/tasks.md` — срезы S1–S5, изменённые S1.2, S2, S3.4, S3.5, S4, S5
- `openspec/changes/update-form-validate/specs/managed-form-validation/spec.md`
- `openspec/changes/update-form-validate/specs/split-form-layout-modes/spec.md`
- `openspec/changes/update-form-validate/specs/subagent-model-mapping/spec.md`
- `openspec/changes/update-form-validate/debug.md` § Verify decision ledger, External Contract Ledger
- `.cursor/skills/1c-forms/edit/scripts/form-edit.ps1:811`
- `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` — текущая копия без BOM, 13260 байт
- `.cursor/rules/model-selection.mdc:186`, `:194`
- `.cursor/rules/forms-mxl-mode-gate.mdc:8`, `:19`, `:129–136`, `:156`
- `.cursor/rules/1c-xml-write-guard.mdc:19`, `:24`, `:61`
- `.cursor/rules/1c-no-metadata-creation.mdc:44`
- `.cursor/rules/1c-agent-delegation.mdc:9`
- `.cursor/skills/openspec-archive-change/SKILL.md:243`, `:290`
- `.cursor/skills/openspec-new-change/SKILL.md:211`
- `.cursor/skills/1c-agent-patterns/SKILL.md:244`
- `.cursor/skills/openspec-verify-change/SKILL.md` § Layer 1
- `.cursor/skills/openspec-apply-change/SKILL.md` — Forms mode, Resume with pending verdict, таблица типов, pause-wait, Guardrails
- `.cursor/docs/faq-kit.md` § «Режим формы»
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-form-validate\scripts\form-validate.ps1`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-form-edit\scripts\form-edit.ps1:16–19`, `:175–177`, `:8452`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\tools\1c-skd-edit\scripts\skd-edit.ps1:96–98`, `:104`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\docs\form-manage.md`, `mxl-manage.md`, `skd-manage.md`
- `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\NOTICE.md`
- `C:\GitHub\TRS33\openspec\changes\trs-dump-port\debug.md:811`
- `C:\GitHub\TRS33\src\ТРС33\cfe\ТаграсОсновноеРасширение\Reports\АнализЖурналаРегистрации\Templates\ОсновнаяСхемаКомпоновкиДанных\Ext\Template.xml`
- `C:\GitHub\TRS33\src\ТРС\cf\Reports\АнализЖурналаРегистрации\Templates\ОсновнаяСхемаКомпоновкиДанных.xml` — uuid `246571fb-38c7-4da6-929d-d8b44bc3437c`
- `C:\GitHub\TRS33\src\ТРС\cf\Ext\ParentConfigurations.bin` — запись `0,0,246571fb-…`
- `C:\GitHub\TRS33\src\ТРС33\cfe\ТаграсОсновноеРасширение\Reports\ИсторияСогласования\Templates\tg_МакетЗаголовок\Ext\Template.xml`
- `openspec/changes/archive/2026-09-02-skip-form-mode-module-only/specs/split-form-layout-modes/spec.md`
- `openspec/changes/archive/2026-11-10-handoff-empty-explore/specs/split-form-layout-modes/spec.md`
- `openspec/adrs/ADR-0011`, `ADR-0018`, `ADR-0025`, `ADR-0007`
