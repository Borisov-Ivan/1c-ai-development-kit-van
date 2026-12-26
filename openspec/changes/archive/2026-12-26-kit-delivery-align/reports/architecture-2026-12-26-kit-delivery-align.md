---
report_type: architecture
generated_at: 2026-12-26
agent: onec-code-architect
mode: design
scope:
  change: kit-delivery-align
  slices: []
  files:
    - openspec/specs/kit-distribution/spec.md
    - README.md
    - .cursor/docs/kit-template-workflow.md
    - .cursor/docs/delivery-integrity.md
    - .cursor/docs/faq-kit.md
    - .cursor/docs/quick-start.md
    - AGENTS.md
    - .cursor/docs/glossary.md
    - openspec/glossary.md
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
  modules: []
  capabilities:
    - kit-distribution
    - knowledge-fact-recording
    - always-apply-context-budget
    - change-series-roadmap
related_reports:
  - reports/exploration-2026-12-26-kit-delivery-main.md
  - reports/exploration-2026-12-26-kit-passport-knowledge.md
  - reports/exploration-2026-12-26-kit-dictionaries.md
confidence: high
open_questions_count: 0
superseded_by: null
---

# Architecture: kit-delivery-align

## Вводные

- **Исходный запрос:** выбрать один подход, при котором спека поставки совпадёт с живой веткой `main`, кит без паспорта и без списка знаний читается одним обходом, словарь поставки один.
- **Область:** репозиторий кита 1С (не конфигурация); узел 3 серии `kit-coherence`.
- **Объекты / пути из постановки:** тексты поставки и ветка `main`; паспорт `openspec/project.md`; список знаний `openspec/knowledge/_index.yaml`; словари `.cursor/docs/glossary.md` и `openspec/glossary.md`.
- **Симптом:** описание поставки расходится с живой `main`; навыки велят читать паспорт и список знаний, которых в ките нет; два файла называют себя единым словарём.
- **Вопрос:** какой текст хозяин состава `main`, какой один обход чтения паспорта, как читать пустую базу знаний и какой словарь остаётся единственным для поставки.

## KB references

- Discovery пуст: таксономия есть, `_index.yaml` нет, файлов фактов нет — пустой список, совпадений нет. Отдельных KB-ID для `used` / `conflict` нет.

## Task

Спроектировать постановку заявки `kit-delivery-align` с четырьмя ответами:

1. какой текст — хозяин состава ветки `main`;
2. какой один обход чтения паспорта действует в ките без `openspec/project.md`;
3. как читать пустую базу знаний без списка;
4. какой словарь остаётся единственным для поставки.

Уже решено серией и в этой постановке не пересматривается: у каждого стыка один текст-хозяин; пустая база кита штатна, индекс через knowledge-init не создаётся; паспорт кита «чтобы ссылка появилась» не создавать; запрет каталога серий в поставке в эту заявку не входит; смена хозяина цикла и свёртка навыков не входят; запрет «от противного» переписывается как действие.

Расхождение отчётов, которое закрывает выбор хозяина: отчёт поставки предлагает после выравнивания сделать хозяином `kit-distribution/spec.md`; отчёт паспорта предлагает оставить хозяином README + delivery-integrity + kit-template-workflow и выровнять спеку под них.

## Complexity

Medium: четыре стыка, несколько файлов поставки и чтений навыков, один выбор хозяина на каждом стыке. Метаданных 1С и `.bsl` нет.

## Chosen Approach

**Approach**: Minimal changes — выровнять уже существующие хозяева стыков, остальные тексты ссылаются и свою копию закона не держат.

**Rationale**:

- Хозяин состава `main` — `openspec/specs/kit-distribution/spec.md` после выравнивания с живой веткой. README, рецепт поставки и чеклист совпадают с деревом, но серия требует одного хозяина. Три согласованных текста без хозяина снова разъедутся, как уже разъехалась спека после переноса `tools/`.
- Обход паспорта — расширить уже сказанное always-apply якорем `1c-agent-delegation.mdc:35` с блока путей до любого обязательного чтения. Новый файл обхода не нужен. Паспорт в ките не создаётся.
- Пустая база читается по уже написанному Discovery в `knowledge-format.mdc:371-372`. Аудит, вход исследования и гейты вызывают этот алгоритм, свой не заводят. Список не создаётся.
- Словарь поставки — `.cursor/docs/glossary.md`. Второй файл на `develop` перестаёт быть копией статей.

Альтернатива отчёта паспорта (хозяин = три текста поставки) отклонена: это три хозяина одного стыка. Альтернатива «хозяин = README» отклонена: README не требование эволюции и в проект 1С не копируется; спека тогда продолжит жить отдельной жизнью.

