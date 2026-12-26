---
report_type: architecture
generated_at: 2026-12-26
agent: onec-code-architect
mode: task-decomposition
scope:
  change: kit-delivery-align
  slices: [S1, S2, S3]
  files:
    - openspec/specs/kit-distribution/spec.md
    - README.md
    - .cursor/docs/kit-template-workflow.md
    - .cursor/docs/delivery-integrity.md
    - .cursor/docs/faq-kit.md
    - .cursor/docs/quick-start.md
    - AGENTS.md
    - .cursor/rules/1c-agent-delegation.mdc
    - .cursor/rules/project-paths.mdc
    - .cursor/rules/code-truth-gate.mdc
    - .cursor/rules/knowledge-format.mdc
    - .cursor/rules/architect-gate.mdc
    - .cursor/rules/precedent-regression-gate.mdc
    - .cursor/skills/openspec-explore/SKILL.md
    - .cursor/skills/openspec-new-change/SKILL.md
    - .cursor/skills/openspec-verify-change/SKILL.md
    - .cursor/skills/openspec-apply-change/SKILL.md
    - .cursor/skills/openspec-archive-change/SKILL.md
    - .cursor/skills/openspec-extend-change/SKILL.md
    - .cursor/skills/openspec-status/SKILL.md
    - .cursor/skills/openspec-knowledge-audit/SKILL.md
    - .cursor/skills/review/SKILL.md
    - .cursor/docs/glossary.md
    - openspec/glossary.md
    - .cursor/docs/chat-lexicon.md
  modules: []
  capabilities:
    - kit-distribution
    - kit-protocol-coherence
    - knowledge-fact-recording
    - change-series-roadmap
related_reports:
  - reports/architecture-2026-12-26-slice-decomposition.md
  - reports/architecture-2026-12-26-kit-delivery-align.md
confidence: high
open_questions_count: 0
superseded_by: null
---

# Декомпозиция задач — kit-delivery-align

Kit-заявка: правки markdown, правил и навыков. Кода 1С, форм, макетов и `.bsl` нет. Карточка проекта и список знаний не создаются. Публикация ветки шаблона в заявку не входит. Runtime-файлы кита этим прогоном не правились: записаны только `tasks.md` и этот отчёт.

## KB references

- Discovery пуст: таксономия есть, `_index.yaml` нет, файлов фактов нет — пустой список, совпадений нет. Отдельных KB-ID для `used` / `conflict` нет.
- Пустой набор фактов: not relevant как источник фактов; штатная пустая база — предмет среза S2, список в ките не создаётся.
- ADR-0033: used — задачи не заводят карточку проекта и каталог серий; чинится чтение отсутствия.

## Источники нарезки

- `proposal.md` `## Результат` — три независимых пользовательских исхода.
- `design.md` `## Slices` — три среза, Primary, покрытие 14 сценариев, зависимости «нет».
- `reports/architecture-2026-12-26-slice-decomposition.md` — утверждённая нарезка.
- `reports/architecture-2026-12-26-kit-delivery-align.md` — хозяева стыков и карта файлов.
- Дельты `specs/**/spec.md` — имена Requirement и Scenario для метаданных срезов.

Open Questions в design: нет. Продуктовой развилки нет.

## Объём

Пофайловая нарезка дала Full: 11 рабочих задач S1, 20 рабочих задач S2, 6 рабочих задач S3, плюс три приёмки. Количество задач само по себе нарезку не задаёт. Три среза сохранены, потому что исходы независимы.

Порядок apply удобнее S1 → S2 → S3. Задачи следующего среза не ждут `S<N>.accept` предыдущего.

## S1 — состав ветки шаблона

Primary достижим задачами среза: хозяин `openspec/specs/kit-distribution/spec.md` сейчас описывает снятую ветку (`openspec/specs/`, `openspec/adrs/`, без `tools/`); карта `README.md` уже ближе к живому дереву. Без выравнивания хозяина Primary не закрывается.

