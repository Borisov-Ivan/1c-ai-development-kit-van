# Exploration: always-on context garbage

Дата: 2026-12-24. Режим: только чтение kit, кроме этого файла. `src/**` и `.bsl` не разбирались.

## Вводные

- **Вопрос исследования:** какой changelog, история и дублированный протокол живут в постоянном контексте и раздувают каждый ход?
- **Исходный запрос:** критический разбор пропатченного kit; мусор как changelog в скиллах **и** в постоянном контексте.
- **Симптом:** kit ощущается как набор заплат; always-on правила несут историю, исключения и запреты из отдельных инцидентов.
- **Объекты:** alwaysApply-правила, `AGENTS.md`, `README.md`, `.cursor/docs/agents-CHANGELOG.md`, `session-discipline`, `gate-dispatcher`, stub бюджета чата, `1c-agent-delegation`; плюс файлы, которые эти правила заставляют читать на обычных ходах.
- **База знаний:** `openspec/knowledge/` содержит только `_taxonomy.yaml`. `_index.yaml` нет. Готовых KB-фактов по этой теме нет.
- **Критерий «постоянный контекст»:** (1) Cursor сам кладёт в каждый ход файлы с `alwaysApply: true` и корневой `AGENTS.md`; (2) always-on текст велит **Read** ещё один файл до действия или до ответа в чат. Второй слой формально on-demand, на практике грузится почти каждый ход `/opsx:*`.

Метод: frontmatter всех `.cursor/rules/*.mdc`; полное чтение always-on и принудительно читаемых тел; размеры в байтах и физических строках; поиск `agents-CHANGELOG`, `Ultra-Lite`, `legacy`, `Бывш`, `как сейчас`, `не копировать`, `Read не требуется`.

## Свод

Always-on слой формально тонкий: четыре правила плюс `AGENTS.md` = **25 489 байт (24,9 КБ)**. Чеклист поставки требует ≤ 34 КБ (`.cursor/docs/delivery-integrity.md:13`). Этот потолок соблюдён и при этом **не измеряет** реальный ход.

Реальный ход почти всегда дочитывает ещё:

| Слой | Когда | Объём |
|---|---|---|
| Always-on (инъекция Cursor) | каждый ход | 24,9 КБ |
| `chat-output-budget-full.mdc` | stub велит Read §1 на verify / explain / handoff / pause-wait; страховка обрезки скилла тоже шлёт в full §1 | 49,7 КБ / 221 строка |
| `opsx-output-style.md` | stub цитирует §5.2 и «строку закрытия»; full цитирует §5.1, §5.1a, §5.2, §2.6 | 139,8 КБ / 807 строк; «только раздел» на практике не спасает, если Read без offset |
| `chat-lexicon.md` | stub §7, `AGENTS.md:3`, `gate-dispatcher.mdc:44` | 13,9 КБ |
| `model-adaptation.mdc` + `model-grok4.mdc` | `AGENTS.md:3` «Рекомендуемый чат — Grok 4»; `session-discipline.mdc:13` ставит профиль в precedence | 6,5 + 2,1 КБ |
| `model-selection.mdc` + `tool-name-guard.mdc` | любой `Task`; `AGENTS.md:18`, `gate-dispatcher.mdc:43`, `1c-agent-delegation.mdc:9` | 52,1 + 13,4 КБ |
| `command-skill-gate.mdc` | обрезка `SKILL.md`; порог в самом гейте «обычно > 80 КБ» | 5,1 КБ; дальше ещё templates |
| Скилл команды (FIRST AND ONLY) | первый ход команды | verify **149,7 КБ**, apply **127,1 КБ** — оба выше порога обрезки |

Итого обычный ход `/opsx:verify` или `/opsx:apply` легко уходит за **200 КБ** протокольного текста до артефактов заявки. Диета 34 КБ считает только инъекцию.

Три свойства мешают видеть kit как целое:

1. **Один протокол записан трижды** (always-on копия, «тело гейта» с `alwaysApply: false`, команда/скилл) и местами **расходится**.
2. **История миграций осталась в runtime:** `Ultra-Lite`, `legacy`, «бывшие шаги сильнейшей модели», «как сейчас», «историческое имя self-check-5», указатель `AGENTS.md` → `agents-CHANGELOG.md`.
3. **Always-on stub перестал быть stub:** в `chat-output-budget.mdc` живут исключения сдачи среза, финального теста, серии и повторной приёмки — это протокол apply, не бюджет каждого хода.

`agents-CHANGELOG.md` из скиллов **не** зовётся. В постоянный контекст он попадает только через always-on индекс `AGENTS.md:18`. Сам журнал в каждый ход Cursor не инжектит; указатель в `AGENTS.md` делает его кандидатом на Read.

`README.md` в always-on не входит и в проект 1С не копируется (`README.md:7`, `AGENTS.md:5`). Для runtime-хода он почти не участвует. Мусор постоянного контекста сидит в правилах и в `AGENTS.md`.

## Always-on inventory (file, lines, why always loaded)

### Инъекция Cursor (каждый ход)