## Simplicity Check

- **Viable alternatives**:
  1. Хозяин состава — выровненная спека; README — человеческая карта на `main`; workflow и integrity — ссылка, без второго списка.
  2. Хозяин состава — README + delivery-integrity + kit-template-workflow; спека копирует их формулировку.
  3. Хозяин состава — README; спека и docs ссылаются на README.
  4. Обход паспорта: копировать ветку «файла нет» в каждый навык своим текстом.
  5. Пустая база: создать пустой `_index.yaml` в ките, чтобы чтение списка не падало.
- **Selected simplest viable design**: вариант 1 плюс один обход паспорта у существующего always-apply якоря, одно чтение пустой базы у формата знаний, один словарь поставки. Файлы не создаются. Индекс и паспорт не появляются.
- **Why not simpler**: оставить три согласованных текста хозяевами нельзя — серия требует одного хозяина. Сделать хозяином README нельзя: на `develop` закон эволюции — спека, и узел требует, чтобы спека поставки совпала с живой `main`. Создать паспорт или пустой список проще для чтения, но серия это запрещает: чинится чтение отсутствия.
- **Complexity budget**:
  - Files touched: спека поставки + карта README + 3–4 указателя поставки + якорь обхода паспорта + места обязательного чтения паспорта + места чтения списка знаний + второй словарь.
  - Hooks/intercepts: 0
  - New procedures/functions: 0
  - Conditional branches / feature flags: одна ветка «файла нет» у чтения паспорта; ветки пустой базы уже есть у хозяина формата.

## Found Patterns

### Pattern 1: Живая main совпадает с README, рецептом и чеклистом

- **Where**: `README.md:34`; `.cursor/docs/kit-template-workflow.md:32`; `.cursor/docs/delivery-integrity.md:20`
- **Usage**: человек, клонирующий `main`, и агент в поставленном проекте читают эти тексты. На `main` каталога `openspec/` нет.
- **Evidence**: `reports/exploration-2026-12-26-kit-delivery-main.md` § «Факты: состав веток»; сверка оркестратора: живая `main` = `.cursor`, `.gitignore`, `AGENTS.md`, `README.md`, `tools`; нет `openspec/`.
- **Confidence**: high
- **Applicability**: это текущая правда дерева. После выравнивания те же фразы остаются картой и сверкой, законом становится спека.

### Pattern 2: Спека поставки претендует на закон и описывает снятую main

- **Where**: `openspec/specs/kit-distribution/spec.md:5`, `:21`, `:25`, `:28`, `:32`
- **Usage**: Purpose называет состав дистрибутива и роль веток. Requirement `:21` требует на `main` `openspec/specs/` и `openspec/adrs/` и запрещает `tools/`. Cleanup `:28`/`:32` снимает утилиты.
- **Evidence**: чтение спеки 2026-12-26; отчёт поставки § «kit-distribution/spec.md». Файл есть только на `develop`.
- **Confidence**: high
- **Applicability**: хозяин уже назван по роли. Его нужно выровнять, не заводить третий список.

### Pattern 3: Обход отсутствующего паспорта уже есть у делегирования

- **Where**: `.cursor/rules/1c-agent-delegation.mdc:35`; `.cursor/rules/project-paths.mdc:27`; `.cursor/docs/marker-canon.md:27`
- **Usage**: пути в промпт агента; в kit файла нет, блок опускается. Маркеры без паспорта работают на baseline.
- **Evidence**: чтение якоря; отчёт паспорта § «Существующие обходы».
- **Confidence**: high
- **Applicability**: тот же якорь становится хозяином любого обязательного чтения паспорта. Всегда-apply бюджет: сейчас сумма always-apply + `AGENTS.md` ≈ 25,5 КБ при пороге 34 КБ; короткая ветка чтения умещается, длинный алгоритм в always-apply не кладётся.

### Pattern 4: Навыки цикла велят читать паспорт без ветки «файла нет»

- **Where**: `openspec-explore/SKILL.md:54` и `:205`; `openspec-new-change/SKILL.md:68` и `:217`; `openspec-verify-change/SKILL.md:187`; `openspec-apply-change/SKILL.md:78`; `openspec-archive-change/SKILL.md:91`; `openspec-status/SKILL.md:58`
- **Usage**: исследование, создание, проверка, реализация, закрытие, снимок читают паспорт как обязательный файл.
- **Evidence**: чтение указанных строк; отчёт паспорта, таблица обязательных чтений.
- **Confidence**: high
- **Applicability**: каждое такое чтение ссылается на один обход хозяина, свою копию обхода не держит.

