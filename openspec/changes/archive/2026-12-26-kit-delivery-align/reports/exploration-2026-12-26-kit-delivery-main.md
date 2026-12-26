# Exploration: хозяин состава ветки main и расхождения поставки

Дата: 2026-12-26. Ветка сверки: `develop` (`caec4e72ba708544aa027b078d1e956c841d9faf`, совпадает с `origin/develop`). Ветка `main`: `660be03cfbf5027f86922562b95bacea07a6e9e0`, совпадает с `origin/main`. Рабочее дерево чистое. Состав веток снят через `git ls-tree` и `git show main:<path>`. Файлы кита не менялись. `src/**` и `.bsl` не читались.

## Вводные

- **Исходный запрос:** выяснить, какое описание поставки должно совпадать с живой веткой `main`.
- **Область:** репозиторий кита (не конфигурация 1С); тексты поставки на `develop` и `main`; фактический состав веток; связанные чтения паспорта, пустой базы знаний и словарей, без которых постановка узла 3 не закрывается.
- **Объекты/пути:** `README.md`, `.cursor/docs/delivery-integrity.md`, `.cursor/docs/kit-template-workflow.md`, `openspec/specs/kit-distribution/spec.md`, `openspec/specs/kit-project-neutrality/spec.md`, ветки `main` и `develop`. Дополнительно сверены `AGENTS.md`, `.cursor/docs/faq-kit.md`, `.cursor/docs/quick-start.md`, `.cursor/docs/glossary.md`, `openspec/glossary.md`, чтения `openspec/project.md` и `openspec/knowledge/_index.yaml`.
- **Симптом:** описание поставки расходится с живой веткой `main`.
- **Вопрос:** какой текст хозяин состава ветки `main`.

Слоты шапки сформулированы из постановки, не из находок. Узел серии: `openspec/roadmaps/kit-coherence/queue.md:22-29`, бриф `openspec/roadmaps/kit-coherence/briefs/3.md`.

## Свод

Живая `main` совпадает с README, рецептом поставки и чеклистом целостности: `.cursor/`, `AGENTS.md`, `README.md`, `tools/`, плюс `.gitignore`; каталога `openspec/` нет. Спека `kit-distribution` описывает другую `main`: требует `openspec/specs/` и `openspec/adrs/`, запрещает `tools/`. Эта спека последний раз менялась 2026-08-27 и не догнала перенос парсера 2026-08-31.

Сейчас на роль хозяина состава претендуют несколько текстов. Фактически дерево держат README и `kit-template-workflow.md`. Спека претендует как закон эволюции, но врёт. Для следующей заявки логичный единственный хозяин состава — `openspec/specs/kit-distribution/spec.md` после выравнивания с живой `main`: спека остаётся контрактом на `develop`, остальные тексты ссылаются и не копируют состав. README остаётся человеческой картой на `main`, где спек нет.

Паспорт `openspec/project.md` в ките отсутствует. Обход «файла нет — блок путей опускается» есть у записи кода. Исследование, создание, проверка, реализация и закрытие велят читать паспорт без этой ветки.

Пустая база знаний кита штатна: есть `_taxonomy.yaml`, нет `_index.yaml` и файлов фактов. Формат, запись и закрытие это знают. Аудит и список допустимых чтений исследования по-прежнему называют отсутствующий список.

Словарь поставки — `.cursor/docs/glossary.md`. Второй словарь `openspec/glossary.md` живёт только на `develop`, серии не знает и на `main` не едет.

Инвентаризация из постановки подтверждена, с уточнениями ниже.

## Факты: состав веток

### Верхний уровень

`git ls-tree --name-only develop`:

- `.cursor`
- `.gitignore`
- `AGENTS.md`
- `README.md`
- `doc`
- `openspec`
- `temp`

Каталога `tools/` на `develop` нет (`Test-Path tools` → False; `git ls-tree HEAD -- tools` пуст). Каталога `src/` нет. `openspec/project.md` нет (`Test-Path openspec/project.md` → False).

`git ls-tree --name-only main`:

- `.cursor`
- `.gitignore`
- `AGENTS.md`
- `README.md`
- `tools`

На `main` нет `openspec/`, нет `temp/`, нет `doc/`, нет `src/`. Рекурсивно на `main` 316 файлов; в `tools/` один файл: `tools/1CParserPFF.exe`.

Уточнение к инвентаризации: на обеих ветках есть корневой `.gitignore`. Описания состава его обычно не называют. На `develop` сверх инвентаризации есть `doc/` (три файла) и закоммиченный `temp/`. `.gitignore:2` прячет `temp/`, но дерево `develop` эти файлы всё равно содержит.

### Что есть на main из запрошенных текстов

| Путь | `develop` | `main` |
|---|---|---|
| `README.md` | есть | есть, тот же blob, что на `develop` |
| `AGENTS.md` | есть | есть, blob другой |
| `.cursor/docs/delivery-integrity.md` | есть | есть, тот же blob |
| `.cursor/docs/kit-template-workflow.md` | есть | есть, тот же blob |
| `openspec/specs/kit-distribution/spec.md` | есть | нет |
| `openspec/specs/kit-project-neutrality/spec.md` | есть | нет |
| `openspec/glossary.md` | есть | нет |
| `openspec/knowledge/_taxonomy.yaml` | есть | нет (нет всего `openspec/`) |
| `.cursor/docs/glossary.md` | есть | есть, blob другой |
| `.cursor/templates/seed/` | есть | есть |

`main` vs `origin/main`: оба `660be03`. Последний коммит `main`: «Публикация поставки: на main только шаблон».

### Содержимое `.cursor` на момент сверки

Число файлов `.cursor` на `develop` и `main` одинаково: 312. Имена файлов `.cursor` между ветками расходятся: `git diff --name-only main develop -- .cursor` показывает десятки правок навыков, правил и документов после последней публикации. Бриф узла 3 (`briefs/3.md:9`) говорит, что runtime навыков на `main` и `develop` совпадает. На дату этой сверки это уже не так: `develop` впереди `main` на 5 коммитов (`git rev-list --count main..develop` → 5). Для вопроса о **составе** `main` это фон: состав верхнего уровня от этих правок не меняется. Для публикации — отдельный факт: следующая публикация снова сольёт `develop` в `main`.

`AGENTS.md` на `develop` короче на указатель журнала. На `main` строка 18 ещё содержит «Журнал → `.cursor/docs/agents-CHANGELOG.md`». На обеих ветках `AGENTS.md:22` ссылается на `openspec/specs/review-quality-disposition/spec.md`. На `main` этого файла нет.

## Факты: тексты, которые описывают состав main и поставку

### README.md — совпадает с живой main

`README.md` одинаков на `develop` и `main`.

`README.md:7`:

> Этот файл описывает **репозиторий kit**. В проект 1С его не копируют.

`README.md:9-14` — в проект копируются только `.cursor/` и `AGENTS.md`; `openspec/` кита не копируют.

`README.md:20-27` — таблица путей. `tools/` «живут на `main`», в проект не едут. `openspec/specs/` и `openspec/adrs/` «живут на `develop`».

`README.md:34`:

> `main` | поставка шаблона: `.cursor/` и `AGENTS.md` (плюс `README.md` и `tools/`); без `openspec/` эволюции kit

`README.md:36`: публикация — слияние и снятие архивов и спек; `tools/` на `main` оставлять.

`README.md:60`:

> Удалить с `main`: `openspec/` целиком (specs, ADR, архивы ЗНИ — они остаются на `develop`). Каталог `tools/` не снимать.

Таблица README не называет `.gitignore`. Живая `main` его содержит.

### kit-template-workflow.md — совпадает с живой main

Файл одинаков на `develop` и `main`. `AGENTS.md:5` на обеих ветках называет его поставкой:

> **Поставка:** `.cursor/docs/kit-template-workflow.md` (kit на `develop`).

`kit-template-workflow.md:7-12` — обязательная поставка в проект: `.cursor/` и `AGENTS.md`.