| Файл | Строк | Байт | Почему всегда в контексте |
|---|---:|---:|---|
| `.cursor/rules/session-discipline.mdc` | 71 | 8054 | `alwaysApply: true`, priority 180. Протокол команды, persistence, context-strategy, free-text → explore, anti-patterns. |
| `.cursor/rules/gate-dispatcher.mdc` | 47 | 3594 | `alwaysApply: true`, priority 150. Карта on-demand гейтов. Сам велит **не** читать три тела сессии. |
| `.cursor/rules/1c-agent-delegation.mdc` | 38 | 5226 | `alwaysApply: true`, priority 999. Диспетчер 1С, apply-gate, таблица агентов, якоря ревью. |
| `.cursor/rules/chat-output-budget.mdc` | 37 | 5234 | `alwaysApply: true`. Заявлен как runtime-stub; внутри лимиты, исключения сдачи, HALT, канон лимита. |
| `AGENTS.md` | 23 | 3381 | Корневой индекс; Cursor кладёт его в always-on блок вместе с правилами. Копируется в проект 1С (`README.md:11–12`). |

Сумма: **25 489 байт**. Других `alwaysApply: true` в `.cursor/rules/` нет (проверены все 42 `.mdc`).

### Не alwaysApply, но практически каждый ход

| Файл | Строк | Байт | Кто заставляет читать |
|---|---:|---:|---|
| `.cursor/rules/chat-output-budget-full.mdc` | 221 | 49681 | Stub `:8` — Read §1 на verify / explain / handoff / pause-wait. Stub `:12`, `:14`, `:22`, `:30` ссылается на full §2 / §1c / §5a. `session-discipline.mdc:24` — формат вывода = full §1. |
| `.cursor/docs/opsx-output-style.md` | 807 | 139783 | Stub `:14`, `:18` — §5.2 и строка закрытия. Full таблица §1 и §1e–§1h. `AGENTS.md:17`. Stub `:36` говорит «только процитированный раздел»; цитат уже несколько, файл 140 КБ. |
| `.cursor/docs/chat-lexicon.md` | 98 | 13888 | Stub `:30` «Словарь — lexicon Слой 1». `AGENTS.md:3`. `gate-dispatcher.mdc:44`. Full `:208` при этом говорит «не на каждое сообщение». |
| `.cursor/rules/model-adaptation.mdc` | 70 | 6497 | `AGENTS.md:17` «Профили чата → model-adaptation + model-*.mdc». Description файла: грузить, когда оркестратор выбирает тон. |
| `.cursor/rules/model-grok4.mdc` | 29 | 2062 | Тот же указатель + рекомендуемый чат Grok 4 (`AGENTS.md:3`, `model-selection.mdc:16`). |
| `.cursor/rules/model-selection.mdc` | 253 | 52117 | Любой `Task`. `AGENTS.md:3` и `:18`. `gate-dispatcher.mdc:43`. `session-discipline.mdc:32` «справочник токенов — model-selection». |
| `.cursor/rules/tool-name-guard.mdc` | 93 | 13401 | `1c-agent-delegation.mdc:9` «Task — tool-name-guard»; `AGENTS.md:18`. |
| `.cursor/rules/command-skill-gate.mdc` | 47 | 5113 | `session-discipline.mdc:24` при обрезке SKILL. `gate-dispatcher.mdc:27` «детали обрезки — command-skill-gate». |
| `.cursor/rules/sdd-workflow.mdc` | 89 | 12075 | `AGENTS.md:9`. `1c-agent-delegation.mdc:11` и `command-skill-gate.mdc:13,22` ссылаются на «Принципы». |
| `.cursor/rules/1c-halt-triggers.mdc` | 90 | 7550 | `1c-agent-delegation.mdc:9` при правке `.bsl` или делегировании. Плюс `globs: **/*.bsl` — в проекте 1С часто подхватывается сам. |

### Тела, которые always-on велит не читать

| Файл | alwaysApply | Строк | Статус |
|---|---|---:|---|
| `.cursor/rules/command-session-persistence.mdc` | false | 57 | `gate-dispatcher.mdc:34` и `session-discipline.mdc:9`: не читать, тело уже в session-discipline. Файл жив, текст **богаче** always-on копии. |
| `.cursor/rules/context-strategy-gate.mdc` | false | 32 | То же. Почти дословный дубль `session-discipline.mdc:45–51`. |
| `.cursor/rules/command-skill-gate.mdc` | false | 47 | Диспетчер говорит не читать; session-discipline **велит** читать при обрезке. Противоречие внутри always-on. |

Cursor эти три файла сам не инжектит (`alwaysApply: false`, glob нет). Они попадают в ход только если оркестратор всё же сделает Read — а указатели в always-on как раз называют пути. Для `command-skill-gate` Read прямо предписан при обрезке.

### Glob-автозагрузка (не alwaysApply, в проекте 1С частая)

| Файл | glob |
|---|---|
| `1c-halt-triggers.mdc` | `**/*.bsl` |
| `1c-coding-standards.mdc` | `**/*.bsl` (поля `alwaysApply` нет) |
| `1c-metadata-validation.mdc` | `**/*.bsl` |
| `1c-xml-write-guard.mdc` | `src/**/*.xml` |

В репозитории kit без выгрузки 1С эти glob могут молчать. В целевом проекте 1С они добавляют ещё один постоянный слой поверх always-on. `1c-halt-triggers.mdc:10` сам пишет «не полагаться на glob» и всё равно оставляет glob.

### Вне постоянного контекста, но в scope осмотра

| Файл | Строк | Байт | Роль |
|---|---:|---:|---|
| `README.md` | 72 | 5332 | Устройство репо kit. В проект 1С не копируется. Changelog/runtime-протокол почти не несёт. |
| `.cursor/docs/agents-CHANGELOG.md` | 182 | 20570 | Журнал агентов 1.0–4.14. Указатель только из `AGENTS.md:18`. Скиллы не ссылаются. |