### Pattern 5: Пустая база уже описана форматом знаний

- **Where**: `.cursor/rules/knowledge-format.mdc:286` и `:371-372`; `openspec/specs/knowledge-fact-recording/spec.md:21`; `openspec-archive-change/SKILL.md:70-72`; `openspec-knowledge-add/SKILL.md:108-109`
- **Usage**: нет списка и нет фактов = пустой список. Список не создаётся. knowledge-init список не пишет (`openspec-knowledge-init/SKILL.md:45`).
- **Evidence**: чтение формата и спеки записи фактов; на диске `develop` только `_taxonomy.yaml`.
- **Confidence**: high
- **Applicability**: аудит и вход исследования читают ту же ветку, а не требуют открыть отсутствующий файл.

### Pattern 6: Аудит и вход называют отсутствующий список

- **Where**: `openspec-knowledge-audit/SKILL.md:42`; `openspec-explore/SKILL.md:54`; `architect-gate.mdc:71`; `precedent-regression-gate.mdc:71`
- **Usage**: велят прочитать `_index.yaml` без ветки пустой базы. Шаг 1.6 explore уже отсылает к format; буквальный список допустимых чтений `:54` всё равно называет путь.
- **Evidence**: чтение строк; отчёт паспорта, таблица чтений списка.
- **Confidence**: high
- **Applicability**: эти места вызывают Discovery хозяина, свой алгоритм не пишут.

### Pattern 7: Словарь поставки уже указан живыми текстами

- **Where**: `AGENTS.md:13`; `.cursor/docs/delivery-integrity.md:14`; `openspec/specs/always-apply-context-budget/spec.md:58`; `.cursor/docs/glossary.md:18-25`
- **Usage**: термины поставки и серия заявок живут в файле внутри `.cursor/`. `openspec/glossary.md` на `main` нет, серии не знает, живые `.cursor/**` на него не ссылаются.
- **Evidence**: чтение словарей; отчёт словарей; grep `.cursor` по `openspec/glossary` — совпадений нет.
- **Confidence**: high
- **Applicability**: хозяин уже назван указателями. Второй файл снимается с роли копии.

### Pattern 8: Один хозяин стыка — правило серии

- **Where**: `openspec/roadmaps/kit-coherence/decisions.md:17`
- **Usage**: остальные файлы ссылаются, свою копию не держат.
- **Evidence**: решения серии; узел 2 серии уже так выровнял хозяев маршрута.
- **Confidence**: high
- **Applicability**: тот же приём на четырёх стыках узла 3.

## Existing Mechanisms

Перед выбором сверены уже работающие механизмы кита. Новый файл, новый каталог и новая команда не нужны.

| Механизм | Что уже делает | Как используется в выбранном подходе |
|---|---|---|
| `openspec/specs/kit-distribution/spec.md` | Требование состава дистрибутива и роли веток на `develop` | Выравнивается с живой `main` и остаётся хозяином состава |
| `README.md` | Устройство репозитория; есть на `main`, в проект не копируется | Человеческая карта; состав совпадает со спекой, второго закона нет |
| `.cursor/docs/kit-template-workflow.md` | Рецепт копирования и публикации; `AGENTS.md` зовёт его поставкой | Шаги публикации остаются; список состава `main` — ссылка на хозяина |
| `.cursor/docs/delivery-integrity.md` | Чеклист перед версией | Пункт состава сверяет дерево с хозяином, не держит второй перечень «как должно быть» |
| `1c-agent-delegation.mdc:35` | В kit файла нет, блок путей опускается | Хозяин одного обхода чтения паспорта |
| `project-paths.mdc` | Пути cf/cfe из паспорта | Когда паспорт есть — хозяин путей. Когда нет — ссылка на обход |
| `marker-canon.md:27` | Zero-config маркеров без паспорта | Остаётся хозяином overlay; обход чтения на него опирается |
| `knowledge-format.mdc` § DISCOVERY | Пустая база = пустой список | Хозяин чтения списка; аудит и вход вызывают его |
| `knowledge-fact-recording/spec.md` | Первая запись создаёт факт и список; knowledge-init список не пишет | Не меняется; индекс в ките не создаётся |
| `.cursor/docs/glossary.md` | Словарь поставки, едет в проект, знает серию | Единственный словарь терминов поставки |
| `chat-lexicon.md` | Жаргон чата | Отдельный словарь, с общим глоссарием не сливается |
| ADR-0033 | В поставке кита паспорт и каталог серий не заводятся | Не отменяется |

