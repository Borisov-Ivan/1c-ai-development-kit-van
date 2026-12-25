# Exploration: kit artifacts and SSOT

Дата: 2026-12-24. Ветка сверки: `develop` (`c16b8f6`, совпадает с `origin/develop`). Рабочее дерево на момент финальной сверки — `develop`. Состав `main` снят через `git ls-tree main`, без правок kit. `src/**` и `.bsl` не читались.

## Вводные

- **Вопрос:** specs, ADR, rules и docs описывают один kit или несколько наложенных kit?
- **Запрос:** критический разбор эффективности артефактов — мусор, расхождения, дефекты; kit должен быть целым.
- **Симптом:** specs и ADR могут отставать от skills/rules; база знаний выглядит неинициализированной.
- **Охват:** `openspec/specs/**` (31 capability), `openspec/adrs/**` (ADR-0001…0041 + README), `openspec/knowledge/**`, `openspec/config.yaml`, `openspec/glossary.md`, `.cursor/rules/*.mdc` (42), `.cursor/docs/*.md` (без `platform/**` и `standard/**`, кроме мест, где spec объявляет их SSOT), `.cursor/agents/*.md` (7).

Открытых заявок нет: `openspec/changes/` содержит только `archive/` (55 каталогов). Живой протокол — skills и rules. Specs на `develop` — закон эволюции kit, в проект 1С не копируются.

## Свод

Это не один текст-хозяин. Это три слоя, которые претендуют на одно и то же поведение:

1. **Поставка** (`main`: `.cursor/` + `AGENTS.md` + `README.md` + `tools/`, без `openspec/`). Diff `.cursor` и `AGENTS.md` между `main` и `develop` пустой: навыки на обеих ветках совпадают.
2. **Эволюция** (`develop`: те же навыки плюс 31 spec, 41 ADR, 55 архивов, `openspec/glossary.md`, `doc/`, закоммиченный `temp/`).
3. **Runtime** (skills/rules). Агент исполняет skill, spec не читает. Spec догоняет skill постфактум и часто копирует те же абзацы.

Целое ломают не дыры в номерах ADR и не бюджет always-apply (он в норме). Целое ломают: спека поставки, которая описывает другую ветку `main`, чем README и чеклист целостности; паспорт `openspec/project.md`, которого в kit нет, но который skills требуют читать; пустой индекс знаний при живых командах «прочитай `_index.yaml`»; закоммиченная песочница августа со снятым навыком карты сценария.

База знаний не «сломана». Таксономия есть, фактов нет, индекса нет. `/opsx:knowledge-init` индекс не создаёт и для текущего состояния не обязателен. Обязательна дисциплина чтения отсутствующего списка — она есть в формате и в записи факта, и её нет в аудите.

## Knowledge base state

Факт на диске (`develop:openspec/knowledge`): только `_taxonomy.yaml`. Нет `_index.yaml`, нет `README.md`, нет `KB-*.md`, нет `_archive/`, нет домена кроме `kit`.

`openspec/knowledge/_taxonomy.yaml` (25 строк): `version: 1`, `updated-at: 2026-08-30`, домен `kit` / `source: .cursor`, субдомены `chat`, `visual-explanation`, `workflow`, `common`. Блок `cross.scope-rules` говорит про факты с якорем в `<base>_cf` и про расширения. В репозитории kit таких доменов нет. Дата таксономии — август, последние ADR — 24 декабря. Словарь областей не отражает серию заявок и закрытие фактов.

**Нужен ли knowledge-init?** Нет, чтобы «починить» отсутствие `_index.yaml`.

- `.cursor/skills/openspec-knowledge-init/SKILL.md:45` — скилл пишет только `_taxonomy.yaml` и «файл `_index.yaml` и сами файлы фактов не трогает».
- `.cursor/commands/opsx-knowledge-init.md:19` — то же.
- `.cursor/docs/init-project-protocol.md:65` — пустой `_index.yaml` (`facts: []`) создаёт `/init-project` в **целевом** проекте, не в поставке kit. Там же: в репозитории поставки `openspec/roadmaps/` и `openspec/project.md` не создавать.
- `openspec/specs/knowledge-fact-recording/spec.md:9-29` — живой словарь не объявляют отсутствующим; если таксономия есть, а списка и файлов фактов нет, первая запись сама создаёт файл факта и список. Отдельной команды пустого списка нет.