## Changelog and history in constant context

### 1. Указатель на журнал из always-on индекса

`AGENTS.md:18`: «Журнал → `.cursor/docs/agents-CHANGELOG.md`».

Это единственная runtime-ссылка на журнал среди правил, `AGENTS.md` и скиллов (поиск `agents-CHANGELOG` по `.cursor/skills` пуст; по `.cursor/rules` пуст). Индекс копируется в проект 1С, поэтому указатель едет в рабочий always-on.

Сам журнал (`agents-CHANGELOG.md:1–3`) честно пишет: записи — история версий, SSOT моделей — `model-selection.mdc`. Для человека-сопровождающего это нормальный CHANGELOG. Для оркестратора, который открыл файл по указателю из always-on, внутри лежит снятая маршрутизация:

- 4.14 / 4.13 — роль `onec-scenario-map-designer` снята, перед этим добавлена (`:5–18`);
- 4.8 — `/opsx:intake`, `/opsx:debug` (`:69`);
- 4.7 / 4.6 — `/opsx:ff`, `/opsx:continue`, slim-down команд (`:72–87`);
- 4.5–4.3 — три смены политики моделей за один день 2026-05-12 (`:91–110`);
- 4.0 — снятые `onec-form-generator`, `onec-test-generator` и др. (`:129–135`).

Чеклист поставки сам исключает «исторические CHANGELOG» из grep-scrub входа intake/debug (`delivery-integrity.md:18`). Журнал оставлен как музей. Указатель из `AGENTS.md` делает музей соседней комнатой always-on.

### 2. Имена версий протокола в always-on

`session-discipline.mdc:43`:

> `/opsx:explore` Ultra-Lite: якорь **Вопрос** / `user-goal` в чате (промпты агентов). Bootstrap-строка explore — **только при пустом вводе**.

`Ultra-Lite` — ярлык поставки, не имя поведения. Тот же ярлык стоит в заголовке скилла (`openspec-explore/SKILL.md:11`) и в журнале (`agents-CHANGELOG.md:34`, `:67` «explore Ultra-Lite v3»). Always-on тащит имя релиза в каждый ход, включая ходы вне explore.

Рядом в той же always-on строке — case-specific правило bootstrap. Это протокол одной команды внутри файла, который действует на любом ходе.

### 3. Мета-инструкции «не копировать / не читать / тело уже здесь»

Это следы прошлых дублей. Они занимают always-on и не задают поведение продукта:

| Место | Текст |
|---|---|
| `session-discipline.mdc:9` | «тела трёх гейтов сессии уже здесь — **Read диспетчера не требуется**» |
| `session-discipline.mdc:24` | список шаблонов брать из `command-skill-gate`, «не из урезанного перечня в этом файле»; «Карточки agent-only в чат не копировать» |
| `session-discipline.mdc:39` | «Таблицу ролей сюда не копировать» |
| `gate-dispatcher.mdc:27` | «тело в session-discipline — **Read не требуется**; детали обрезки — command-skill-gate» |
| `gate-dispatcher.mdc:34` | три гейта сессии **не** читать |
| `gate-dispatcher.mdc:35` | «Не дублировать тела гейтов в чат» |
| `chat-output-budget.mdc:36` | оркестратор читает только процитированный раздел `opsx-output-style.md` |
| `1c-agent-delegation.mdc:33` | `1c-utility-agents.mdc` и sidecar «этот MUST **не** содержат и якорь не заменяют» |
| `1c-agent-delegation.mdc:35` | «в kit файла нет, блок опускается» про `openspec/project.md` |
| `model-selection.mdc:30` | «Текст канона не менять и **не цитировать** здесь повторно» |
| `tool-name-guard.mdc:24` | «Не копировать токены и классификацию сбоев в этот чеклист» |
| `opsx-output-style.md:387,411` | «Другие файлы на него ссылаются и свою копию не держат» / «свою копию не держат» |

Формулировка `session-discipline.mdc:9` ещё и двусмысленна: «Read **диспетчера** не требуется». Диспетчер в kit — `gate-dispatcher.mdc`, он always-on и уже в контексте. Имелись в виду три тела гейтов. Читатель always-on получает ложный запрет.

### 4. История внутри часто читаемых тел

**`model-selection.mdc` (52 КБ, любой Task):**

- `:16` — «На этой сборке это `grok-4.7-xhigh`» — снимок пикера, не правило семейства.
- `:32` — «Явный `-noapi` включает режим **как сейчас**».
- `:95`, `:112`, `:147`, `:180`, `:201–202` — «**Бывшие** шаги сильнейшей модели»: миграция с Fable на Opus 5 описана через прошлое имя шага, не через текущее назначение.
- `:83`, `:95`, `:163`, `:170`, `:191`, `:200–203`, `:216`, `:238` — запрет Fable повторён как шрам после смены сильнейшей модели.
- `:90` — ячейка ревьюера: одна строка таблицы на тысячи знаков (3.1 Pro → Hydrogen → Neon, порог 500 строк, baseline HEAD). Это runtime-кейс, не история; для бюджета хода это главный груз файла.

**`chat-output-budget-full.mdc`:**

- `:46` — «**Прежние** исключения карты, основных тестов, сводки и повтора открытой приёмки той же сдачей остаются.»
- Таблица §1 (`:26–39`) — лимит каждого сценария раздут исключениями apply/серии/финального теста. Full перестал быть «таблицей лимитов».