Уровни existing-mechanism-priority: выбран уровень 1–2 — использовать и чуть расширить существующие хозяева. Уровень 4 (новый файл обхода, новый индекс, новый паспорт) не нужен.

## Assumptions

- **Assumption 1**: состав верхнего уровня живой `main` на дату постановки тот же, что в отчёте поставки и сверке оркестратора.
  - **Confidence**: high
  - **Verification**: `git ls-tree --name-only main` перед apply; смена состава верхнего уровня останавливает выравнивание спеки.
- **Assumption 2**: отставание `.cursor` на `main` от `develop` (пять коммитов на дату исследования) состав верхнего уровня не меняет.
  - **Confidence**: high
  - **Verification**: публикация `main` в эту заявку не входит, пока верхний уровень тот же.
- **Assumption 3**: короткая ветка чтения паспорта в always-apply не пробьёт порог 34 КБ.
  - **Confidence**: high
  - **Verification**: пункт 7 чеклиста `delivery-integrity.md` после правки якоря.

## Open Questions

Открытых вопросов нет. Продуктовой развилки для заказчика нет: четыре ответа закрываются выбором хозяев существующих текстов, наблюдаемое поведение ветки `main` и проекта 1С не меняется.

## Clarifications

### Decision 1: Хозяин состава main

- **Question**: спека или тройка README + integrity + workflow?
- **Answer**: хозяин — выровненная `kit-distribution/spec.md`. README остаётся человеческой картой на `main`, где спек нет.
- **Impact**: спека перестаёт описывать снятую ветку; остальные тексты ссылаются и не держат второй закон.

### Decision 2: Обход паспорта

- **Question**: куда класть один обход?
- **Answer**: расширить `1c-agent-delegation.mdc:35`. Навыки и гейты ссылаются. Паспорт не создавать.
- **Impact**: кит без `project.md` читается одним обходом, не только при записи кода.

### Decision 3: Пустая база

- **Question**: создавать список или чинить чтение?
- **Answer**: чинить чтение по `knowledge-format.mdc`. Индекс не создавать.
- **Impact**: аудит и исследование в пустом ките заканчиваются пустым списком, не ошибкой отсутствующего файла.

### Decision 4: Словарь

- **Question**: какой файл единственный?
- **Answer**: `.cursor/docs/glossary.md`. `openspec/glossary.md` больше не копия статей.
- **Impact**: на `develop` нельзя открыть второй «единый словарь» без серии.

## Architecture

### Components

```mermaid
graph TD
    Spec["kit-distribution spec: хозяин состава"]
    Readme["README: карта на main"]
    Workflow["kit-template-workflow: рецепт"]
    Integrity["delivery-integrity: сверка"]
    Pointers["faq / quick-start / AGENTS"]
    LiveMain["живая ветка main"]
    Deleg["1c-agent-delegation: обход паспорта"]
    Skills["навыки цикла и гейты"]
    Format["knowledge-format: пустая база"]
    Audit["audit / explore / gates"]
    Gloss[".cursor/docs/glossary.md"]
    EvolGloss["openspec/glossary.md: ссылка"]

    Spec --> Readme
    Spec --> Workflow
    Spec --> Integrity
    Spec --> Pointers
    Spec --> LiveMain
    Deleg --> Skills
    Format --> Audit
    Gloss --> EvolGloss
```

#### Component 1: Хозяин состава main

- **Path**: `openspec/specs/kit-distribution/spec.md`
- **Responsibility**: единственный закон состава ветки `main` и состава копирования в проект на `develop`.
- **Dependencies**: живое дерево `main`; публикация снимает `openspec/` целиком.
- **Evidence**: Purpose `:5`; текущее требование `:21` расходится с деревом.
- **Interface**:
  - Requirement состава копирования — `.cursor/**` + `AGENTS.md`; `tools/` в проект не копируются.
  - Requirement ветки `main` — состав после выравнивания (см. Implementation Map).
  - Requirement публикации — слияние и снятие `openspec/`; `tools/` остаются.

#### Component 2: Человеческая карта и указатели

- **Path**: `README.md`, `.cursor/docs/kit-template-workflow.md`, `.cursor/docs/delivery-integrity.md`, `.cursor/docs/faq-kit.md`, `.cursor/docs/quick-start.md`, `AGENTS.md`
- **Responsibility**: карта для человека на `main`; рецепт публикации; сверка дерева; короткие указатели.
- **Dependencies**: хозяин состава.
- **Evidence**: `AGENTS.md:5`; `kit-template-workflow.md:50`; `quick-start.md:5`.
- **Interface**: состав называют ссылкой на хозяина либо одной согласованной фразой без расхождения. Шаги merge/cleanup остаются у рецепта.