Текущее состояние kit — ровно сценарий «таксономия есть, списка нет, фактов нет». Это пустой список, не «база не инициализирована». Init нужен, когда таксономии нет или когда в проекте 1С появились `src/*/cf` и расширения.

**Кто всё ещё велит читать `_index.yaml`.**

| Место | Поведение при отсутствии файла |
|---|---|
| `.cursor/rules/knowledge-format.mdc:286` и `:371` | Нет списка и нет `.md` фактов → пустой список, не ошибка |
| `.cursor/skills/openspec-knowledge-add/SKILL.md:108-109` | То же: отказ до записи снят |
| `.cursor/skills/openspec-archive-change/SKILL.md:66-68` | То же: закрытие идёт дальше, строка «нет таксономии» не печатается |
| `.cursor/skills/openspec-explore/SKILL.md:54` | До брифа разрешён Read `_index.yaml`. Ветки «файла нет» в этой строке нет |
| `.cursor/skills/openspec-knowledge-audit/SKILL.md:42` | Шаг 1: «Прочитать `_index.yaml`». Пустого исхода нет. Шаг 0 whitelist (`:39`) считает `_index.yaml` разрешённым, не обязательным |

Расхождение: запись и формат знают пустую базу kit. Аудит и вход исследования по-прежнему называют файл, которого в поставке нет. Агент, который следует explore буквально, читает несуществующий путь до брифа.

## Spec vs live protocol drift

Сэмпл — семь заявленных capability. Живой протокол в целом догнал последние срезы (сдача, серия, режим API, нарезка без вопроса). Расхождения — в хозяевах текста и в устаревших указателях, не в отсутствии поведения.

### kit-protocol-coherence

Живые команды не держат второй порядок шагов.

- `.cursor/commands/opsx-new.md:16` — вопрос маркера отдаёт скиллу.
- `.cursor/commands/opsx-extend.md:28` — «своего списка шагов нет».
- `.cursor/commands/review.md:12` и `release-review.md:14` — объём в скилле, не в команде.
- `.cursor/skills/openspec-new-change/SKILL.md:231` и `:419-426` — порядок «постановка → решение → проверка → требования → срезы → задачи»; перечень срезов показывается без вопроса; негодная нарезка пересобирается один раз без трёх кнопок.
- `.cursor/skills/openspec-apply-change/SKILL.md:439-450` и `.cursor/docs/opsx-output-style.md:409-428` — фраза места, номера 1/2/3, на финале без «отложить», развилка `ревью` / `архив` / `стоп` только при `cfe`/`mixed`.

Якорь поверхности один: `.cursor/rules/1c-agent-delegation.mdc:33`. `.cursor/rules/1c-utility-agents.mdc:15` на него ссылается и второй формулы не держит.

Остаток. Spec (`openspec/specs/kit-protocol-coherence/spec.md:146-151`) требует, чтобы always-apply сессии содержал те же запреты, что полный файл сессии. `.cursor/rules/session-discipline.mdc:61-70` — короткая таблица. `.cursor/rules/command-session-persistence.mdc:37-45` всё ещё держит более длинную: «создай ЗНИ» вручную, пропуск проверки решения, свежий handoff, follow-up new. Диспетчер (`.cursor/rules/gate-dispatcher.mdc:27` и `:34`) запрещает читать этот файл, потому что «тело уже в always-apply». Тело короче.

Скрытый частичный результат. `.cursor/rules/bsl-antipatterns.mdc:48` и `:133` — AP-030, уровень CRITICAL в бюллетене и в таблице. Внутреннего разнобоя реестра нет. Чеклист review построчно с AP-030 не сверялся.

### rules-hygiene

Рудименты из spec сняты: в `.cursor/agents/` нет `CHANGELOG.md`; команд `opsx-ff` / `opsx-continue` нет; `openspec-sessions.mdc` нет. Журнал агентов лежит в `.cursor/docs/agents-CHANGELOG.md`.

