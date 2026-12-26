# Исследование: паспорт и пустая база знаний в репозитории кита

Дата сверки: 2026-12-26. Ветка: `develop`. Режим: чтение живых текстов `.cursor/**`, `AGENTS.md`, `README.md`, `openspec/specs/**`, `openspec/knowledge/**`. Архив заявок не источник правды runtime. Файлы кита не менялись. `src/**` в репозитории нет.

## Вводные

- **Вопрос:** какой один обход чтения паспорта и как читать пустую базу знаний.
- **Исходный запрос:** выяснить, как кит без паспорта и без индекса знаний должен читать эти файлы.
- **Симптом:** навыки велят читать паспорт и индекс знаний, которых в репозитории кита нет.
- **Объекты:** `openspec/project.md` (нет), `openspec/knowledge/_index.yaml` (нет), `openspec/knowledge/_taxonomy.yaml` (есть, домен `kit`), навыки explore/new/verify/archive/knowledge-audit/knowledge-init, правила `project-paths` и `capture-to-project`.
- **user-goal:** какой текст хозяин состава `main`, какой один обход чтения паспорта, как читать пустую базу знаний и какой словарь остаётся единственным для поставки.
- **Решено, когда:** кит без паспорта и без списка знаний читается одним обходом.

Сверка с уже решённым серией (не пересматривалось, сверено с живыми текстами):

| Решение серии | Живой текст |
|---|---|
| Пустая база штатна: таксономия есть, списка и фактов нет. Индекс через knowledge-init не создаётся | На диске только `_taxonomy.yaml`. `openspec-knowledge-init/SKILL.md:45` список не трогает. `openspec/specs/knowledge-fact-recording/spec.md:50-52` то же |
| Паспорта нет; explore/new/verify/archive велят читать; обход есть у записи кода | Подтверждено. Обход шире одной записи кода: см. раздел обходов |
| Аудит и вход исследования читают `_index.yaml` без ветки «файла нет» | `openspec-knowledge-audit/SKILL.md:42`, `openspec-explore/SKILL.md:54` |
| Паспорт кита «чтобы ссылка появилась» не создавать, пока поставка запрещает паспорт | `init-project-protocol.md:65`, `capture-to-project.mdc:19`, `commands/init-project.md:8` |
| Пустую базу не чинить созданием индекса; чинить чтение отсутствующего списка | Формат, закрытие и knowledge-add уже так читают. Аудит и вход — нет |

Факт диска на момент сверки: `openspec/project.md` отсутствует; в `openspec/knowledge/` только `_taxonomy.yaml`.

---

## Состояние файлов

| Файл | На диске | Кто обязан читать без ветки «файла нет» |
|---|---|---|
| `openspec/project.md` | нет | explore, new, verify, archive, apply, extend, status (маркеры), code-truth, project-paths (действия 1–3) |
| `openspec/knowledge/_index.yaml` | нет | вход explore, architect-gate, precedent-regression, audit шаг 1, audit `--metrics` |
| `openspec/knowledge/_taxonomy.yaml` | есть | knowledge-add, archive (словарь), audit `--taxonomy-sync` |

---

## Таблица обязательных чтений паспорта

Колонка «ветка нет файла»: есть ли в том же месте исход, если `openspec/project.md` отсутствует.