#### Component 3: Обход чтения паспорта

- **Path**: `.cursor/rules/1c-agent-delegation.mdc`
- **Responsibility**: один обход, если `openspec/project.md` нет.
- **Dependencies**: `marker-canon.md` для overlay; `project-paths.mdc` для путей, когда файл есть.
- **Evidence**: текущая строка `:35`; always-apply.
- **Interface**: файл есть — читать. Файла нет — штатное состояние кита, паспорт не создавать, блок путей опустить, overlay пуст.

#### Component 4: Чтение пустой базы

- **Path**: `.cursor/rules/knowledge-format.mdc` § DISCOVERY
- **Responsibility**: одно правило: нет списка и нет фактов = пустой список.
- **Dependencies**: наличие `_taxonomy.yaml`; набор файлов фактов как у `--reindex`.
- **Evidence**: `:371-372`; archive и knowledge-add уже так читают.
- **Interface**: Discovery возвращает пустой список; `--reindex` на пустом каталоге без фактов не предлагается.

#### Component 5: Словарь поставки

- **Path**: `.cursor/docs/glossary.md`
- **Responsibility**: единственный словарь терминов, который едет в проект.
- **Dependencies**: указатели `AGENTS.md`, integrity, спека бюджета контекста.
- **Evidence**: `AGENTS.md:13`; серия в `:18-25`.
- **Interface**: термины правятся только здесь. `openspec/glossary.md` указывает сюда и списка статей не держит.

### Data Flow

```mermaid
sequenceDiagram
    participant Dev as develop
    participant Spec as kit-distribution
    participant Pub as публикация
    participant Main as main
    participant Agent as навык в ките
    participant Pass as паспорт
    participant KB as база знаний

    Dev->>Spec: выровнять состав с живой main
    Spec->>Dev: README и docs ссылаются на хозяина
    Pub->>Main: слияние и снятие openspec
    Note over Main: спеки на main нет; человек читает README
    Agent->>Pass: читать, если файл есть
    Pass-->>Agent: файла нет — обход хозяина
    Agent->>KB: Discovery по format
    KB-->>Agent: списка нет и фактов нет — пустой список
```

**Flow description**:

1. На `develop` хозяин состава выравнивается с живой `main`.
2. Карта, рецепт, чеклист и указатели больше не держат второй закон.
3. Публикация `main` в эту заявку не входит; следующая публикация заберёт согласованные тексты `.cursor/` и README.
4. В ките навык читает паспорт только если файл есть; иначе один обход.
5. Discovery знаний в пустом ките идёт по хозяину формата.

### Implementation Map

#### Metadata Objects

**Create**: нет. Паспорт, `_index.yaml`, каталог серий не создаются.

**Modify**: нет объектов метаданных 1С. Меняются тексты кита.

#### Modules

**Create**: нет.

**Modify** (смысл, не готовые формулировки заявки):

1. **Хозяин состава** — `openspec/specs/kit-distribution/spec.md`
   - В проект копируются `.cursor/**` и `AGENTS.md`. `tools/` на `main` остаются и в проект не копируются.
   - Ветка `main` содержит `.cursor/**`, `AGENTS.md`, `README.md`, `tools/`. Каталога `openspec/` нет.
   - Корневой `.gitignore` назвать в составе репозитория `main` либо явно оставить вне списка шаблона; живое дерево его содержит.
   - Заготовка ЗНИ живёт в `.cursor/templates/seed/`.
   - Публикация: слияние `develop` в `main`, снять `openspec/` целиком, `tools/` оставить. Сценарии `:25`/`:32` больше не снимают `tools/` и не требуют спек на `main`.
   - Запрет «нет tools / нет архивов» переписать как действие: публикация снимает каталог эволюции и оставляет утилиты на `main`.
   - Требование самодостаточности дистрибутива (`:11`) сохранить: пути поставки лежат внутри `.cursor/**` либо создаются `/init-project` в целевом проекте.

2. **Карта и указатели**
   - `README.md`: состав `main` совпадает с хозяином; роль файла — устройство репозитория для человека, в том числе на `main`, где спек нет. `.gitignore` — та же политика, что у хозяина.
   - `kit-template-workflow.md`: шаги публикации остаются; перечень состава — ссылка на хозяина. Сейчас перечень на `main` недоступен из спеки, поэтому на ветке поставки рецепт может держать ту же согласованную фразу, что README, без своего второго закона.
   - `delivery-integrity.md:20`: сверка дерева с хозяином.
   - `faq-kit.md`, `quick-start.md`, `AGENTS.md`: короткие указатели, без второго полного списка.