Самоописание «Когда загружать» есть не у всех крупных on-demand. По размеру файла топ-10:

| # | Файл | Байт | Шапка |
|---|---|---:|---|
| 1 | `vertical-slices.mdc` | 79496 | есть |
| 2 | `model-selection.mdc` | 52117 | есть |
| 3 | `chat-output-budget-full.mdc` | 49681 | есть |
| 4 | `bsl-antipatterns.mdc` | 44489 | нет; первая строка тела — заголовок реестра (`:8`) |
| 5 | `knowledge-format.mdc` | 44062 | есть |
| 6 | `1c-writer-pipeline.mdc` | 29782 | есть |
| 7 | `architect-gate.mdc` | 29447 | есть |
| 8 | `forms-mxl-mode-gate.mdc` | 27277 | есть |
| 9 | `preserve-subagent-reports.mdc` | 15532 | нет; триггер спрятан в `## ТРИГГЕР` ниже принципа |
| 10 | `tool-name-guard.mdc` | 13401 | есть |

Spec (`openspec/specs/rules-hygiene/spec.md:10`) требует шапку у каждого из топ-10. Два файла её не имеют. Shortcut triage есть: `.cursor/rules/task-triage.mdc:13`. Safety floor есть: `.cursor/rules/1c-halt-triggers.mdc:12-29`.

### always-apply-context-budget

Замер UTF-8 байт always-apply + `AGENTS.md`:

| Файл | Байт |
|---|---:|
| `chat-output-budget.mdc` | 5234 |
| `1c-agent-delegation.mdc` | 5226 |
| `session-discipline.mdc` | 8054 |
| `gate-dispatcher.mdc` | 3594 |
| `AGENTS.md` | 3381 |
| **Сумма** | **25489 (24,89 КБ)** |

Порог spec и `.cursor/docs/delivery-integrity.md:13` — ≤ 34 КБ. Бюджет не пробит. Always-apply ровно четыре правила. Пометка «в kit нет `project.md`» есть в `AGENTS.md:21` и в `1c-agent-delegation.mdc:35`. В stub бюджета и в диспетчере ссылки на паспорт нет — требование spec про сопровождение ссылки к ним не применяется.

Строка `Checklists read:` жива: `.cursor/agents/onec-code-reviewer.md:146`.

### chat-surface-clarity

FAQ и краткий старт совпадают с Mode Gate форм.

- `.cursor/docs/faq-kit.md:35-47` — три русских ярлыка, `form_mode`, макет на `/opsx:new` не спрашивается.
- `.cursor/docs/quick-start.md:84` — то же.
- Канон лимита дословно в `.cursor/rules/chat-output-budget.mdc:22`.
- Фраза места и набор ответов сдачи живут в `.cursor/docs/opsx-output-style.md:409-428`. Apply на них ссылается (`SKILL.md:439`) и свою копию номеров не заводит.

Spec этой capability — 56 КБ. Стайл-гайд — 140 КБ. Бюджет full — 50 КБ. Поведение сдачи записано трижды почти одними абзацами. Хозяин назван (стайл-гайд §5.2), но объём хозяина сам стал вторым протоколом.

### delegation-safeguards

- Обследование `.bsl` только через `onec-code-explorer`: `1c-agent-delegation.mdc:17`.
- Intent-бриф и запрет «не думай долго»: `1c-agent-patterns/SKILL.md:12-23`.
- Две неудачи → нет третьего делегирования: `1c-agent-delegation.mdc:17`.
- Шаблон контролёра существует и на него ссылаются: `openspec-new-change/SKILL.md:288`, `openspec-verify-change/SKILL.md:312`, файл `.cursor/skills/1c-agent-patterns/quality-controller.md`.
- `explore/fast` в `.cursor` не найден.

Дрейф указателя. `1c-agent-patterns/SKILL.md:109` и `:115` всё ещё говорят «закрытая эскалация Fable». `model-selection.mdc:93` и `:203` — семейство Fable ни одна строка не назначает; запас через Fable запрещён.

### session-api-mode

Слой согласован.