`kit-template-workflow.md:18-23` — не копировать `README.md`, `openspec/`, `tools/`, локальные `temp/`.

`kit-template-workflow.md:32`:

> **`main`** — поставка шаблона: `.cursor/**`, `AGENTS.md`, `README.md`, `tools/`. Без `openspec/` эволюции kit (specs, ADR, рабочие ЗНИ, архивы).

`kit-template-workflow.md:37`:

> удалить с `main`: каталог `openspec/` (если влился); каталог `tools/` не снимать;

`kit-template-workflow.md:50` сам отсылает устройство репозитория и веток к `README.md`.

### delivery-integrity.md — совпадает с живой main

Файл одинаков на `develop` и `main`.

`delivery-integrity.md:20`:

> **Состав `main`:** нет каталога `openspec/` (specs/ADR/архивы живут на `develop`); есть `tools/`; заготовка шаблона ЗНИ — `.cursor/templates/seed/`.

`delivery-integrity.md:7` — copy-smoke: копируются только `.cursor/` + `AGENTS.md`.

`delivery-integrity.md:14` — глоссарий поставки: `.cursor/docs/glossary.md`.

`delivery-integrity.md:18` словом «поставка» называет `.cursor/` плюс корневые `AGENTS.md` и `README.md`. Это проверка текстов на ветке, не список копирования в проект 1С.

### faq-kit.md и quick-start.md — короткие указатели

`faq-kit.md:55`:

> Копируются `.cursor` + `AGENTS.md`. Specs, ADR и ЗНИ эволюции kit живут на `develop`; на `main` — только шаблон.

`quick-start.md:5` отсылает устройство репозитория и веток к `README.md`, поставку — к `kit-template-workflow.md`.

`quick-start.md:9-14` — копировать `.cursor/` и `AGENTS.md`; `openspec/` кита не копировать.

Оба файла есть на `main`. На `develop` они новее, чем на `main` (публикация отстаёт).

### AGENTS.md — указатель, не состав

`AGENTS.md:5` перечисляет поставку, целостность и устройство репо. Состава `main` сам не задаёт. На `main` тот же указатель.

### kit-distribution/spec.md — претендует на закон, расходится с живой main

Файл есть только на `develop`. Последнее изменение: `581dd0e` 2026-08-27, «Вернуть копирование kit и перенести сценарии в поставку». После этого спека не менялась (`git diff 581dd0e HEAD -- openspec/specs/kit-distribution/spec.md` пуст).

`openspec/specs/kit-distribution/spec.md:5`:

> Поставка kit в проекты 1С: состав дистрибутива, роль веток `develop`/`main`, способ подключения копированием.

`openspec/specs/kit-distribution/spec.md:10` — в проект копируются `.cursor/**` и `AGENTS.md`; `tools/` в проект не копируются. Эта часть с живой практикой совпадает: `tools/` остаются на `main`, в проект не едут.

`openspec/specs/kit-distribution/spec.md:21`:

> Ветка `main` SHALL содержать `.cursor/**`, `AGENTS.md`, `README.md` (устройство репозитория), `openspec/specs/`, `openspec/adrs/`. Ветка `main` SHALL NOT содержать `openspec/changes/archive/`, рабочие папки `openspec/changes/<имя>` и каталог `tools/`.

`openspec/specs/kit-distribution/spec.md:25`: после публикации на `main` нет архивов и нет `tools/`.

`openspec/specs/kit-distribution/spec.md:28`: cleanup снимает архивы и утилиты.

`openspec/specs/kit-distribution/spec.md:32`: с `main` снимаются архивы и `tools/`.

На дату `581dd0e` спека ещё могла описывать `main` со спеками. Коммит `6213eb6` «Перенести парсер трасс на main: tools/ в поставке шаблона» правил README, `delivery-integrity.md`, `kit-template-workflow.md` и добавил `tools/1CParserPFF.exe`. Спеку не трогал. Коммит `612a34f` 2026-08-31 «Убрать tools с develop: парсер трасс живёт на main» снова обновил README. Спека на `612a34f` уже требовала `openspec/specs/` на `main` и запрещала `tools/` — сверка `git show 612a34f:openspec/specs/kit-distribution/spec.md`.