| ID | Файл | Аспект |
|---|---|---|
| S1.1 | `openspec/specs/kit-distribution/spec.md` | состав ветки шаблона и `.gitignore` |
| S1.2 | тот же хозяин | публикация: снять каталог разработки, оставить утилиты |
| S1.3 | `README.md` | карта для человека |
| S1.4 | `.cursor/docs/kit-template-workflow.md` | рецепт без второго закона |
| S1.5 | `.cursor/docs/delivery-integrity.md` | чеклист сверяет с хозяином |
| S1.6 | `.cursor/docs/faq-kit.md` | короткий указатель, правка только при расхождении |
| S1.7 | `.cursor/docs/quick-start.md` | короткий указатель, правка только при расхождении |
| S1.8 | `AGENTS.md` | указатель состава; указатель словаря не трогать |
| S1.9 | дельта `specs/kit-distribution/spec.md` | сверка с хозяином |
| S1.10 | хозяин + рецепт | сценарии публикации по тексту |
| S1.11 | карта, рецепт, чеклист, указатели | нет второго перечня; политика `.gitignore` |

Внутрисрезовые зависимости: карта, рецепт, чеклист и указатели ждут S1.1; рецепт и сверка публикации ждут S1.2; S1.11 ждёт указатели и дельту.

Покрытие сценариев S1:

| Scenario | Где закрыт |
|---|---|
| После публикации на main нет архивов | S1.10 |
| Человек читает карту на ветке шаблона | optional `S1.accept` (входит в Then Primary) |
| Обновить поставку после правок kit | S1.10 |

Публикацию не запускать. Инвариант «публикация вне заявки» остаётся в design, не в blocking-приёмке.

## S2 — кит без карточки и без списка знаний

Primary — вход исследования. Навык исследования до брифа читает и карточку (`openspec-explore/SKILL.md:54`, `:205`), и список знаний (там же и шаг 1.6). Оба чтения входят в срез.

Хозяин обхода карточки: расширить `.cursor/rules/1c-agent-delegation.mdc:35`. Сейчас якорь опускает только блок путей.

Хозяин пустой базы: `.cursor/rules/knowledge-format.mdc` § DISCOVERY уже записан (`:371-374`). Задача S2.12 — сверка, не перепись алгоритма.

Места обязательного чтения карточки без ветки «файла нет»:

- навыки: explore `:54`/`:205`; new `:68`/`:217`; verify `:187`/`:318`; apply `:78`/`:126`; archive `:91`/`:176`; extend `:67`/`:199`; status `:58`; review `:82`/`:205`/`:339`
- правила: `code-truth-gate.mdc:26`; `project-paths.mdc:15`

Места чтения списка без вызова хозяина пустой базы:

- `openspec-knowledge-audit/SKILL.md:42` и `:85`
- explore `:54` (буквальный путь; шаг 1.6 уже отсылает к format)
- `architect-gate.mdc:71`
- `precedent-regression-gate.mdc:71`
- extend `:69`/`:74` ( `:317` уже говорит «если файлы есть»)

Не входят в задачи: `capture-to-project.mdc`, `init-project-protocol.md`, `openspec-knowledge-init/SKILL.md` (уже читает карточку «если есть»), карточки агентов (omit уже у делегирования / writer). Карточка проекта и `_index.yaml` не создаются.

| ID | Файл | Аспект |
|---|---|---|
| S2.1 | `1c-agent-delegation.mdc` | хозяин обхода карточки |
| S2.2 | `project-paths.mdc` | ссылка на обход; пути из карточки, когда файл есть |
| S2.3–S2.11 | навыки цикла, code-truth, review | ссылка без своей копии обхода |
| S2.12 | `knowledge-format.mdc` | сверка уже записанного правила |
| S2.13 | explore | вызов DISCOVERY |
| S2.14 | knowledge-audit | вызов хозяина; `--reindex` не лечит пустую базу |
| S2.15–S2.16 | architect-gate, precedent-regression-gate | вызов хозяина |
| S2.17 | extend | вызов хозяина |
| S2.18 | сверка обхода | Scenario «Карточка проекта есть» |
| S2.19 | сверка пустой базы | Scenario «Факты есть, списка нет» |
| S2.20 | бюджет always-apply | короткая ветка не выше порога чеклиста |

Зависимости: ссылки на обход ждут S2.1; вызовы пустой базы ждут S2.12; S2.17 также ждёт S2.13; сверки ждут правок своих файлов; бюджет ждёт S2.1.

Покрытие сценариев S2:

| Scenario | Где закрыт |
|---|---|
| Исследование в ките без карточки проекта | Primary `S2.accept` |
| Создание заявки в ките без карточки проекта | optional `S2.accept` |
| Карточка проекта есть | S2.18 |
| Исследование в ките без списка знаний | Primary `S2.accept` |
| Проверка знаний в ките без списка | optional `S2.accept` |
| Факты есть, списка нет | S2.19 |