**`chat-lexicon.md`:**

- `:53` — `` `artifact_mode` | legacy; в новых change — `form_mode` ``.
- `:97` — `Last updated: 2026-08-20`.

**`opsx-output-style.md`:**

- `:685`, `:711` — «Историческое имя „self-check-5“ сохраняется ради существующих ссылок в скиллах». Скиллы (`openspec-new-change/SKILL.md:19`, `openspec-knowledge-add/SKILL.md:413`, `openspec-bulk-archive-change/SKILL.md:18`) до сих пор зовут `self-check-5`. Runtime оркестратора по замыслу файла — stub §1b, но цитата §5.2 из stub тянет этот документ в ход.
- `:704` — «Вне сдачи пункт ведёт себя как сейчас.»

**`command-session-persistence.mdc:47`** (не always-on, но дубль persistence): «legacy `temp/explore-summary-*.md`». Always-on копия (`session-discipline.mdc:69`) это уже вычистила — тела разъехались.

**`sdd-workflow.mdc:42,59,67`** — `legacy-формат`, `Legacy mode`, `--force-legacy`. Файл on-demand, но `AGENTS.md:9` и якорь «Принципы» из always-on делают его частым чтением. Абзац `:79` («Фраза требует работу… Класс одной правки в текст правила не входит; отдельную ветку „процедура названа и удаляется фрагмент“ не заводить») — норма, записанная языком одного разбора, на которую ссылается always-on `1c-agent-delegation.mdc:11`.

**`command-skill-gate.mdc:38–39` секция WHY** — рассказ, почему модель батчит Read. Для runtime достаточно TRIGGER/ACTION.

### 5. Что из истории уже не в always-on (для границы scope)

Скиллы verify/apply/new/archive плотно держат `legacy` (`S<N>.T<M>`, `artifact_mode`, `--force-legacy`, старые verify_mode). Это совместимость артефактов, не changelog kit. В этот отчёт они входят только как доказательство: история срезов и Mode Gate живёт в скиллах первого хода, а always-on добавляет к ней свои ярлыки (`Ultra-Lite`) и указатель на журнал агентов.

`README.md` истории протокола не несёт.

## Duplication map

### Карта «один протокол — несколько домов»

| Протокол | Always-on копия | Второе тело (файл жив) | Третий дом | Расхождение |
|---|---|---|---|---|
| Первый Read `SKILL.md` | `session-discipline.mdc:13,19–24` | `command-skill-gate.mdc:11–36` | каждая команда `.cursor/commands/*.md` («Первое действие: прочитать SKILL») | Формат вывода: session-discipline → **full §1**; command-skill-gate `:36` → **stub**. Persistence follow-up: skill-gate ссылается на `sdd-workflow` «Принципы»; session-discipline эту ссылку не держит. |
| Persistence на каждом ходе | `session-discipline.mdc:28–41` | `command-session-persistence.mdc:15–53` | — | Always-on короче: нет `legacy explore-summary`, нет `openspec status --json`, «проверка решения» вместо «Design Gate» (`session-discipline.mdc:68` vs `command-session-persistence.mdc:45`). WHY-история осталась только во втором теле. |
| Context-strategy | `session-discipline.mdc:45–51` | `context-strategy-gate.mdc:9–28` | `AGENTS.md:19` → skill | Почти дословно. Диспетчер `:27` говорит «тело в session-discipline». |
| Бюджет чата | stub `chat-output-budget.mdc` целиком | `chat-output-budget-full.mdc` | `opsx-output-style.md` §2.6 / §5; шаблоны verify/apply | Stub уже содержит лимиты, стек первой строки, канон, HALT-детектор, исключения сдачи. Full повторяет канон (`:178`), verify-фон (`:180–186`), HALT (`:204–206`), self-check из 10 пунктов (`:97–110`) против 4 пунктов stub (`:34`). Full `:91` говорит: opsx-output-style на каждое сообщение не читать. Stub `:14` цитирует §5.2 трижды в одном абзаце. |
| HALT-жаргон | stub `:30` детектор | full `:204–206` тот же детектор | `chat-lexicon.md:35` полный список | Три копии детектора. Stub велит словарь lexicon; full `:208` — читать lexicon при сомнении. |
| Канон «Платные модели недоступны…» | stub `:22` | full `:178` | `model-selection.mdc:30` (без цитаты фразы) | Фраза живёт в stub и full. Режим API ещё раз автоматом в `session-discipline.mdc:32–39`. |
| Режим API / без API | `session-discipline.mdc:32–39` | `model-selection.mdc:18–78` | `tool-name-guard.mdc:24` | Три слоя одного автомата. Always-on держит краткий автомат **и** отсылку к справочнику. |
| Apply-gate / BSL | `1c-agent-delegation.mdc:11–17` | `1c-halt-triggers.mdc` | `sdd-workflow.mdc:76` | Always-on уже содержит запрет правки `.bsl`, apply-gate, порог обследования. Затем `:9` велит Read halt-triggers. Halt сам имеет glob `**/*.bsl`. |
| Запрет built-in Explore для 1С | `1c-agent-delegation.mdc:17,35` | `tool-name-guard.mdc:23` | `session-discipline.mdc:51,63` | Порог «0 чтений `.bsl`» vs «иначе до агента допустимо ≤3 точечных» в одной фразе `1c-agent-delegation.mdc:17`. |
| Таблица моделей | запрет копии: `session-discipline.mdc:39`, `model-selection.mdc:235` | SSOT `model-selection.mdc:85–93` | **`AGENTS.md:3`**: «ревьюер Gemini, упрощение Composer» | Always-on индекс копирует кусок таблицы ролей без оговорки «синхронизировать с model-selection». Имена без слагов (`gemini-3.1-pro`, `composer-2.5-fast`) и без запасного Hydrogen. |
| Визуальное объяснение | `1c-agent-delegation.mdc:29` | `gate-dispatcher.mdc:28` | skill `visual-explanation` | Два always-on файла описывают один триггер. |
| SSOT-указатели | `AGENTS.md:16–22` карта SSOT | `gate-dispatcher.mdc:41–46` свой SSOT | шапки always-on правил | Две always-on карты «куда смотреть». |
| Якорь равенства сверки | `1c-agent-delegation.mdc:11` | `1c-halt-triggers.mdc:16` | `sdd-workflow.mdc:79` | Always-on цитирует непрозрачный абзац Принципов; halt повторяет ту же отсылку. |