История `main` подтверждает живой порядок: `b25a7b5` «Снять каталог openspec с поставки.» Поздние публикации пишут «Каталог openspec на поставке не остаётся.»

### kit-project-neutrality/spec.md — не хозяин состава

`openspec/specs/kit-project-neutrality/spec.md:1-5` задаёт нейтральность поставки `.cursor/**`: фильтр маркеров по `cf`/`cfe`, учебные примеры без имён реальных проектов. Состава ветки `main` не описывает. На `main` файла нет, как и всех спек.

### Прочие тексты develop, которые касаются поставки

- `openspec/specs/always-apply-context-budget/spec.md:58` — термины workflow брать из `.cursor/docs/glossary.md` внутри поставки; ссылка на `kit-distribution`.
- `openspec/specs/change-series-roadmap/spec.md:339` и `:348` — «словарь поставки» должен знать серию заявок.
- `.cursor/docs/init-project-protocol.md:65` — в репозитории поставки кита `openspec/project.md` не создавать; пустой `_index.yaml` создаёт `/init-project` в целевом проекте.
- `openspec/roadmaps/kit-coherence/briefs/3.md:16` — спека поставки требует на `main` спеки и запрещает `tools/`; README и фактическая ветка говорят обратное. На дату сверки это подтверждено.

## Кто сейчас претендует на роль хозяина

| Текст | Что утверждает | Совпадает с живой main | Есть на main |
|---|---|---|---|
| `openspec/specs/kit-distribution/spec.md` | Закон состава `main` и дистрибутива | Нет: требует спеки и ADR, запрещает `tools/` | Нет |
| `README.md` | Устройство репозитория и веток | Да, кроме неназванного `.gitignore` | Да |
| `.cursor/docs/kit-template-workflow.md` | Рецепт поставки; `AGENTS.md` зовёт его «Поставка» | Да | Да, внутри `.cursor/` |
| `.cursor/docs/delivery-integrity.md` | Чеклист состава перед версией | Да | Да, внутри `.cursor/` |
| `.cursor/docs/faq-kit.md` | Короткий ответ, ссылка на workflow | Да, без полного списка | Да |
| `.cursor/docs/quick-start.md` | Что копировать в проект | Да для копирования; состав `main` отдаёт README | Да |
| `AGENTS.md` | Указатель на workflow, README, integrity | Состав сам не задаёт | Да |

Итог «кто хозяин сейчас»: единого хозяина нет. Для читателя `main` фактический текст состава — `README.md` (его же quick-start и workflow называют устройством веток). Для агента в проекте 1С поставку открывает `kit-template-workflow.md`. Спека на `develop` претендует быть законом и описывает снятую картину `main`.

## Таблица расхождений: текст vs живая main

Живая `main`: `.cursor/`, `.gitignore`, `AGENTS.md`, `README.md`, `tools/1CParserPFF.exe`. Нет `openspec/`, нет `src/`, нет `doc/`, нет `temp/`.