- Токены и липкая память: `model-selection.mdc:18-79`.
- Автомат хода: `session-discipline.mdc:32-39`.
- Канон первой строки: `chat-output-budget.mdc:22`.
- FAQ отличает ключ человека от памяти после лимита: `faq-kit.md:25-33`.
- Команды с платными вызовами имеют одну строку про ключ в чате (`opsx-new.md:10`, `opsx-verify.md:10`, `opsx-explore.md:10`, `review.md:10`). Признак в `project.md` не требуется (`model-selection.mdc:22`).

### change-series-roadmap

Поведение серии есть в поставке, каталога серии в kit нет — это совпадает со spec («в репозитории поставки паспорт и каталог серий не появляются»).

- Разбор: `openspec-explore/SKILL.md:19` и `:54-60`.
- Просмотр: `opsx-status.md:18`, `openspec-status/SKILL.md`.
- Краткий старт и FAQ: `quick-start.md:96-131`, `faq-kit.md:5-16`.
- Словарь поставки содержит серию, карту, шаг, замысел, каталог, статус: `.cursor/docs/glossary.md:18-25`.

`openspec/glossary.md` этих терминов не содержит (см. мусор).

### Прочие spec, коротко

- `scenario-map-canvas/spec.md:3-9` — capability снята, требований нет. Живого skill `.cursor/skills/scenario-map-canvas/` нет. Надгробие честное.
- `visual-explanation` и ADR-0010 совпадают с `visual-explanation/SKILL.md` и якорем в `1c-agent-delegation.mdc:29`: панель пишет родитель, сборщик не вызывается.
- `subagent-model-mapping` по смыслу совпадает с таблицей `model-selection.mdc` (Opus 5, `gemini-3.1-pro`, Hydrogen medium, Neon high, `composer-2.5-fast`, writer/explorer/trace без `model=`). Spec — один абзац на ~50 КБ: это копия правила, не отдельный контракт.
- `chat-model-profiles` совпадает с `model-adaptation.mdc` и четырьмя `model-*.mdc`. Профиль Fable в бриф роли не берётся.

## ADR hygiene

README (`openspec/adrs/README.md`) сверен со строкой `**Статус:**` каждого файла. Расхождений нет. Номеров 0001–0041 без пропусков. Открытых `Proposed` нет.

Superseded, и README это показывает:

- ADR-0008 — `Superseded by ADR-0010` (`ADR-0008-…md:3`).
- ADR-0009 — то же (`ADR-0009-…md:3`).

В `.cursor/**` ссылок на ADR-0008 / ADR-0009 нет. Живой контракт панели — ADR-0010 (`Load-bearing: yes`) и spec `visual-explanation`. Старые ADR не притворяются действующими. Они остаются в индексе как история. Это нормально, пока поиск «любой ADR по карте» не подсовывает их как решение. Grep по skills их не поднимает.

Что мешает читать каталог как архитектуру, а не как журнал инцидентов. Из 41 записи Load-Bearing — большинство точечных запретов одного прогона:

- ADR-0019 — один хвост на одной оставшейся строке.
- ADR-0027 — строка конца сравниваемого метода без хвоста.
- ADR-0028 — голый перехват не повышает модель.
- ADR-0029 — записанное равенство не судится второй раз.
- ADR-0022 — повтор приёмки печатает ту же карточку.
- ADR-0040 / ADR-0041 — снимок очереди и бесспорный факт при закрытии (24 декабря).

Формат (`adr-format.mdc`) это разрешает: Load-Bearing — контракт, который нельзя молча отменить. Каталог из-за этого раздут. Архитектурных развилок мало (ADR-0001 граница чата, ADR-0004 режим API, ADR-0010 панель, ADR-0033 карта серии). Остальное — замороженные абзацы skills.

Журнал агентов отстал от ADR. `.cursor/docs/agents-CHANGELOG.md:6` — последняя версия `[4.14] - 2026-08-31`. Шапка файла честно говорит, что это не runtime SSOT моделей. Тело всё ещё врёт историей как инструкцией: `:94` — цепочка «Opus primary → Gemini → без `model=`». Живая цепочка ревьюера другая (`model-selection.mdc:90` и `:174-176`): цель `gemini-3.1-pro`, запас Hydrogen, сбой уже ушедшего вызова на Hydrogen не переходит.