| Файл:строка | Кто читает | Зачем | Ветка «файла нет» / kit-only |
|---|---|---|---|
| `.cursor/skills/openspec-explore/SKILL.md:54` | вход исследования, до брифа | паспорт как допустимое чтение | нет |
| `.cursor/skills/openspec-explore/SKILL.md:205` | промпт Task исследования | пути cf/cfe | нет. Always-apply якорь `:35` велит блок опустить, навык этого не повторяет |
| `.cursor/skills/openspec-new-change/SKILL.md:68` | создание заявки, Metadata Gate | `defaultDeveloper`, `cfMarkerPrefix` | нет для чтения. Kit-only `:78` закрывает вопрос маркера (`developer: n/a`), но Read паспорта на `:68` остаётся |
| `.cursor/skills/openspec-new-change/SKILL.md:217` | создание заявки, шаг 3 | ограничения каталогов и соглашений | нет |
| `.cursor/skills/openspec-verify-change/SKILL.md:187` | проверка, загрузка артефактов | паспорт в списке обязательных чтений | нет |
| `.cursor/skills/openspec-verify-change/SKILL.md:318` | проверка, Code-Truth | Grep по путям из паспорта | нет. Отсылает к `code-truth-gate.mdc` |
| `.cursor/skills/openspec-archive-change/SKILL.md:91` | закрытие, маркеры | `cfMarkerPrefix` | нет |
| `.cursor/skills/openspec-archive-change/SKILL.md:176` | закрытие, Code-Truth | Grep по путям из паспорта | нет |
| `.cursor/skills/openspec-apply-change/SKILL.md:78` | реализация | ограничения проекта | нет. Текст прямо велит обязательное чтение сохранить |
| `.cursor/skills/openspec-apply-change/SKILL.md:126` | реализация, маркеры | `defaultDeveloper`, `cfMarkerPrefix` | нет. `:137` спрашивает ФИО, если и в паспорте пусто — это про пустое значение, не про отсутствие файла |
| `.cursor/skills/openspec-extend-change/SKILL.md:67` | дописывание, до брифа | паспорт вместе с артефактами | нет |
| `.cursor/skills/openspec-extend-change/SKILL.md:199` | дописывание после «да» | пути cf/cfe | нет |
| `.cursor/skills/openspec-status/SKILL.md:58` | снимок заявки, маркеры | `defaultDeveloper`, `cfMarkerPrefix` | нет. Соседняя строка `:54` для профиля модели уже говорит «если файл есть» |
| `.cursor/rules/project-paths.mdc:15` | любой поиск/чтение `src/` | таблица путей | нет в действиях 1–3. Обход только в «Связь» `:27` |
| `.cursor/rules/code-truth-gate.mdc:26` | apply / verify post-apply / archive / extend `--code-sync` | пути cf/cfe | нет |
| `.cursor/rules/code-truth-gate.mdc:34` | тот же гейт | Grep по путям паспорта | нет |
| `.cursor/skills/review/SKILL.md:82` | ревью расширения | пути cfe | нет |
| `.cursor/skills/review/SKILL.md:205` | ревью, whitelist | overlay таблиц | частично: «если секции project нет» — про секцию, не про отсутствие файла |
| `.cursor/skills/review/SKILL.md:339` | ревью `&ИзменениеИКонтроль` | пара cf/cfe | нет |
| `.cursor/agents/onec-code-explorer.md:21` | обследование кода | пути | нет пометки omit. Есть «блок в промпте» |
| `.cursor/agents/onec-code-architect.md:17` | архитектор | пути | нет пометки omit |
| `.cursor/agents/onec-trace-analyst.md:21` | разбор трассы | пути | нет пометки omit |
| `.cursor/rules/1c-metadata-validation.mdc:15` | проверка метаданных | пути XML | нет |
| `.cursor/docs/marker-layers-guide.md:34` | навигация маркеров | Read паспорта | нет |

Навыки overview, explain, techproject, bulk-archive, sync в живом Grep чтений паспорта не дали.

Запись паспорта (не чтение, для границы «не создавать»):

| Файл:строка | Что сказано |
|---|---|
| `.cursor/rules/capture-to-project.mdc:17-19` | если файла нет — каркас; в kit каталог серий и паспорт не заводить |
| `.cursor/docs/init-project-protocol.md:65` | в репозитории поставки `openspec/project.md` не создавать |
| `.cursor/commands/init-project.md:8` | в kit паспорта нет; появляется после `/init-project` в проекте 1С |
| `.cursor/skills/openspec-explore/SKILL.md:357` | допись ссылки на серию в уже настроенном проекте; молча не писать |

---

## Таблица обязательных чтений списка знаний