| Утверждение текста | Живая main | Расхождение |
|---|---|---|
| Спека `:21`: `main` содержит `openspec/specs/` и `openspec/adrs/` | Каталога `openspec/` нет | Да |
| Спека `:21`: `main` не содержит `tools/` | `tools/1CParserPFF.exe` есть | Да |
| Спека `:25`: после публикации на `main` нет `tools/` | `tools/` есть | Да |
| Спека `:28` и `:32`: cleanup снимает утилиты / `tools/` | Публикация `tools/` оставляет | Да |
| Спека `:10`: `tools/` не копируются в проект 1С | `tools/` на `main` есть, в проект не копируются | Нет для копирования; путаница только если читать запрет как «нет на main» |
| Спека `:25`: состав `.cursor/**` на `main` совпадает с `develop` | Сейчас `.cursor` на `develop` новее | Да на дату сверки; это отставание публикации, не состав верхнего уровня |
| README `:34`: `main` = `.cursor/`, `AGENTS.md`, `README.md`, `tools/`, без `openspec/` | Совпадает; сверх списка есть `.gitignore` | Почти нет |
| README `:26`: `tools/` живут на `main` | Да; на `develop` `tools/` нет | Нет |
| workflow `:32`: тот же состав, `tools/` не снимать | Совпадает | Нет |
| delivery-integrity `:20`: нет `openspec/`, есть `tools/` | Совпадает | Нет |
| faq `:55`: на `main` только шаблон | Совпадает по смыслу | Нет |
| quick-start `:9-14`: копировать `.cursor/` и `AGENTS.md` | Это правило копирования, не состав ветки | Нет |
| Спека не называет `.gitignore` | `.gitignore` на `main` есть | Мелкий пробел описаний |
| README не называет `.gitignore` | То же | Мелкий пробел |
| `AGENTS.md:22` на `main` ссылается на `openspec/specs/review-quality-disposition/spec.md` | Файла на `main` нет | Да: указатель ведёт в снятый каталог |
| Бриф `:9`: runtime `main` и `develop` совпадает | `.cursor` уже различается | Да на дату сверки |

Главное расхождение описания поставки с живой `main` — спека `kit-distribution`. README, workflow и чеклист с деревом согласованы.

## Рекомендация хозяина состава main

**Сейчас хозяином быть должен, но не является, контракт эволюции.** Живую правду держат README и workflow. Спека отстала на переносе `tools/` и на снятии `openspec/` с `main`.

**Единственный хозяин после выравнивания:** `openspec/specs/kit-distribution/spec.md`.

Почему этот текст:

1. Постановка узла 3 требует, чтобы спека поставки совпала с живой `main` (`briefs/3.md:37`). Пока спека врёт, любой другой «хозяин» оставляет два закона.
2. На `develop` спека — место требования (`SHALL`) для эволюции кита. README и docs — человеческие и агентские тексты поставки.
3. Спека уже названа Purpose как состав дистрибутива и роль веток (`spec.md:5`). Её нужно поправить, не заводить третий список.

Что писать в хозяине после выравнивания (смысл, не готовая формулировка заявки):

- В проект 1С копируются `.cursor/**` и `AGENTS.md`.
- Ветка `main` содержит `.cursor/**`, `AGENTS.md`, `README.md`, `tools/`; каталога `openspec/` нет.
- `tools/` на `main` остаются и в проект не копируются.
- `.gitignore` либо назвать, либо явно оставить вне списка состава шаблона.
- Заготовка ЗНИ живёт в `.cursor/templates/seed/`.

Что делают остальные — ссылка, не копия состава:

| Текст | Роль после выравнивания |
|---|---|
| `README.md` | Человеческая карта репозитория на `main`, где спек нет. Состав тот же, без второго закона. Для человека, который клонирует `main`, README остаётся видимым текстом. |
| `.cursor/docs/kit-template-workflow.md` | Рецепт копирования и публикации. Состав `main` — ссылка на хозяина; свои шаги merge/cleanup не дублируют чужой список «на всякий случай» другими словами. `AGENTS.md` по-прежнему зовёт этот файл поставкой. |
| `.cursor/docs/delivery-integrity.md` | Чеклист сверки дерева с хозяином, не второй перечень «как должно быть». |
| `faq-kit.md`, `quick-start.md`, `AGENTS.md` | Короткие указатели. |
| `kit-project-neutrality/spec.md` | Нейтральность примеров, не состав ветки. |

Почему не оставлять хозяином README: README не копируется в проект и не является требованием OpenSpec; спека тогда продолжит жить отдельной жизнью, как с августа. Почему не оставлять хозяином только workflow: `AGENTS.md` уже зовёт его поставкой, но состав ветки — устройство репозитория; workflow сам отсылает это к README (`kit-template-workflow.md:50`). Один хозяин требования — спека; README и workflow после правки спеки говорят то же самое ссылкой или одной согласованной фразой без расхождения.

Пока спека не выровнена, опираться на README + живое дерево `main`, не на `kit-distribution/spec.md:21-32`.

## Паспорт: один обход для кита без project.md