## SSOT conflicts

Один kit не получается, потому что несколько файлов названы единственным источником одного и того же.

### Поставка: spec против веток

`openspec/specs/kit-distribution/spec.md:20-25` и `:31`:

- `main` **должен** содержать `openspec/specs/` и `openspec/adrs/`.
- `main` **не должен** содержать `tools/`.
- Cleanup снимает архивы **и утилиты**.

Живые документы и дерево `main` говорят обратное:

- `README.md:32-37` — `main` без `openspec/`, `tools/` оставлять.
- `.cursor/docs/kit-template-workflow.md:32-37` — то же.
- `.cursor/docs/delivery-integrity.md:14` — на `main` нет `openspec/`, есть `tools/`.
- `git ls-tree main`: `.cursor`, `.gitignore`, `AGENTS.md`, `README.md`, `tools`. Specs и ADR на `main` нет.

Это прямое противоречие spec и чеклиста, который spec же велел держать актуальным (`always-apply-context-budget` требует, чтобы delivery-integrity ссылался на порог 34 КБ; порог совпал, состав ветки — нет). Агент, который сверяет публикацию по spec, снимет `tools/` и оставит specs. Агент, который сверяет по README, сделает то, что уже на `origin/main`.

### Паспорт проекта

`openspec/project.md` на `develop` нет (`git cat-file` — path does not exist). Это ожидаемо для поставки.

Кто требует файл без kit-обхода:

- Writer — обход есть: `.cursor/agents/onec-code-writer.md:17-25` (блок путей **или** omit; безусловный HALT запрещён).
- Explorer — обхода нет: `.cursor/agents/onec-code-explorer.md:21`.
- Architect — обхода нет: `.cursor/agents/onec-code-architect.md:17`.
- Trace — обхода нет: `.cursor/agents/onec-trace-analyst.md:21`.
- Apply: `openspec-apply-change/SKILL.md:74` — «обязательное чтение паспорта сохранить».
- New: `openspec-new-change/SKILL.md:68`.
- Verify: `openspec-verify-change/SKILL.md:187` и `:318`.
- Archive: `openspec-archive-change/SKILL.md:87`.
- Code-truth: `code-truth-gate.mdc:26-34`.
- Project paths: `project-paths.mdc:11` — «единственный источник», чтение обязательно; omit упомянут только в связи (`:27`) и только как якорь делегирования.

Ложь «в kit этих файлов нет» шире паспорта:

- `.cursor/commands/init-project.md:8` — в kit нет `project.md`, `architecture.md` **и** `openspec/config.yaml`.
- `init-project-protocol.md:424` — то же.
- `capture-to-project.mdc:19` — «в kit этих файлов нет».

На `develop` `openspec/config.yaml` есть и содержит одну строку `schema: spec-driven`. `architecture.md` нет. Паспорта нет. Утверждение про config.yaml ложно именно на ветке разработки.

### Модели

Заявленный хозяин — `model-selection.mdc:2` и `:7`. Frontmatter всех семи агентов: `model: inherit`. Это совпадает.

Конкурирующие краткие копии:

- `AGENTS.md:3` — «ревьюер Gemini, упрощение Composer». Семья верная, правило выбора нет: обычная проверка — `gemini-3.1-pro`, не «старший Gemini»; упрощение — `composer-2.5-fast`, только если имя есть в списке сессии.
- `1c-agent-patterns/SKILL.md:109` — «эскалация Fable», которой в таблице больше нет.
- `agents-CHANGELOG.md:94` — старая трёхступенчатая цепочка.

Ячейка ревьюера в `model-selection.mdc:90` — один абзац на весь отбор, запас, порог 500 строк и Neon. Spec `subagent-model-mapping` этот абзац дублирует. Два хозяина одного правила.

### Чат, бриф, жаргон

Карта в `chat-output-budget-full.mdc:86-94` сама перечисляет несколько SSOT:

- лимиты — full §1;
- жаргон HALT — `chat-lexicon.md` Слой 1;
- бриф — `brief-card.md`;
- сквозной UX — `opsx-output-style.md` §2.6, который в `:88` тоже пишет «SSOT для чата»;
- развилка — `decision-block.md`;
- замены жаргона в `:124` — ещё и `stop-slop/references/ai-tells-ru.md` §7.