| Файл:строка | Кто читает | Ветка «файла нет и фактов нет» |
|---|---|---|
| `.cursor/skills/openspec-explore/SKILL.md:54` | вход исследования до брифа: «KB Discovery (`_index.yaml`)» | нет |
| `.cursor/skills/openspec-explore/SKILL.md:112-114` | шаг 1.6 Discovery | своей ветки нет; отсылка к `architect-gate` / `knowledge-format` |
| `.cursor/rules/architect-gate.mdc:71` | Discovery перед архитектором | нет. Шаг 0 (`:68-69`) закрывает только отсутствие `_taxonomy.yaml` |
| `.cursor/rules/precedent-regression-gate.mdc:71` | проверка слоя 2.4, инварианты | нет |
| `.cursor/skills/openspec-knowledge-audit/SKILL.md:42` | основной аудит, шаг 1 | нет. Grep по навыку: нет «файла нет» / «файлов фактов нет» |
| `.cursor/skills/openspec-knowledge-audit/SKILL.md:85` | `--metrics` | нет |
| `.cursor/skills/openspec-extend-change/SKILL.md:69` | Discovery дописывания | своей ветки нет; ссылка на explore 1.6 |
| `.cursor/skills/openspec-extend-change/SKILL.md:74` | разрешённые чтения до брифа | нет |
| `.cursor/skills/openspec-extend-change/SKILL.md:317` | Discovery перед архитектором дописывания | есть: «если файлы есть» |
| `.cursor/rules/knowledge-format.mdc:286` | формат, Failure modes | есть: нет списка и нет фактов = пустой список |
| `.cursor/rules/knowledge-format.mdc:371-372` | формат, Discovery шаг 1 | есть |
| `.cursor/skills/openspec-archive-change/SKILL.md:70-72` | закрытие, шаг 2b | есть |
| `.cursor/skills/openspec-knowledge-add/SKILL.md:108-109` | отдельная запись факта | есть |
| `.cursor/skills/openspec-knowledge-add/SKILL.md:203` | проверка списка при записи | есть |

`openspec-knowledge-init/SKILL.md:14` читает паспорт «если есть»; `:45` список не создаёт. Это уже согласовано с пустой базой.

`init-project-protocol.md:74` создаёт пустой `_index.yaml` в **целевом** проекте. На поставку кита это не переносится: в kit списка нет, и knowledge-init его не пишет.

---

## Существующие обходы

### Паспорт

Уже действующие тексты, которые позволяют работать без файла:

| Файл:строка | Формула обхода | Охват |
|---|---|---|
| `.cursor/rules/1c-agent-delegation.mdc:35` | «Пути `openspec/project.md` — в промпт агента; в kit файла нет, блок опускается.» | always-apply; только блок путей при делегировании |
| `.cursor/rules/project-paths.mdc:27` | блок путей **или** явная пометка omit (kit без паспорта). Якорь — delegation | делегирование 1С-агентам |
| `.cursor/agents/onec-code-writer.md:17` и `:25` | omit → не HALT по `project_paths` | только writer |
| `.cursor/agents/onec-code-reviewer.md:53` | «В kit-репозитории `project.md` отсутствует — блок путей опускается.» | только reviewer |
| `.cursor/skills/1c-agent-patterns/writer.md:49` (и `:121`, `:190`) | в kit без project.md — блок или omit | промпт writer |
| `.cursor/docs/marker-canon.md:27` | Zero-config: нет паспорта или пустой overlay → baseline kit. VALUE без дефолта — спросить | маркеры и overlay, не сам Read навыка |
| `.cursor/rules/bsl-antipatterns.mdc:98` | без project.md — kit baseline; VALUE без дефолта — спросить | reviewer AP |
| `.cursor/rules/1c-writer-pipeline.mdc:156` | Comment Hygiene работает без паспорта | гигиена комментариев |
| `.cursor/skills/review/SKILL.md:293` | то же для шага 1.10 | ревью |
| `.cursor/skills/openspec-knowledge-init/SKILL.md:14` | «Прочитать `openspec/project.md` (если есть).» | только knowledge-init |
| `.cursor/skills/openspec-status/SKILL.md:54` | override профиля «если файл есть» | только профиль модели, не маркеры |
| `.cursor/rules/model-adaptation.mdc:16` | паспорт создаётся `/init-project`; в kit отсутствует | пометка, не алгоритм чтения навыка |
| `AGENTS.md:21` | пути после `/init-project`; в kit нет | навигация |
| `.cursor/rules/capture-to-project.mdc:19` | в kit паспорт не заводить | запрет записи |