### Always-on против самого себя

1. **Читать или не читать `command-skill-gate`.**  
   `session-discipline.mdc:9`: тела уже здесь, Read не требуется.  
   `session-discipline.mdc:24`: при обрезке список шаблонов брать из `command-skill-gate`.  
   `gate-dispatcher.mdc:34`: `command-skill-gate` не читать.  
   `gate-dispatcher.mdc:27`: детали обрезки — всё же `command-skill-gate`.

2. **Stub или full как runtime.**  
   Stub `:8`: «Runtime: этот stub» и тут же «Read full §1».  
   Full `:8`: «Runtime — stub».  
   Full `:91`: runtime-контракт сообщения — **этот** документ (full).  
   Full `:216`: runtime-контракт — full §1 + §1b.  
   Три разных ответа на вопрос «какой файл исполнять перед отправкой в чат».

3. **FIRST AND ONLY против остальных always-on Read.**  
   `session-discipline.mdc:19`: первый батч — только Read скилла.  
   Тот же файл `:13` ставит следом write-guard, бюджет, профиль.  
   `chat-output-budget.mdc:8` велит Read full.  
   `gate-dispatcher.mdc:34` велит Read гейта до действия.  
   На первом ходе команды эти Read формально отложены; на практике модель видит все always-on «Read X» сразу после скилла, часто в том же ходе.

4. **Порог обрезки vs размер скиллов первого хода.**  
   `command-skill-gate.mdc:28`: обрезка обычно при SKILL > 80 КБ.  
   `openspec-verify-change/SKILL.md` = 149 735 байт.  
   `openspec-apply-change/SKILL.md` = 127 110 байт.  
   `openspec-new-change/SKILL.md` = 79 421 байт — на границе.  
   Для двух главных команд страховка обрезки — штатный путь, не редкий. Значит `command-skill-gate` на verify/apply читается почти всегда, вопреки `gate-dispatcher.mdc:34`.

5. **«Тонкий AGENTS» vs содержимое.**  
   `delivery-integrity.md:14`: тонкий AGENTS, без Decision tree. Дерева нет. Зато индекс копирует модели (`:3`), зовёт журнал (`:18`) и держит карту из ~30 путей (`:16–22`), часть которых дублирует `gate-dispatcher`.

### Тела «не читать» всё ещё загружаются?

| Файл | Инъекция Cursor | Предписанный Read | Итог |
|---|---|---|---|
| `command-session-persistence.mdc` | нет | always-on говорит не читать | В обычном ходе не грузится. Риск: модель видит имя в `gate-dispatcher.mdc:34` и открывает «на всякий случай». Текст уже разошёлся с always-on. |
| `context-strategy-gate.mdc` | нет | не читать | То же. Дубль почти полный, вред меньше. |
| `command-skill-gate.mdc` | нет | не читать **кроме** обрезки | На verify/apply обрезка вероятна → файл грузится. Шапка session-discipline про «не требуется» этому противоречит. |

Имеет смысл считать эти три файла **мёртвым вторым SSOT**: Cursor их не кормит, always-on кормит копию, файлы продолжают жить и дрейфовать.

## Reactive bans and positive restatements

Ниже — запреты и исключения в always-on / принудительно читаемом контексте, которые выглядят как ответ на один сбой. Для каждого — конструктивная формулировка (что должно происходить), без нового слоя исключений.

### Always-on