3. **Обход паспорта**
   - Хозяин: `.cursor/rules/1c-agent-delegation.mdc` — ветка чтения, не только omit путей.
   - Текст одного обхода для мест, которые сейчас велят Read:
     > Паспорт `openspec/project.md` читается, если файл есть. Если файла нет — это штатное состояние репозитория кита. Команда паспорт не создаёт и из-за отсутствия файла не останавливается. Блок путей в промпт агента опускается. Overlay маркеров пуст: действуют baseline `marker-canon.md` и Metadata заявки. VALUE без дефолта (`defaultDeveloper`, пути cf/cfe) спрашиваются только когда без них нельзя продолжить шаг; для доказанного kit-only (`developer: n/a`, нет `src/`) вопрос не задаётся. Ограничения каталогов из паспорта не действуют.
   - Ссылка, не копия алгоритма: explore `:54`/`:205`, new `:68`/`:217`, verify `:187`/`:318`, apply `:78`/`:126`, archive `:91`/`:176`, extend `:67`/`:199`, status `:58`, `code-truth-gate.mdc:26`, `project-paths.mdc:15`, `review/SKILL.md:82`/`:339`.
   - `project-paths.mdc` остаётся хозяином путей, когда паспорт есть; когда нет — ссылка на тот же обход.
   - Карточки explorer / architect / trace-analyst: блок путей либо omit, как уже делает always-apply якорь. Отдельный обход в каждой карточке не писать, если промпт оркестратора уже несёт omit.
   - `openspec-knowledge-init/SKILL.md:14` уже читает паспорт «если есть» — оставить.
   - Запись паспорта (`capture-to-project.mdc`, `init-project-protocol.md:65`) не менять: запрет создавать паспорт в ките эта заявка не трогает.

4. **Пустая база**
   - Хозяин не меняется: `knowledge-format.mdc:371-372`.
   - Вызов хозяина, без своего алгоритма: `openspec-knowledge-audit/SKILL.md:42` и `:85`; `openspec-explore/SKILL.md:54`; `architect-gate.mdc:71`; `precedent-regression-gate.mdc:71`; при необходимости `openspec-extend-change/SKILL.md:69`/`:74` (шаг 5a уже ссылается на explore 1.6; `:317` уже говорит «если файлы есть»).
   - Explore `:54` может оставить «KB Discovery», если строка явно вызывает format § DISCOVERY, включая ветку отсутствующего списка.
   - `--reindex` на пустом каталоге без фактов не запускать и не предлагать как лечение пустой базы кита.
   - knowledge-init список по-прежнему не пишет.

5. **Словарь**
   - Термины правятся только в `.cursor/docs/glossary.md`.
   - `openspec/glossary.md` заменить короткой ссылкой на словарь поставки без списка статей и без фразы «единый словарь». Удалять файл не обязательно: ссылка закрывает роль копии. Живые навыки на путь не опираются.
   - `chat-lexicon.md` не сливать с глоссарием.

## Implementation Phases

### Phase 1: Выровнять хозяина состава main

- [ ] **Переписать** `openspec/specs/kit-distribution/spec.md` под живую `main`
  - Files: `openspec/specs/kit-distribution/spec.md`
  - Criteria:
    * Requirement ветки `main` совпадает с деревом: есть `.cursor/**`, `AGENTS.md`, `README.md`, `tools/`; нет `openspec/`
    * Сценарии публикации оставляют `tools/` и снимают `openspec/`
    * Копирование в проект по-прежнему только `.cursor/**` + `AGENTS.md`
    * `.gitignore` либо назван, либо явно вне списка шаблона
  - Dependencies: none

### Phase 2: Указатели состава без второго закона

- [ ] **Согласовать** карту, рецепт, чеклист и короткие указатели с хозяином
  - Files: `README.md`, `.cursor/docs/kit-template-workflow.md`, `.cursor/docs/delivery-integrity.md`, при необходимости `faq-kit.md`, `quick-start.md`, `AGENTS.md`
  - Criteria:
    * Ни один текст поставки не требует спек на `main` и не снимает `tools/`
    * README остаётся читаемой картой на `main`
    * Чеклист сверяет дерево с хозяином
  - Dependencies: Phase 1

### Phase 3: Один обход паспорта и одно чтение пустой базы