Серия сказала: «обход есть у записи кода». Живые тексты подтверждают ядро: writer + reviewer + always-apply omit путей. Рядом уже стоят zero-config маркеров и «если есть» у knowledge-init. Навыки цикла заявки (explore/new/verify/archive/apply) этот обход не вызывают: они велят Read файла.

`project-paths.mdc:15-17` по-прежнему требует прочитать паспорт перед `src/`. В ките `src/` нет, но навык исследования на `:205` всё равно требует пути из паспорта.

Explorer, architect и trace-analyst пометки omit не имеют. Обход для них живёт только у оркестратора (`1c-agent-delegation.mdc:35`).

### Пустая база

Хозяин правила чтения уже написан:

`.cursor/rules/knowledge-format.mdc:371-372` (Discovery):

- файла списка нет и файлов фактов нет — то же пустое значение, что у пустого списка; поиск возвращает пустой список; отсутствие словаря так не называется;
- файла списка нет, а факты есть — не пустой список; запись стоп, предлагается `--reindex`;
- список есть, но не читается — не считать отсутствующим.

То же в Failure modes `:286-288`, в закрытии `:70-75`, в knowledge-add `:108-112`. Спека `knowledge-fact-recording` это закрепляет.

Дыра: аудит шаг 1 и вход explore `:54` этот алгоритм не повторяют и не отсылают к нему явно в строке чтения. Architect-gate шаг 1 тоже читает список без ветки, хотя шаг 1.6 explore ссылается на format. Precedent-gate `:71` читает список без ветки.

Итог для пустого кита, если читать по хозяину формата: совпадений нет, фраза «Discovery выполнен, совпадений нет» законна, индекс не создаётся, `--reindex` не предлагается.

---

## Рекомендация одного обхода паспорта

**Хозяин обхода:** уже существующая формула always-apply `.cursor/rules/1c-agent-delegation.mdc:35` («в kit файла нет, блок опускается»), расширенная с блока путей до любого обязательного чтения паспорта. Рядом стоят `project-paths.mdc:27` (omit при делегировании) и `marker-canon.md:27` (zero-config overlay). Новый файл обхода не нужен. Паспорт в ките не создавать.

**Текст одного обхода (для навыков и гейтов, которые сейчас велят Read):**

> Паспорт `openspec/project.md` читается, если файл есть. Если файла нет — это штатное состояние репозитория кита до `/init-project`. Команда не останавливается и паспорт не создаёт. Блок путей в промпт агента опускается. Overlay маркеров пуст: действуют baseline `marker-canon.md` и Metadata заявки. VALUE без дефолта (`defaultDeveloper`, пути cf/cfe) спрашиваются только когда без них нельзя продолжить шаг; для доказанного kit-only (`developer: n/a`, нет `src/`) вопрос не задаётся. Ограничения каталогов из паспорта не действуют.

Куда этот один обход должен дойти, иначе кит снова упрётся в отсутствующий файл:

- навыки: explore `:54` и `:205`, new `:68` и `:217`, verify `:187` и `:318`, archive `:91` и `:176`, apply `:78` и `:126`, extend `:67` и `:199`, status `:58`;
- гейты: `code-truth-gate.mdc:26`, `project-paths.mdc:15`;
- ревью: `review/SKILL.md:82` и `:339`.

Не предлагается: второй обход «только для kit-only заявок»; создание `openspec/project.md`; копирование omit в каждый навык своим текстом.

Почему хозяин — delegation `:35`, а не project-paths: project-paths закрывает только пути выгрузки. Цикл заявки читает паспорт ещё ради ФИО, префикса маркера и ограничений каталогов. Always-apply якорь уже произносит «в kit файла нет». Его достаточно сделать хозяином чтения, а не только делегирования.

`project-paths.mdc` остаётся хозяином путей, когда паспорт есть. Когда паспорта нет, он ссылается на тот же обход, а не держит отдельную ветку.

---

## Рекомендация одного правила чтения пустой базы

**Хозяин правила:** уже написанный Discovery в `.cursor/rules/knowledge-format.mdc:371-372`. Новое правило не сочинять. Индекс не создавать. knowledge-init список не пишет — так и оставить.