User Task Contract: в `S2.<M>` нет обязанностей пользователя на стенде. Наблюдаемый исход исследования — Primary. Optional на той же границе: создание kit-only заявки и проверка знаний.

## S3 — один словарь поставки

Хозяин `.cursor/docs/glossary.md` уже знает серию (`:18-25`). Указатель `AGENTS.md:13` уже ведёт на хозяина. Второй файл `openspec/glossary.md:3` называет себя единым словарём и серии не знает. Живые `.cursor/**` на второй файл не ссылаются.

Соседние тексты серии в faq, индексе и файле поставки уже указывают на краткий старт — S3.5 сверка, без переписи, если поведение действует.

| ID | Файл | Аспект |
|---|---|---|
| S3.1 | `.cursor/docs/glossary.md` | сверка терминов серии, без переписи если полно |
| S3.2 | `openspec/glossary.md` | короткая ссылка без статей и без «единый словарь» |
| S3.3 | `AGENTS.md` | указатель уже на хозяина |
| S3.4 | `chat-lexicon.md` | остаётся отдельным |
| S3.5 | faq, индекс, рецепт | соседние тексты серии не ломаются |
| S3.6 | живые указатели | ведут на словарь поставки |

Покрытие сценариев S3:

| Scenario | Где закрыт |
|---|---|
| Словарь открывают по указателю поставки | Primary `S3.accept` |
| Второй словарь не держит копию статей | optional `S3.accept` |
| Словарь называет термины серии | optional `S3.accept` (входит в Then Primary) |
| Частый вопрос отсылает к краткому старту | optional `S3.accept` / S3.5 |
| Индекс и файл поставки ведут к краткому старту | optional `S3.accept` / S3.5 |

`chat-lexicon.md` не сливается. Удалять `openspec/glossary.md` не обязательно.

## Граф зависимостей срезов

- S1 → нет
- S2 → нет
- S3 → нет

Общий `AGENTS.md` (состав в S1, словарь уже указывает на хозяина) зависимость приёмки не создаёт. S1 принимается без S2 и S3. S2 принимается без S1 и S3. S3 принимается без S1 и S2.

Циклов нет.

## User Task Contract

От пользователя: только `S<N>.accept` на границе среза. Ручного конфигурирования нет. В `S<N>.<M>` агент правит тексты и сверяет по чтению файлов. Обязанности публиковать ветку шаблона, создавать карточку или список, проверять команды на стенде нет.

## Simplicity Check

- **Viable alternatives:**
  1. Пофайловые атомарные задачи внутри трёх утверждённых срезов.
  2. Сгруппировать несколько файлов в одну задачу «согласовать указатели» / «заменить все чтения карточки».
  3. Склеить три среза в один список без `# Срез`.
- **Selected simplest viable design:** вариант 1. Правило нарезки — 1 файл, 1 аспект; срезы уже утверждены в design.
- **Why not simpler:** вариант 2 прячет, какой файл ещё держит старое чтение. Вариант 3 ломает независимую приёмку трёх исходов.
- **Complexity budget:**
  - Files touched: хозяин состава, карта, рецепт, чеклист, указатели; якорь обхода и места чтения карточки; вызовы пустой базы; второй словарь
  - Hooks/intercepts: 0
  - New procedures/functions: 0
  - New user-facing files: 0
  - Conditional branches: карточка есть / нет; пустая база / факты без списка; указатель уже согласован / править

## Что не входит

- Создание `openspec/project.md` или `_index.yaml`.
- Правка запрета каталога серий и карточки в поставке кита.
- Публикация ветки шаблона.
- Слияние `chat-lexicon.md`.
- Правка runtime-файлов этим прогоном декомпозиции.
- Обязательная правка сироты `AGENTS.md` на спецификацию, которой на ветке шаблона нет (долг design, не блокер).

## Self-check формата tasks.md

- H1 `# Срез S<N>` без `# Фаза`.
- Под каждым H1 блок метаданных с `**Primary acceptance:**`.
- ID с префиксом среза.
- Ровно одна `S<N>.accept` на срез; первый sub-bullet — Primary.
- Маркер `<!-- slice-gate: ... -->` после приёмки.
- Каждый Scenario дельт покрыт Primary, optional или `S<N>.<M>`.
- Формулировки задач: глагол + файл + бизнес-результат + ссылка на D<N>.