- [ ] **Расширить** якорь обхода и заменить обязательные чтения ссылкой
  - Files: `1c-agent-delegation.mdc`, навыки цикла, `code-truth-gate.mdc`, `project-paths.mdc`, `review/SKILL.md`, `knowledge-audit`, explore `:54`, `architect-gate.mdc`, `precedent-regression-gate.mdc`
  - Criteria:
    * В ките без `project.md` исследование, создание, проверка, реализация и закрытие не требуют открыть отсутствующий паспорт
    * Паспорт не создаётся
    * Аудит и вход исследования в пустом ките получают пустой список
    * `_index.yaml` не создаётся
    * Always-apply бюджет ≤ 34 КБ
  - Dependencies: none относительно Phase 1–2; можно параллельно по файлам, приёмка после обоих чтений

### Phase 4: Один словарь поставки

- [ ] **Оставить** хозяином `.cursor/docs/glossary.md`; второй файл — ссылка без статей
  - Files: `openspec/glossary.md`; при необходимости одна строка указателя, если где-то ещё назван второй словарь
  - Criteria:
    * На `develop` нет второго списка терминов
    * Словарь поставки по-прежнему знает серию
    * `chat-lexicon.md` остаётся отдельным
  - Dependencies: none

Публикация `main` в фазы не входит.

## Test Scenarios

### Scenario 1: Спека совпадает с живой main

- **Actor**: сопровождающий кита на `develop`
- **Action**: открыть `kit-distribution/spec.md` и сверить с `git ls-tree --name-only main`
- **Expected Result**: требование состава называет то же дерево, что живая ветка; `tools/` на `main` разрешены; `openspec/` на `main` нет

### Scenario 2: Человек на main читает карту

- **Actor**: человек, клонирующий `main`
- **Action**: открыть `README.md`
- **Expected Result**: видит тот же состав, что хозяин на `develop`; спеки для этого чтения не нужны

### Scenario 3: Кит без паспорта

- **Actor**: агент в репозитории кита
- **Action**: `/opsx:explore`, затем создание kit-only заявки
- **Expected Result**: отсутствие `openspec/project.md` шаг не останавливает; паспорт не создаётся; для kit-only `developer: n/a` без вопроса ФИО

### Scenario 4: Пустая база знаний

- **Actor**: агент в репозитории кита
- **Action**: вход исследования и `/opsx:knowledge-audit` без флагов
- **Expected Result**: таксономия прочитана; списка нет и фактов нет — пустой список, совпадений нет; `--reindex` не предлагается; `_index.yaml` не появляется

### Scenario 5: Один словарь

- **Actor**: разработчик на `develop` и в поставленном проекте
- **Action**: открыть словарь по указателю `AGENTS.md`
- **Expected Result**: открывается `.cursor/docs/glossary.md` с серией; `openspec/glossary.md` не предлагает второй список терминов

### Scenario 6: Бюджет always-apply

- **Actor**: чеклист целостности
- **Action**: сложить always-apply правила и `AGENTS.md`
- **Expected Result**: сумма ≤ 34 КБ после короткой ветки обхода паспорта

## Blast Radius

Секция обязательна для будущего `design.md` заявки: вход содержит Cross-Archive Context.

| Контракт | Архивный источник | Бизнес-эффект | Альтернативы | Обоснование |
|---|---|---|---|---|
| Карта серии вне заявок; в поставке кита паспорт и каталог серий не заводятся | ADR-0033, load-bearing; `2026-12-23-series-roadmap-status` | В ките по-прежнему нет карточки проекта; команды не требуют её создать | Создать паспорт «чтобы ссылка появилась» | Запрет паспорта эта заявка не отменяет; чинится чтение отсутствия |
| У стыка один хозяин; копии заменяются ссылкой | `2026-12-25-kit-route-owner` (узел 1); `2026-12-26-kit-skill-collapse` (узел 2) | Сопровождающий кита читает один закон состава, один обход, один словарь | Оставить три согласованных текста хозяевами состава | Узел 3 продолжает то же правило серии на стыках поставки |
| Спека поставки, паспорт, индекс знаний и словари вынесены из узла 2 | `2026-12-26-kit-skill-collapse` proposal:50 | Эти стыки закрывает текущая заявка, не пересматривая свёртку навыков | Вернуть состав поставки в узел 2 | Узел 2 явно отложил эти стыки |
| Словарь поставки знает серию; термины внутри `.cursor/` | `change-series-roadmap`; `always-apply-context-budget` | В проекте 1С серия находится в словаре поставки | Считать `openspec/glossary.md` словарём эволюции наравне | Второй файл на `main` и в проект не едет |
| Пустая база: нет списка и нет фактов = пустой список; knowledge-init список не пишет | `knowledge-fact-recording` | Аудит и исследование в ките не требуют создать индекс | Создать пустой `_index.yaml` в ките | Серия: чинится чтение, не создание списка |
| Состав `main` без `openspec/`, с `tools/` | живая публикация после 2026-08-31; README / workflow / integrity | Клон `main` остаётся шаблоном; спека больше не велит снимать `tools/` | Вернуть на `main` спеки и снять `tools/` | Живая ветка и цель узла требуют совпадения спеки с деревом, не отката дерева |