Stub (`chat-output-budget.mdc:36`) отсылает оркестратора в full и запрещает читать стайл-гайд целиком. Стайл-гайд при этом обязателен по цитате раздела сдачи. Схема рабочая, пока цитата одна. Сейчас сдача, сводка переноса и фраза места живут и в spec `chat-surface-clarity` (~56 КБ), и в стайл-гайде (§5.2), и кусками в stub. Три текста надо править вместе. Это и есть «несколько kit».

### Глоссарий

- Поставка: `.cursor/docs/glossary.md` — серия заявок есть (`:18-25`). На него ссылается `AGENTS.md:13` и spec бюджета.
- Эволюция: `openspec/glossary.md:1` называет себя «единый словарь» и серии не содержит. После срезов и приёмки сразу «Проверка». Визуальное объяснение в `:21` короче, чем в поставке (нет прямой просьбы «покажи схему»).

Два словаря. Агент на `develop` может открыть не тот.

### Сессия

Три файла на один вход:

- `session-discipline.mdc` — always-apply, заявленное полное тело.
- `command-skill-gate.mdc` — всё ещё нужен для списка шаблонов при обрезке (`session-discipline.mdc:24`). Verify skill — 150 КБ, обрезка реальна.
- `command-session-persistence.mdc` — более полная таблица запретов, читать её диспетчер запрещает.

`context-strategy-gate.mdc` дублирует триггер, который уже в `session-discipline.mdc:45-51`. Диспетчер говорит файл не читать. Файл остаётся и может быть подхвачен по `description`, если кто-то ищет on-demand в обход диспетчера.

### Стандарты кода

- `.cursor/rules/1c-coding-standards.mdc` — тонкий loader, glob `**/*.bsl`, без `alwaysApply`.
- `.cursor/docs/1c-coding-standards.md:1-11` — YAML frontmatter как у правила (`description`, `globs`) и фраза «Применяется: Всегда», хотя это markdown в docs.
- Хозяин домена — `.cursor/docs/standard/std-*.md` (вне этого аудита, loader на них указывает).

Два входа с разным статусом «всегда».

## Garbage inventory

| Что | Где | Почему мусор |
|---|---|---|
| Песочница карты сценария | `temp/sandbox-scenario-map-2026-08-28/`, 281 файл в git, включая `.cursor/skills/scenario-map-canvas/` | Живой skill снят (ADR-0010, spec-надгробие). Копия августа остаётся в истории `develop` и в рабочем дереве. В `.cursor/` живого kit её нет |
| Прочий закоммиченный `temp/` | 330 путей в `git ls-files temp` (`_dump-audit*.py`, `_link-audit.json`, отчёты) | `.gitignore:2` игнорирует `temp/`, но уже добавленные файлы игнор не снимает |
| Локальные отчёты | `temp/reports/` — 40 файлов в рабочем дереве | Не поставка. Часть, если в `git ls-files`, едет на `develop` |
| Второй глоссарий | `openspec/glossary.md` | Дубль `.cursor/docs/glossary.md` без серии и без прямых просьб панели. На `main` файла нет |
| Псевдоправило стандартов | `.cursor/docs/1c-coding-standards.md:1-4` | Frontmatter правила в docs. Настоящий loader — `.mdc` |
| Журнал агентов | `.cursor/docs/agents-CHANGELOG.md` | Остановлен 2026-08-31. Запись 4.5 (`:94`) описывает снятую цепочку моделей |
| Надгробие capability | `openspec/specs/scenario-map-canvas/spec.md` | Пустые требования. Не вредит, если не искать там протокол |
| HTML вендора | `doc/Документация БСП.html`, `doc/Описание веб-сервисов Документооборот.html`, `doc/bsl-language-server-setup.md` | Только `develop`. К протоколу kit не привязаны. На `main` каталога `doc/` нет |
| Пустой config | `openspec/config.yaml` = `schema: spec-driven` | Нужен CLI OpenSpec на `develop`. Вранье — не файл, а фраза init «в kit config.yaml нет» |
| 55 архивов | `openspec/changes/archive/` | По задумке живут на `develop` и не копируются. Объём мешает поиску: отчёты архива до сих пор цитируют чужой проект (Money) как пример. Это история, не runtime |