Факт: `openspec/project.md` на `develop` нет. `AGENTS.md:21`: «после `/init-project`; в kit нет». `init-project-protocol.md:65`: в репозитории поставки кита паспорт не создавать. `change-series-roadmap/spec.md:11`: в репозитории поставки кита паспорт и каталог серий не появляются.

Обход уже есть у записи кода:

- `.cursor/rules/1c-agent-delegation.mdc:35`: «Пути `openspec/project.md` — в промпт агента; в kit файла нет, блок опускается.»
- `.cursor/rules/project-paths.mdc:27`: блок путей или явная пометка omit (kit без `openspec/project.md`).
- `.cursor/agents/onec-code-writer.md:17` и `:25`: omit, без HALT.
- `.cursor/agents/onec-code-reviewer.md:53`: в kit `project.md` отсутствует — блок путей опускается.
- `.cursor/docs/marker-canon.md:27`: нет `project.md` — потребители на baseline kit.
- `.cursor/rules/capture-to-project.mdc:19`: в kit паспорта нет; не заводить.

Чтения без ветки «файла нет»:

- `.cursor/skills/openspec-explore/SKILL.md:54` — до брифа допустим Read `openspec/project.md`. Ветки отсутствия нет.
- `.cursor/skills/openspec-explore/SKILL.md:205` — промпт обязан содержать пути из `openspec/project.md`.
- `.cursor/skills/openspec-new-change/SKILL.md:68` и `:217` — Read паспорта.
- `.cursor/skills/openspec-verify-change/SKILL.md:187` — паспорт в списке обязательного чтения.
- `.cursor/skills/openspec-apply-change/SKILL.md:78` — обязательное чтение паспорта; `:126` — снова Read.
- `.cursor/skills/openspec-archive-change/SKILL.md:91` — Read `openspec/project.md`.
- `.cursor/skills/openspec-status/SKILL.md:58` — Read паспорта; `:54` уже умеет «если файл есть» только для override модели.
- `.cursor/skills/openspec-extend-change/SKILL.md:67` и `:199` — Read паспорта.
- `.cursor/rules/code-truth-gate.mdc:26` — прочитать паспорт для путей cf/cfe.

**Один обход:** нет `openspec/project.md` → паспорт не читать как обязательный файл, паспорт в ките не создавать, работать на baseline kit; для путей 1С — omit, как уже делает запись кода. Этот обход держать в одном месте (якорь рядом с `project-paths.mdc` / `1c-agent-delegation.mdc`) и из навыков ссылаться, не копировать разные оговорки. `status` уже показывает образец «если файл есть» для одного поля.

## Пустая база знаний: как читать без списка

Факт на диске `develop:openspec/knowledge`: только `_taxonomy.yaml`. Нет `_index.yaml`, нет `KB-*.md`. `knowledge-init` список не создаёт: `.cursor/skills/openspec-knowledge-init/SKILL.md:45`. Пустой `_index.yaml` создаёт `/init-project` в целевом проекте (`init-project-protocol.md:65`), не в поставке кита.

Уже умеют пустую базу:

- `.cursor/rules/knowledge-format.mdc:286` и `:371-372`: нет списка и нет файлов фактов → пустой список, не отсутствие словаря.
- `.cursor/skills/openspec-knowledge-add/SKILL.md:108-109`.
- `.cursor/skills/openspec-archive-change/SKILL.md:70-72`.
- `openspec/specs/knowledge-fact-recording/spec.md:21`.

Ещё называют отсутствующий файл без этой ветки:

- `.cursor/skills/openspec-knowledge-audit/SKILL.md:42`: «Прочитать `openspec/knowledge/_index.yaml`.» Шаг 0 (`:39`) считает список разрешённым, не обязательным. Алгоритм `--reindex` (`:77-81`) при нуле фактов может собрать пустой индекс — это уже запись, не чтение пустой базы.
- `.cursor/skills/openspec-explore/SKILL.md:54`: до брифа назван `openspec/knowledge/_index.yaml`. Шаг 1.6 (`:112-114`) отсылает к `knowledge-format.mdc`, где пустая база описана. Буквальный Read из `:54` всё равно бьёт в отсутствующий путь.
- `.cursor/rules/architect-gate.mdc:71`: «Read openspec/knowledge/_index.yaml». Строка `:68-69` знает отсутствие таксономии; отсутствия списка при живой таксономии нет.
- `.cursor/rules/precedent-regression-gate.mdc:71`: Read списка без ветки пустой базы.
- `.cursor/skills/openspec-extend-change/SKILL.md:69` отсылает к шагу 1.6 explore; `:74` снова называет чтение `_index.yaml`.