Отмены load-bearing ADR нет. Контракт узла 1 и узла 2 расширяется на новые стыки (`extends`), семантика хозяина маршрута не отзывается.

## Critical Details

### Error Handling

- Отсутствие паспорта и отсутствие списка при живой таксономии — штатные состояния, не исключения.
- Список есть, но не читается, либо факты есть без списка — не пустая база; запись стоп, предлагается `--reindex` (уже у хозяина формата).
- Молча создавать паспорт или индекс запрещено.

### Parameter Contracts

Перехватов процедур 1С нет. Контракт чтения:

- Паспорт: файла может не быть в ките; в целевом проекте после `/init-project` файл есть.
- Список знаний: файла может не быть при нуле фактов; таксономия в ките есть.
- Состав `main`: верхний уровень — закрытый список хозяина; `.gitignore` входит в дерево репозитория.

Guards `Свойство()` / `ТипЗнч()` не проектируются: это тексты кита, не BSL.

### Performance

Не применимо: правки markdown, без запросов и без циклов по данным 1С.

### Security

Права 1С не затрагиваются. Паспорт и индекс в ките не появляются.

### Access Rights

Не применимо.

## Hardcode Justification

Не требуется: выбранный подход не вводит allow-list имён форм или метаданных.

## Technical Debt

- `AGENTS.md:22` на обеих ветках ссылается на `openspec/specs/review-quality-disposition/spec.md`. На `main` этого файла нет. Это сирота указателя после снятия `openspec/`, не состав верхнего уровня. В минимальный объём узла не входит; при желании закрывается отдельной правкой указателя на текст внутри `.cursor/`, без возврата спек на `main`.
- Отставание `.cursor` на `main` от `develop` закрывается следующей публикацией, не этой заявкой.
- На `develop` в дереве есть `doc/` и закоммиченный `temp/`. На состав `main` не влияют.

## Что входит в постановку

- Выровнять хозяина состава `main` с живой веткой и сделать им `kit-distribution/spec.md`.
- Согласовать README, рецепт, чеклист и указатели с хозяином без второго закона.
- Один обход чтения отсутствующего паспорта для навыков цикла, гейтов и ревью.
- Аудит и исследование читают пустую базу по хозяину формата знаний.
- Единственный словарь поставки — `.cursor/docs/glossary.md`; второй файл перестаёт быть копией.

## Что не входит в постановку

- Создание `openspec/project.md` или `_index.yaml`.
- Правка запрета каталога серий и паспорта в поставке кита.
- Смена хозяина цикла и свёртка навыков.
- Публикация `main`, если состав верхнего уровня не меняется.
- Разбор платформенной документации и стандартов вендора.
- Чистка архива заявок как истории.
- Слияние `chat-lexicon.md` с общим глоссарием.
- Обязательная правка сироты `AGENTS.md:22` (долг, не блокер четырёх ответов).

## Next Steps

1. Передать постановку в `/opsx:new kit-delivery-align` с этим отчётом.
2. В `design.md` заявки сохранить выбор хозяев, один обход, одно чтение пустой базы, один словарь и секцию `## Blast Radius`.
3. Apply правит тексты на `develop`. Публикацию `main` не запускать в этой заявке.

## Для заказчика

Главный текст состава ветки поставки — спецификация поставки кита. Её приводят к тому, как ветка `main` устроена сейчас: правила кита, индекс, описание репозитория и папка `tools`, без папки спецификаций разработки. Описание репозитория остаётся картой для человека, который эту ветку открывает. Остальные инструкции на главный текст ссылаются и свой второй список не держат.

В самом ките нет карточки проекта и нет списка фактов базы знаний — так и должно быть. Команды больше не требуют открыть эти файлы: карточки нет — читать нечего и создавать её не нужно; списка нет и фактов нет — база пустая, это не поломка.

Словарь для поставки один: файл внутри правил кита, который уезжает в проект. Второй файл на ветке разработки больше не хранит свою копию терминов.