| Якорь | Как записано сейчас | Откуда пахнет инцидентом | Конструктивная норма |
|---|---|---|---|
| `session-discipline.mdc:19` | FIRST AND ONLY tool call; список запрещённых инструментов | Модель батчила Read скилла с файлами пользователя (`command-skill-gate.mdc:38–39`) | На входе команды сначала получить полный протокол скилла; данные задачи читать после Entry Protocol. |
| `session-discipline.mdc:43` | Ultra-Lite; bootstrap только при пустом вводе | Релиз explore + пустой вызов команды | Explore начинается с брифа; пустой вызов просит тему; якорь вопроса живёт в чате до конца разбора. |
| `session-discipline.mdc:63` | explore + «обследуй» → не Grep `.bsl` самому | Оркестратор сам читал модули | Обследование `src/**` / `.bsl` делает `onec-code-explorer`. |
| `chat-output-budget.mdc:14` | Длинный абзац исключений: серия, повтор приёмки, сводка финала, короткая сдача между срезами | Каждый новый вид сдачи apply добавляли в stub | Лимит финала — одна строка. Состав карточки сдачи задаёт шаблон apply; stub называет только класс сообщения. |
| `chat-output-budget.mdc:16` | Без «Понял» / «Сейчас сделаю» | Модель подтверждала вместо брифа | Сложный запрос начинается с брифа; простой read-only — сразу с результата. |
| `chat-output-budget.mdc:18` | Своя формулировка фразы места запрещена | Оркестратор пересказывал место среза | Первая строка паузы/сдачи — каноническая фраза места из шаблона apply. |
| `chat-output-budget.mdc:22` | Фон verify без карточки ≠ «учтено / действий нет» | Платформа писала «no further action» после фонового design-challenge (`chat-output-budget-full.mdc:186`) | Пока в этом запуске verify нет финальной карточки с следующим шагом, ход уведомления закрывает verify карточкой. |
| `chat-output-budget.mdc:26` | «Список глаголов не пополнять»; английский каркас — провал | Progress уходил на английский | Progress `/opsx:*` — одна короткая русская строка. |
| `chat-output-budget.mdc:22` | Канон лимита — первая строка этого хода, не ждать финала | Канон откладывали до конца verify | Липкий сбой модели объявляется первой строкой того же хода. |
| `1c-agent-delegation.mdc:11` | Равенство, уже записанное сверкой, второй раз не судится; отсылка к непрозрачным Принципам | Повторная сверка той же правки | Повторная проверка того же записанного факта не открывается; смысл пометки ревьюер оценивает отдельно. Текст нормы — в одном SSOT, always-on только роль. |
| `1c-agent-delegation.mdc:17` | Две неудачи на ясной постановке → третьего делегирования нет | Бесконечный retry explorer | После двух неуспешных обследований при ясной постановке — стоп и вопрос человеку. |
| `1c-agent-delegation.mdc:17` | Порог 0 чтений `.bsl`; «иначе» ≤3 точечных | Смешали два режима в одной фразе | Для 1С-кода оркестратор модули не читает. Точечные чтения допустимы только вне `src/**` / `.bsl` / XML метаданных, в пределах context-strategy. |
| `1c-agent-delegation.mdc:29` | Сборщик манифеста не вызывается | Сняли `onec-scenario-map-designer` (журнал 4.14) | Данные панели визуального объяснения собирает и пишет оркестратор сессии. |
| `1c-agent-delegation.mdc:31` | Weak / design-prescribed / agreement-override → не авто-fix, не авто-waive, не AskQuestion в apply | Автопочинка вкусовых замечаний на apply | На apply чинятся только функциональные MUST_FIX без этих меток. Остальное — строка в `reports/quality-traces.md` до `/review`. |
| `1c-agent-delegation.mdc:33` | Не закрывать apply/review без simplifier или явного waive; utility/sidecar якорь не заменяют | Закрывали ревью без упрощения поверхности | Полное ревью нового/переписанного модуля с REFACTOR поверхности закрывается после simplifier или явного отказа пользователя. |
| `1c-agent-delegation.mdc:35` | Не запускать субагента «проверить оркестратора» | Модель делегировала самопроверку | Предписанные проверки протокола выполняются; самопридуманная проверка оркестратора не делегируется. |
| `1c-agent-delegation.mdc:35` | В kit `project.md` нет, блок путей опускается | Writer HALTил без project.md в репо kit (`agents-CHANGELOG.md:29`) | Пути конфигурации берутся из `openspec/project.md`, если файл есть; иначе блок путей в промпт не кладётся. |
| `gate-dispatcher.mdc:29` | Спонтанная оценка часов; исключение — техпроект | Оценки ROI в чате | Часы называет только `/opsx:techproject`. |
| `AGENTS.md:3` | «ревьюер Gemini, упрощение Composer» | Попытка удержать модели в индексе | Индекс отсылает к `model-selection.mdc`. Имена моделей в always-on не дублируются. |

### Принудительно читаемые тела (коротко)

| Якорь | Суть | Конструктивная норма |
|---|---|---|
| `model-selection.mdc:90` | Ячейка ревьюера со всеми запасными слагами и порогом 500 | Таблица ролей: роль → правило выбора. Запасные слаги и порог — отдельные короткие пункты, не одна ячейка. |
| `model-selection.mdc:176` | «Трёхступенчатую цепочку 3.1 Pro → Hydrogen → модель чата не заводить» | Цепочка reviewer: выбранная цель → при сбое вызов без `model=`. Запас выбирается до вызова. |
| `model-selection.mdc:191,200` | Просьба «на Fable» всё равно даёт Opus 5; строки «Разбор постановки (Fable)» нет | Явная просьба о сильной модели на разборе постановки → текущая сильнейшая модель шага по таблице. Имя семейства в чат не выводится. |
| `model-selection.mdc:32` | `-noapi` включает режим «как сейчас» | `-noapi` / `--noapi` включает режим «без API» до `-api` или нового чата. |
| `chat-output-budget-full.mdc:46–49` | Наслоение «прежние исключения остаются» | Один список исключений из лимита, без истории прошлых исключений. |
| `opsx-output-style.md:428` | «Это не фраза „напечатать карточку рядом с формой“» | Сдача среза — одно сообщение: текст и номера выбора. |
| `sdd-workflow.mdc:79` | Норма трёх фактов языком одного класса правки | Повторная фраза допустима, только если называет ещё не записанный факт. Always-on на этот абзац не ссылается сырьём. |