**Как читать:** таксономия есть, списка нет, файлов фактов нет → это пустой список, не «база не сломана / не инициализирована». `/opsx:knowledge-init` не вызывать ради списка. Аудит и исследование берут ту же ветку, что `knowledge-format.mdc:286`. Если файлы фактов есть, а списка нет — это не пустая база, нужна пересборка.

## Словарь поставки

`AGENTS.md:13`: «Термины — `.cursor/docs/glossary.md`». Этот файл едет внутри `.cursor/` на `main`.

`.cursor/docs/glossary.md:3` называет себя единым словарём. Раздел «Серия заявок» есть на `develop` (`:18-25`) и на `main`. На `develop` статья Repair Loop уже новая (`:51`); на `main` ещё старая («max 2 итерации») — снова отставание публикации, не второй словарь.

`openspec/glossary.md:3` тоже называет себя единым словарём. Раздела серии нет: после рабочего процесса сразу «Разбор и карты» (`:18`). Файл есть только на `develop`. На `main` его нет. Спека серии требует термины серии в словаре поставки (`change-series-roadmap/spec.md:339`, `:348`). Бюджет always-apply требует глоссарий внутри поставки: `.cursor/docs/glossary.md` (`always-apply-context-budget/spec.md:58`).

`.cursor/docs/chat-lexicon.md` — словарь запрещённого жаргона чата, не словарь терминов поставки. Его не смешивать с выбором glossary.

**Единственный словарь поставки:** `.cursor/docs/glossary.md`. `openspec/glossary.md` после выравнивания — ссылка на словарь поставки либо снимается с роли «единый словарь»; вторую полную копию не держать.

## Что не проверялось

- Построчный diff всех 312 файлов `.cursor` между `main` и `develop`.
- Полный `git log develop..main` на соответствие пункту 13 чеклиста (только merge и cleanup). В выборке есть и merge, и cleanup, и отдельные формулировки вроде `804c376 Merge remote-tracking branch 'origin/main'`.
- Содержимое `doc/` и `temp/` на `develop` сверх факта наличия.
- Платформенная документация и стандарты вендора.

## Постановка для следующей заявки (смысл, без записи артефактов)

Решено, когда спека поставки совпадает с живой `main`, кит без паспорта и без списка знаний читается одним обходом, словарь один.

1. Выровнять `openspec/specs/kit-distribution/spec.md` с живой `main` и сделать его хозяином состава.
2. README, workflow, integrity, FAQ, quick-start — ссылка на хозяина, без второго закона.
3. Один обход отсутствующего `openspec/project.md` для навыков цикла, не только для записи кода.
4. Аудит и исследование читают пустую базу по той же ветке, что формат знаний.
5. Словарь поставки один: `.cursor/docs/glossary.md`.

## Для заказчика

Сейчас ветка поставки `main` устроена так, как написано в README: в ней есть правила кита, индекс, описание репозитория и папка `tools`, а папки со спецификациями разработки нет. Отдельная спецификация поставки всё ещё описывает старую картину: будто на `main` лежат спецификации и нет `tools`. Из-за этого два текста спорят, хотя живая ветка уже одна. Имеет смысл оставить один главный текст состава — эту спецификацию — и сначала привести её к живой `main`; README и инструкции пусть на неё ссылаются. В самом ките нет карточки проекта и нет списка базы знаний: это нормально, но часть команд всё ещё велит открыть эти файлы. Словарь для поставки должен остаться один — тот, что лежит внутри `.cursor` и уезжает в проект.