**Как читать пустую базу кита:**

1. Проверить наличие `_taxonomy.yaml`. В ките файл есть — словарь не отсутствует.
2. Проверить `_index.yaml` и файлы фактов (`.md` в `openspec/knowledge/`, кроме `_archive/`).
3. Списка нет и фактов нет → пустой список, поиск без совпадений, фраза «Discovery выполнен, совпадений нет». Это не ошибка, не `Rebuild — reindex`, не повод писать пустой `_index.yaml`.
4. Списка нет, а факты есть → не пустая база; запись стоп; `--reindex`.
5. Список есть и не читается → не считать отсутствующим; `--reindex`.

Куда правило ещё не дошло (сейчас читают список без ветки):

- `.cursor/skills/openspec-knowledge-audit/SKILL.md:42` и `:85`;
- `.cursor/skills/openspec-explore/SKILL.md:54`;
- `.cursor/rules/architect-gate.mdc:71`;
- `.cursor/rules/precedent-regression-gate.mdc:71`.

Достаточно, чтобы эти места читали список по хозяину формата, а не заводили свой алгоритм. Explore `:54` может оставить «KB Discovery», если шаг 1.6 явно вызывает `knowledge-format.mdc` § DISCOVERY, включая ветку отсутствующего списка.

`--reindex` на пустом каталоге без фактов в этой рекомендации не запускать: пересборка пустого каталога первую запись списка не заменяет (`archive` `:288`, `knowledge-add` `:367`).

---

## Состав `main` и словарь поставки

Это соседние вопросы user-goal; к обходу паспорта они не сводятся, но в брифе узла стоят рядом.

**Хозяин состава `main` по живым текстам поставки, которые совпадают друг с другом:**

- `README.md:30-36` — `main`: `.cursor/`, `AGENTS.md`, `README.md`, `tools/`; без `openspec/` эволюции;
- `.cursor/docs/delivery-integrity.md:20` — на `main` нет каталога `openspec/`; есть `tools/`;
- `.cursor/docs/kit-template-workflow.md:32` — то же.

**Расходится спека:** `openspec/specs/kit-distribution/spec.md:21-22` требует на `main` ещё `openspec/specs/` и `openspec/adrs/` и запрещает `tools/`. Это описание другой ветки, чем README и чеклист целостности.

Рекомендация хозяина состава: README + `delivery-integrity.md` + `kit-template-workflow.md`. Спеку поставки выровнять под них, а не наоборот. На `main` в поставке кита паспорта и списка знаний всё равно нет: `openspec/` эволюции снимается целиком.

**Словарь поставки:** единственный словарь, который едет в проект 1С, — `.cursor/docs/glossary.md`. На него указывают `AGENTS.md`, `delivery-integrity.md:14` и спека `always-apply-context-budget`. В нём есть термины серии (`glossary.md:18-25`). Второй файл `openspec/glossary.md` живёт только в эволюции на `develop`, серии не знает (`:9` без серии), в поставку `main` не входит. Для поставки он не словарь.

---

## Для заказчика

В репозитории кита нет карточки проекта и нет списка фактов базы знаний. Словарь областей знаний на месте. Так и задумано: карточку и пустой список здесь не заводят.

Сейчас исследование, создание заявки, проверка и закрытие всё равно требуют открыть карточку проекта. Если файла нет, шаг спотыкается, хотя для кита это обычное состояние. У записи кода обход уже есть: путей из карточки не ждут и работу не останавливают. Тот же обход нужно сделать общим: нет карточки — читать нечего, карточку не создавать, для работы по самому киту этого достаточно.

База знаний кита пустая: фактов нет, списка фактов нет. Правило «нет списка и нет фактов — база пустая, это не поломка» уже записано в формате знаний, при закрытии заявки и при отдельной записи факта. Проверка базы знаний и вход исследования это правило ещё не повторяют: они требуют открыть список, которого нет. Их нужно читать по уже существующему правилу пустой базы, а не создавать пустой список заранее.

Карточку проекта и список фактов в ките создавать не нужно. Следующий шаг — постановка заявки, которая пропишет один обход чтения карточки и одно чтение пустой базы по уже существующим текстам.