## What should leave constant context

Цель: always-on отвечает на вопросы «какая команда / можно ли писать код / как говорить с человеком / кого звать». Остальное — по триггеру.

### Убрать из always-on (инъекция)

1. **`AGENTS.md:18` указатель на `agents-CHANGELOG.md`.** Журнал — документ сопровождения kit, не runtime. В `delivery-integrity` CHANGELOG уже исключён из scrub; из индекса проекта 1С его тоже стоит убрать.
2. **`AGENTS.md:3` имена Gemini / Composer и рекомендация чата как загрузчик профилей.** Оставить одну отсылку: модели субагентов — `model-selection.mdc`; профиль чата — `model-adaptation.mdc` по self-knowledge.
3. **`session-discipline.mdc:43` ярлык Ultra-Lite и bootstrap explore.** Протокол explore живёт в скилле explore.
4. **`session-discipline.mdc:9,24,39` мета-запреты копирования.** Оставить рабочие ссылки; фразы «не копировать» / «Read диспетчера не требуется» снять после того, как вторые тела либо удалены, либо объявлены единственным домом.
5. **Таблица anti-patterns `session-discipline.mdc:61–70`.** Это выжимка persistence; полный список уже в `command-session-persistence.mdc`. В always-on достаточно: команда держит протокол на каждом ходе; нарушение → стоп.
6. **`chat-output-budget.mdc:14` исключения сдачи, серии, финального теста, повторной приёмки.** Это apply/handoff. Stub оставляет: лимит сценария → full §1; одна строка финала; ссылка «состав сдачи — шаблон apply / §5.2».
7. **`chat-output-budget.mdc:18` запрет своей формулировки фразы места.** Достаточно: первая строка паузы — фраза места из шаблона.
8. **`1c-agent-delegation.mdc:31–33` якоря apply-reviewer и поверхности.** Место — `/opsx:apply` и `/review`, плюс halt-triggers. Always-on: writer → reviewer; apply только в apply.
9. **`1c-agent-delegation.mdc:11` сырая отсылка к абзацу Принципов.** Либо короткая роль, либо чтение halt, где пол уже записан (`1c-halt-triggers.mdc:16`).
10. **`1c-agent-delegation.mdc:29` абзац визуального объяснения.** Триггер уже есть в `gate-dispatcher.mdc:28`.
11. **Дубль карты SSOT.** Либо `AGENTS.md` как человеческий индекс, либо `gate-dispatcher` как машинная карта. Сейчас оба always-on.

### Оставить always-on (минимум)

- Какая команда активна; на первом ходе сначала скилл; persistence.
- Оркестратор не пишет `.bsl` / сырой XML; код только через apply (кроме явно названных исключений halt — по Read halt).
- 1С-код обследует explorer.
- Чат: роль заказчика, один следующий шаг, HALT-детектор из короткого списка, канон лимита.
- Карта «триггер → файл гейта» без тел.

### Сделать действительно on-demand

| Файл | Читать когда |
|---|---|
| `chat-output-budget-full.mdc` | Нужен лимит конкретного сценария или self-check из 10 пунктов. Не «каждый verify», если stub снова станет stub. |
| `opsx-output-style.md` | Сборка сдачи/handoff/брифа, с offset на §5.2 / §5.1. Не целиком. |
| `chat-lexicon.md` | Сомнение после детектора или правка шаблона. Сейчас stub и AGENTS толкают словарь в каждый ход. |
| `model-selection.mdc` | Перед `Task` с выбором модели или при разборе сбоя. Не как always-on через AGENTS. |
| `model-grok4.mdc` / `model-adaptation.mdc` | Выбор тона / MAY профиля, не каждый ход. |
| `command-skill-gate.mdc` | Только обрезка SKILL. Для этого verify/apply скиллы нужно ужать ниже порога **или** вынести шаблоны так, чтобы обрезка не была штатной. |
| `sdd-workflow.mdc` § Принципы | По ссылке из halt/apply, не из always-on делегирования. |
| `agents-CHANGELOG.md` | Сопровождение kit, version-cut. |

### Судьба вторых тел

- `command-session-persistence.mdc` и `context-strategy-gate.mdc`: либо единственный дом (always-on оставляет одну строку-триггер), либо удалить после сверки, что always-on копия полная. Сейчас копия **неполная**, файлы **запрещены к чтению** — худшая из трёх схем.
- `command-skill-gate.mdc`: оставить как дом страховки обрезки; убрать запрет чтения из диспетчера; выровнять указатель формата вывода (сейчас stub vs full).

### Не always-on, но раздувает первый ход команды

- `openspec-verify-change/SKILL.md` 150 КБ и `openspec-apply-change/SKILL.md` 127 КБ при FIRST AND ONLY. Это главный практический удар по контексту после always-on. Шаблоны уже вынесены; скилл всё равно выше порога обрезки.

### Метрика поставки

`delivery-integrity.md:13` считает только alwaysApply + `AGENTS.md`. Имеет смысл второй потолок: always-on + обязательные Read типового хода (скилл команды, full бюджета если stub на него ссылается, model-selection на Task). Иначе диета 4.12 выглядит выполненной при раздутом ходе.

## Severity ranking

Шкала: **S1** ломает целостность или каждый ход; **S2** раздувает типовой ход / даёт дрейф; **S3** локальный мусор; **S4** косметика.