Песочница в живой `.cursor/` не протекла: `Test-Path .cursor/skills/scenario-map-canvas` = false.

Пустых `SKILL.md`-заглушек нет. Verify — 150 КБ, apply — 127 КБ, new — 79 КБ. Это не пустота, это непрочитываемый протокол: `command-skill-gate.mdc:28` сам признаёт обрезку около 80 КБ.

## Severity ranking

1. **Высокая — два описания ветки `main`.** Spec `kit-distribution` (`spec.md:20-31`) против `README.md:32-37`, `kit-template-workflow.md:32-37`, `delivery-integrity.md:14` и фактического `main`. Публикация по неверному хозяину снимает `tools/` или оставляет specs на поставке.
2. **Высокая — паспорт обязателен там, где kit его не имеет.** Apply/new/verify/archive/code-truth и промпты explorer/architect/trace требуют `openspec/project.md`. Обход omit есть только у writer (`onec-code-writer.md:17-25`) и в одной фразе делегирования (`1c-agent-delegation.mdc:35`). Прогон kit как проекта 1С упирается в отсутствующий файл. Команда init при этом врёт, что нет и `config.yaml` (`init-project.md:8`), хотя на `develop` он есть.
3. **Высокая — аудит знаний не знает пустую базу kit.** `knowledge-audit/SKILL.md:42` читает `_index.yaml` без ветки «файла нет и фактов нет». Explore (`SKILL.md:54`) разрешает этот Read до брифа. Формат и archive эту ветку уже описали. Init индекс не создаёт и не должен.
4. **Средняя — закоммиченная песочница.** 281 файл `temp/sandbox-scenario-map-2026-08-28` в git `develop`, со снятым skill карты. `.gitignore` их не прячет, потому что они уже в индексе. В поставку `main` не входят (на `main` нет `temp/`).
5. **Средняя — указатели моделей врут направлением.** `1c-agent-patterns/SKILL.md:109` (Fable), `agents-CHANGELOG.md:94` (Opus → Gemini), `AGENTS.md:3` (просто «Gemini» / «Composer») против таблицы `model-selection.mdc`.
6. **Средняя — два глоссария.** `openspec/glossary.md` отстал от `.cursor/docs/glossary.md:18-25` (нет серии). Оба названы словарём.
7. **Средняя — гигиена правил не закрыта.** Топ-10: нет «Когда загружать» у `bsl-antipatterns.mdc` и `preserve-subagent-reports.mdc`. Таблица запретов сессии в always-apply короче, чем в `command-session-persistence.mdc:37-45`, который читать запрещено.
8. **Средняя — чат имеет несколько хозяев одного абзаца.** Spec `chat-surface-clarity`, `opsx-output-style.md` §5.2 (140 КБ), stub и full бюджета. Поведение сдачи совпадает. Правка одного файла без двух других снова разведёт kit.
9. **Низкая — псевдоправило** `.cursor/docs/1c-coding-standards.md:1-11` и каталог `doc/*.html` на `develop`.
10. **Низкая — ADR как журнал инцидентов.** Индекс честный, номера целые, superseded не выдаются за живые. Load-Bearing на одну строку маркера делает каталог нечитаемым как архитектуру.
11. **Не дефект.** Бюджет always-apply 24,89 КБ ≤ 34 КБ. Семь агентов с `model: inherit`. Нарезка при создании без вопроса (`openspec-new-change/SKILL.md:419-426`). Режим API согласован. Capability карты сценария снята и в живом `.cursor/` не осталась. Пустой KB при живой таксономии — штатное состояние до первой записи факта.

**Ответ на вопрос.** Skills и rules на `main` и `develop` — один runtime. Specs, ADR, архивы, второй глоссарий и песочница — второй kit, который этот runtime описывает с отставанием и местами описывает другую поставку. Пока spec `kit-distribution` не совпадёт с README, а чтение `project.md` и `_index.yaml` не получит один kit-обход, набор нельзя считать одним целым.