| Ранг | Находка | Якоря | Почему такой ранг |
|---|---|---|---|
| S1 | Stub бюджета не stub: исключения apply/серии/финала в always-on + обязательный Read full §1 | `chat-output-budget.mdc:8,14,36`; `chat-output-budget-full.mdc:8,91,216` | Каждый ход несёт протокол сдачи; runtime назван тремя разными файлами. |
| S1 | Скиллы verify/apply выше порога обрезки при FIRST AND ONLY | `command-skill-gate.mdc:28`; verify 149 735 B; apply 127 110 B; `session-discipline.mdc:19,24` | Первый ход двух главных команд штатно обрезает протокол и дочитывает гейт + templates. |
| S1 | Три дома протокола сессии + запрет читать два из них при неполной always-on копии | `session-discipline.mdc:9,28–51,61–70`; `gate-dispatcher.mdc:27,34`; `command-session-persistence.mdc:45–47`; `command-skill-gate.mdc:36` | Оркестратор не знает, какой текст исполнять; тела дрейфуют. |
| S1 | Always-on индекс зовёт журнал агентов и копирует модели | `AGENTS.md:3,18` | В проект 1С едет указатель на музей маршрутизации и обломок таблицы ролей. |
| S2 | `model-selection.mdc` 52 КБ с «бывшими шагами», Fable-запретами, ячейкой ревьюера | `model-selection.mdc:16,32,90,95,112,180` | Любой Task грузит историю миграции моделей вместе с правилом. |
| S2 | `opsx-output-style.md` 140 КБ достижим из always-on stub | `chat-output-budget.mdc:14,18,36`; файл `:7` | «Только раздел» не защищает, если открывают файл целиком; §5.2 сам длиннее многих скиллов. |
| S2 | HALT и lexicon: stub требует словарь, full говорит не каждый ход, AGENTS и dispatcher снова зовут lexicon | stub `:30`; full `:208`; `AGENTS.md:3`; `gate-dispatcher.mdc:44` | Словарь 14 КБ становится почти постоянным. |
| S2 | Дубль HALT/канона/verify-фона в stub и full | stub `:22,30`; full `:178–186,204–206` | Две редакции одного runtime; правка одной забывает другую. |
| S2 | `1c-agent-delegation` always-on уже полный диспетчер 1С и всё равно велит Read halt + pipeline + tool-name-guard | `1c-agent-delegation.mdc:9–17` | Always-on не диспетчер, а сжатая копия on-demand тел. |
| S2 | Glob `**/*.bsl` на halt / standards / metadata-validation | frontmatter этих файлов | В проекте 1С постоянный слой помимо alwaysApply. |
| S2 | Непрозрачный абзац Принципов в runtime через always-on | `1c-agent-delegation.mdc:11`; `sdd-workflow.mdc:79` | Норма одного разбора стала законом каждого хода с делегированием. |
| S3 | `Ultra-Lite` в always-on | `session-discipline.mdc:43` | Ярлык релиза в каждом ходе. |
| S3 | Мета-фразы «не копировать / тело уже здесь / Read диспетчера» | `session-discipline.mdc:9,39`; `gate-dispatcher.mdc:34–35` | Шум и двусмысленность. |
| S3 | Реактивные якоря ревью и снятого картографа в always-on | `1c-agent-delegation.mdc:29,31,33` | Нужны на apply/review, не на explore/status. |
| S3 | `chat-lexicon.md:53` legacy `artifact_mode`; `:97` Last updated | lexicon | История Mode Gate в словаре чата. |
| S3 | `opsx-output-style.md:685,711` self-check-5 | плюс ссылки из скиллов | Историческое имя в документе, который stub всё равно цитирует. |
| S3 | Full `:46` «прежние исключения остаются» | `chat-output-budget-full.mdc:46` | Слои исключений вместо одного списка. |
| S4 | `README.md` | весь файл | Для always-on почти нейтрален. |
| S4 | Чеклист 34 КБ формально зелёный | `delivery-integrity.md:13`; сумма 24,9 КБ | Метрика скрывает S1–S2. |
| S4 | `agents-CHANGELOG.md` как музей | весь журнал | Сам по себе уместен; вреден указатель из always-on. |

### Что мешает видеть kit как целое (короткий ответ на user-goal)

Kit противоречит себе в точках входа: какой файл — runtime чата; читать ли `command-skill-gate`; где живёт persistence; копировать ли таблицу моделей. Мусор в артефактах постоянного контекста — не столько датированный CHANGELOG внутри alwaysApply (его почти нет), сколько **история заплат**: ярлыки релизов, «прежние исключения», «бывшие шаги», «как сейчас», запреты «не копировать», указатель на журнал, case-specific абзацы сдачи и ревью. Целое не собирается, потому что always-on слой одновременно диспетчер, сжатая копия on-demand тел и журнал инцидентов, а метрика диеты смотрит только на размер инъекции.

### Границы этого разбора

- Не оценивались скиллы целиком (отдельный проход по changelog внутри SKILL). Зафиксированы только размер verify/apply, ярлык Ultra-Lite в explore и ссылки `self-check-5`.
- Не проверялось, инжектит ли конкретная сборка Cursor `AGENTS.md` иначе, чем описано во вводных этой сессии: в правилах репозитория `AGENTS.md` назван индексом, который копируют в проект; в данной среде он входит в always-on блок.
- Glob-автозагрузка в kit-репо без `src/**` может не сработать; в целевом проекте 1С — сработает.
- База знаний пуста: опереться на прошлые verified-факты нельзя.
