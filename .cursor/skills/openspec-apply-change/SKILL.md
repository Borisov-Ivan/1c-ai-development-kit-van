---
name: openspec-apply-change
description: Implement tasks from an OpenSpec change. Use when the user wants to start implementing, continue implementation, or work through tasks.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: openspec
  version: "1.0"
  generatedBy: "1.1.1"
---

Implement tasks from an OpenSpec change.

**Input**: Optionally specify a change name. If omitted, check if it can be inferred from conversation context. If vague or ambiguous you MUST prompt for available changes.

**Steps**

1. **Select the change**

   If a name is provided, use it. Otherwise:
   - Infer from conversation context if the user mentioned a change
   - Auto-select if only one active change exists
   - If ambiguous, run `openspec list --json` to get available changes and use the **AskQuestion tool** to let the user select

   Имя change — в первом русском снимке статуса (не отдельным английским ping). Override: `/opsx:apply <other>`.

1b. **Parse флаги команды** (см. `.cursor/commands/opsx-apply.md`):

   | Флаг | Эффект в скилле |
   |------|-----------------|
   | *(нет флагов)* | default = **step-by-slice** от первого непринятого среза до конца |
   | `--slice S<N>` | выполнить **только** срез S<N>, без перехода к следующему (целевой фикс / повтор после rejection) |
   | `--since-slice S<N>` | начать со среза S<N>, пропуская предыдущие (в т.ч. не помеченные `[x]` — legacy / частично принятые) |
   | `--step-by-step` | пауза после **каждой задачи** вместо приёмки целого среза (отладка) |
   | `--batch` | синтаксис — `.cursor/commands/opsx-apply.md`. Исполнение — этот скилл. Формат конечной карточки — строка «Конечная карточка пакета» сводной таблицы slice-gate в `.cursor/rules/vertical-slices.mdc`; формулу не копировать. |

   Конфликт флагов (`--slice` + `--batch` и т.п.) — одно уточнение пользователю. Выбранный режим зафиксировать в TodoWrite-плане сессии.

2. **Check status to understand the schema and verify Metadata**
   ```bash
   openspec status --change "<name>" --json
   ```
   Parse the JSON to understand:
   - `schemaName`: The workflow being used (e.g., "spec-driven")
   - Which artifact contains the tasks (typically "tasks" for spec-driven, check status for others)

   **Metadata Prep (MANDATORY):** Before writing any code, check `proposal.md` for comment marker placeholders:
   - Read or Grep `openspec/changes/<name>/proposal.md` for `<developer>`, `<ФИО>`, «Уточнить до `/opsx:apply`» or «Уточнить».
   - If `developer` placeholder and `defaultDeveloper` empty — STOP, один вопрос в чат: только ФИО (Фамилия И.О.).
   - If `comment_suffix` placeholder or empty without `marker_style: minimal` — STOP, один вопрос: только **описание** для маркера (`comment_suffix`; можно пусто → `marker_style: minimal`).
   - Значение `developer: n/a` — плейсхолдер автора, не имя для маркера кода. Если `marker_scope` не пуст: взять `defaultDeveloper` из карточки проекта без вопроса; если пусто — один вопрос про ФИО **до** правки BSL. В маркер кода `n/a` не писать.
   - Не монолит «ФИО + domain_label» в одном сообщении.
   - Replace placeholders in `proposal.md`; mark F1 follow-up `[x]` if present.

3. **Get apply instructions**

   ```bash
   openspec instructions apply --change "<name>" --json
   ```

   This returns:
   - Context file paths (varies by schema - could be proposal/specs/design/tasks or spec/tests/implementation/docs)
   - Progress (total, complete, remaining)
   - Task list with status
   - Dynamic instruction based on current state

   **Handle states:**
   - If `state: "blocked"` (missing artifacts): show message, suggest `/opsx:new <name>` (resume)
   - If `state: "all_done"`: **не печатать финал в этой ветке.** Вычислить `marker_scope` тем же проходом, что на шаге 4 (Grep `tasks.md` и при необходимости `design.md` на пути `src/.../*.bsl`). Затем вести ход к карточке «Реализация завершена» шага 7 (вариант `final`) — она печатает ту же развилку, что шаг 6 блока «Manual acceptance shortcut».
   - Otherwise: proceed to implementation

4. **Read tasks + minimal context (lazy loading) + verify pre-flight**

   **Mandatory read:** tasks.md (navigation, progress, dependencies) + `openspec/project.md` (project-level constraints: allowed directories, editing rules).
   
   **Lazy reads (по необходимости):**
   - proposal.md — only on first run (for overview), skip on resume
   - design.md — only if current task references an architectural decision
   - specs/ — only when verifying acceptance criteria
   
   Writer subagents receive **paths** to design.md and specs/ in their prompt and read needed sections independently. This keeps orchestrator context lean.

   **Pre-flight: verify check & Metadata**

   Glob в change dir: `reports/verification-*.md`. Взять последний отчёт и прочитать `verify_mode` (`pre-apply` / `post-apply`): фаза в этом поле, не в имени файла.

   Хозяин входа — итог этого отчёта: поле `verdict` и `snapshot.open_decision_id` в шапке, строка «Следующий шаг» в теле. Отмена прошлого договора, открытая развилка и открытое указание заказчика входят в этот итог; отдельных проверок под них не заводить. Отрицательный итог внутреннего прогона на границе среза остаётся в шаге передачи, не здесь. Дата в имени отчёта не решает, новее ли дополнение постановки.

   - **Если отчёта нет** — в шаге сказано, что проверка не выполнялась. Отчёт архитектора, контроль среза и разбор постановки этот признак не закрывают и разрешением начинать не считаются. На карточке сдачи среза это предложение после ответов и отдельным выбором не становится. Вне этой карточки остаётся выбор: сначала проверить (`/opsx:verify <name>`) или продолжить задачи.
     - Проверить → остановить разработку и предложить `/opsx:verify <name>`.
     - Продолжить → задачи можно начать.

   - **Если отчёт есть** — сравнить суммы узлов обязательства со снимком (рецепт — `.cursor/skills/openspec-verify-change/templates/report-header.md`). Отметки `[x]` в `tasks.md` дополнением не считать: сырой `tasks.md` разошёлся, а `tasks.md#normalized` совпал. Сырые суммы выключателем этого сравнения не являются. `debug.md` целиком в сравнение узлов не входит.

     **Старый снимок без сумм узлов.** Отсутствие полей — промах кэша, не ошибка. Сырые суммы вход не переписывает.
     - Сырые суммы совпали — старт не блокировать. Дописать суммы узлов и отпечатки секций `## Extend` в снимок последнего отчёта без новой проверки. Дальше — как при совпавших узлах.
     - Сырые суммы разошлись — ветка вопроса ниже, со списком файлов, чья сумма разошлась. Записи дополнения в таком снимке шаг не задают.

     **Границу не провести.** Узел из снимка исчез, раздвоился или его заголовок не находится. Новый или удалённый файл требований и новая или удалённая задача — смена узла, не эта ветка. Один вопрос, меняет ли правка обещание, до запуска проверки. Задачи стоят до ответа, отчёт проверки не пишется. Человек видит текущий текст места, которое не ложится на узел; для старого снимка без сумм узлов — список файлов, чья сумма разошлась. Если в одной правке узел изменился и другой не находится, сначала вопрос. Известная смена узла ждёт и полным разбором не становится.
     - Ответ «меняет» — шаг `/opsx:extend <name>`. Постановку на входе не переписывать. Когда обещание уже стоит в узле, который проекция находит, следующая проверка берёт глубину этого узла по §1c проверки и пишет снимок. Повторного вопроса из-за той же неясной границы нет.
     - Ответ «не меняет» — записать в снимок последнего отчёта сырые суммы этих файлов и суммы узлов на момент ответа. Если итог отчёта разрешает старт — начать задачи. При тех же суммах на следующем входе вопрос не повторять.

     **Годная запись дополнения.** Секция `## Extend` задаёт шаг, только если её отпечатка нет в снимке и она объясняет текущую дельту узлов. Объясняет — в записи назван каждый изменившийся узел: файл и сам узел (сценарий, задача или раздел). Неназванный узел запись годной не делает. Целиком объяснённая дельта получает исход этой записи, посчитанный той же таблицей §1c, включая «проверка не требуется» для замены значения. Рядом видно, что проверка устарела. Запись не поднимает глубину выше класса проекции. Последняя секция в файле и дата заголовка запись годной не делают. В старом снимке без отпечатков записи шаг не задают.

     **Узел изменился**, граница ясна и годной записи нет — задачи не начинаются. Шаг ведёт на `/opsx:verify <name>` с глубиной этого узла по §1c проверки, а не на полный разбор из-за смены файла.

     **Узлы совпали.** Разработка продолжается только если итог её разрешает: `verdict` не запрещает старт и `snapshot.open_decision_id` пуст. Тогда задачи начинаются без новой проверки, даже если сырые суммы разошлись. Когда сырые суммы разошлись — одна строка: проверка в силе и имя файла, чей текст вне узлов изменился. Новая проверка не начинается. Когда сырые суммы совпали, эту строку не показывать. Запрет старта или открытая развилка — строка «Следующий шаг» из тела отчёта, задачи не начинать. Строку «проверка в силе» в этом случае не показывать.

   **Metadata (comment markers) check:**
   Прочитать `proposal.md` и `openspec/project.md` (секция «Разработчик по умолчанию»: `defaultDeveloper`, `cfMarkerPrefix`). Baseline запреты domain_label — `.cursor/docs/marker-canon.md` ⊕ project overlay.

   **Извлечение Metadata (dual-parser):** из секции `## Metadata (comment markers)`:
   - yaml-like: строки `developer:`, `comment_suffix:`, `marker_style:`
   - list: `- **developer:**`, `- **comment_suffix:**`, `- **marker_style:**`
   - `marker_style` default = `canonical` если не указан

   **domain_label validation** (на `comment_suffix` после trim):
   - Если match baseline запретам из `marker-canon.md` (и project overlay) → **STOP**, один вопрос: «перепишите domain_label для маркера» (как при плейсхолдере developer).
   - Пустой `comment_suffix` без `marker_style: minimal` → STOP с предложением заполнить или пометить mechanical.

   - Если `developer` пустой/плейсхолдер (`<ФИО>`, `<developer>`, «Уточнить») — взять `defaultDeveloper` из project.md; если и там пусто — один вопрос в чат: **только ФИО** (не смешивать с описанием).

   **marker_scope** (Grep `tasks.md` и `design.md` на пути `src/**/*.bsl`; перед сегментами нормализовать `\` → `/`):
   - только `/cfe/` (нет `/cf/` как сегмента каталога выгрузки) → **cfe**
   - только `/cf/` → **cf**
   - оба → **mixed** (writer получает оба шаблона + таблицу «путь → шаблон»)
   - нет путей → не определён (для развилки last-slice = как `cf`)
   - `openspec/project.md` **не** источник `marker_scope` (наличие корня cfe в карточке не делает kit-only ЗНИ `mixed`)

   - Если `developer: n/a` и `marker_scope` не пуст — сначала `defaultDeveloper` из карточки проекта без вопроса; если пусто — один вопрос про ФИО **до** правки BSL. В маркер кода `n/a` **не** писать.
   - Если `developer: n/a` и `marker_scope` пуст — маркеры не применяются; `n/a` в код не писать.

   Сформировать (date = текущая `dd.MM.yyyy`):
   - **cfe:** `open_marker` = `// +++ {developer} {date}` или `// +++ {developer} {date} {comment_suffix}`; `close_marker` = `// --- {developer}`
   - **cf:** `open_marker` = `// {cfMarkerPrefix} {comment_suffix} +++` (или однострочный `// {cfMarkerPrefix} {comment_suffix}` для целой процедуры); `close_marker` = `// {cfMarkerPrefix без двоеточия} ---`
   - **mixed:** передать оба набора + явная инструкция scope по пути файла из задачи

   Если секции Metadata нет — сначала ФИО (если нет `defaultDeveloper`), затем отдельный вопрос про **описание** (`comment_suffix`; можно пусто → `marker_style: minimal`); дописать Metadata в proposal.md. Не монолит «ФИО + domain_label».
   Передать маркеры в промпт `onec-code-writer` (см. §3a COMMENT MARKERS).

   **Размещение одной строки** (текст `open_marker` и `close_marker` не менять): вместе с маркерами передать критерий из `.cursor/docs/marker-canon.md` § MARKER-PLACEMENT-001. Одна оставшаяся строка кода вне строковой константы и без своего смыслового комментария несёт хвост, равный уже собранной открывающей пометке. Пара остаётся для нескольких соседних строк, новой процедуры, строки внутри строковой константы, строки со своим комментарием и строки внутри блока удаления. Соседние хвосты одного изменения сжимаются в пару.

   **Forms mode (per-form) — читать до Form.xml-задач:**
   - Секция proposal: целевое `## Forms mode`; readers также `## Forms & layouts mode` (legacy-заголовок).
   - Источник истины: скаляр `form_mode:` **или** map `forms:` (ключ метаданных → mode). Значения: `manual` | `assisted` | `bsl-only` | `n/a`.
   - Fallback: lone `artifact_mode` **только** если нет `form_mode` и нет `forms:` → одинаковый режим на весь текущий form-scope.
   - Задача на управляемую форму при пустом/`n/a` режиме этой формы (и без валидного lone legacy) → **STOP** / `/opsx:extend` (дозаполнить режим); не копировать режим соседней формы; не выбирать default молча.
   - **Template/MXL:** Mode-вопрос new не используется. Default — **manual** (инструкция / WAIT). Non-manual (`1c-mxl/compile`) — только при записанном разрешении: ответ в чате apply / AskQuestion / маркер `[mxl:…]` / явная запись в tasks + запись в `debug.md` § `## Apply permissions`. Без разрешения — не молчаливый assisted. SSOT: `forms-mxl-mode-gate.mdc`.

5. **Resume with pending verdict & Show current progress**

   **Resume with pending verdict (FIRST ACTION, before any work):**

   1. Grep последнюю запись в `debug.md` `## Slice Gate Decisions` для каждого среза.
   **Предикат финального теста.** Определение — `.cursor/docs/opsx-output-style.md` §5.2, свою копию не держать. Вычисление по отметкам `tasks.md`: финальный тест, если после этой сдачи не остаётся открытой рабочей задачи среза (строка `S<N>.<M>` с `[ ]`). Задачи вне срезов финал не отодвигают. Отсутствие следующего заголовка `# Срез S<K>:` этим признаком не является. Пока у более раннего среза открыта рабочая задача, сдача последнего по порядку финальным тестом не называется.

   2. Найти самую раннюю по порядку запись с `Решение: awaiting-acceptance`, где:
      - все non-acceptance задачи среза S<N> = [x],
      - `S<N>.accept` (или legacy `S<N>.T<M>`) = `[ ]`.
      Если по предикату это финальный тест, ответ относится ко всем срезам с закрытыми работами и открытой приёмкой, а не к самой ранней записи ожидания.
   2b. Если эта запись и другие `awaiting-acceptance` несут одну пометку пакета в обосновании — отдельный вопрос по самой ранней не задавать. Один ответ на всю пометку: формат карточки — строка «Конечная карточка пакета» сводной таблицы slice-gate в `.cursor/rules/vertical-slices.mdc` (формулу не копировать). «Принято» отмечает приёмку каждого среза пометки и, если пакет — финальный тест, других срезов, чьи основные тесты показаны на карточке. Возврат — вместе; размещение исправления — «ИНВАРИАНТ: Defect placement» того же файла. Иначе — шаг 3.
   3. Если найдено — НИЧЕГО не реализовывать. Статус спрашивается, только если сдача этого среза предполагается по правилу срезов. Иначе статус промежуточного среза не спрашивать и перейти к следующему срезу, если он есть.
      Если сдача предполагается и текущее сообщение уже содержит ответ — форму не показывать, сразу шаг 4. Ответом считается пункт формы, обычная фраза («принято», «срез принят», «проверил, работает»), слово «отложить» своими словами и текст замечания своими словами.
      Если сдача предполагается, а сообщение — только повторный запуск команды без ответа — одна форма и конец хода. Подписи формы в тексте сообщения не дублировать. Пункты и заголовок — набор ответов §5.2: на финале два ответа, без отложить, заголовок называет финальный тест; пока финал впереди — заголовок «Что решить: срез S<N> «<имя>»».
      *(agent-only: принятие отмечает приёмку показанных срезов. Замечание — протокол ниже; замечание с именем одного показанного среза остальные не принимает. Отложить, пока финал впереди, приёмку не отмечает. На финале слово «отложить» запись «отложено» не пишет.)*

   4. По ответу:
      - [1] Принятие. Отметить приёмку этого среза: предпочтительно `S<N>.accept`; если в срезе только legacy `S<N>.T<M>` — отметить их все; mark [x], append debug.md "решение: принят", сгенерировать `reports/slice-acceptance-S<N>-YYYY-MM-DD.md`. На финальном тесте то же для каждого другого среза, чей основной тест был на карточке: отметка приёмки, запись решения по срезу и файл сдачи среза. Уточнения «какой срез» нет. Затем смотреть отметки, не следующий заголовок. Если после ответа не остаётся открытых рабочих задач и открытых приёмок — развилка шага 6 блока «Manual acceptance shortcut» в том же ходе (после `marker_scope` шага 4); карточку `final` здесь не печатать. Это включает принятие финальной карточки раннего среза. Принять последний по порядку, пока у раннего открыты рабочие задачи, эту развилку не открывает: следующий шаг — доработки раннего. Если финал впереди и есть следующий срез с открытыми работами — перейти к его задачам. При открытых строках `reports/quality-traces.md` (`status: открыто`) в ту же развилку добавить одну строку: «Открыто замечаний качества: N. Ответ `архив` оставит их открытыми; разобрать можно через `/review <имя>`.» Слова ответа прежние, при любом охвате маркеров. Без файла или без открытых строк строку не добавлять.
      - [2] Замечание по реализации → запросить описание проблемы. Если замечание называет один показанный срез, остальные показанные не принимать. Если замечание называет предыдущий срез — размещение дефекта (ветка ниже). Иначе append debug.md "решение: не принят" + секция ## Debug — S<N>; создать fix-задачи перед `S<N>.accept` (или legacy `S<N>.T<M>`); начать их выполнение.
      - [3] Отложить, пока финальный тест впереди → приёмку не отмечать `[x]` и не считать это молчаливой подписью недостижимой приёмки. Append debug.md `Решение: отложено до финального теста`. У промежуточного среза следующий запуск статус не спрашивает, общий тест остаётся на конце, задачи следующего среза можно начать. Если отложен срез, после которого открытых рабочих задач в заявке нет, архив не предлагать: приёмка остаётся открытой. На финальном тесте этого пункта нет: слово «отложить» своими словами оставляет приёмку открытой, запись «отложено» не пишет, одна фраза, что финального теста дальше нет, архив не предлагается.
      - Замечание про предыдущий срез → запросить **S<K>** и описание дефекта; **Grep** в `tasks.md` приёмочную строку среза (`S<K>.accept` или legacy `S<K>.T<M>`):
        - Если приёмочная задача среза `S<K>` = **`[ ]`** (срез S<K> **не** принят) → **inside-slice rework** по `.cursor/rules/vertical-slices.mdc` (**ИНВАРИАНТ: Defect placement**): добавить fix-задачи **внутрь** `S<K>` **перед** приёмочной задачей; **не** создавать `# Срез S<N+1>`, пока инвариант размещения этого не разрешает; append в `debug.md` `Решение: inside-slice rework` + RCA-кратко; начать выполнение fix-задач.
        - Если приёмочная задача среза `S<K>` = **`[x]`** (срез S<K> принят, frozen) → создать **fix-срез** `# Срез S<N+1>: …` с отдельным `S<N+1>.accept` по `vertical-slices.mdc`; **снять** `[x]` с приёмки `S<K>` только если инвариант/постановка явно требует повторной приёмки S<K> (зафиксировать в `debug.md`); иначе — только приёмка нового среза.

   5. Если awaiting-acceptance не обнаружено — перейти к обычному "Show current progress" ниже.

   **Show current progress:**

   Display:
   - Schema being used
   - Progress: "N/M tasks complete"
   - **Slice progress (if slices detected):** For each slice, show task count and acceptance status:
     ```
     Срез S1: Флажок в шаблоне — 3/3 done, S1.accept [x] ПРИНЯТ
     Срез S2: Копирование флага в БП — 2/4 done, S2.accept [ ]  ← текущий
     Срез S3: Индикатор на форме параметров — 0/3 pending
     ```
   - Remaining tasks overview
   - Dynamic instruction from CLI
   - **Slice Gate Decisions (if debug.md contains them):** Show previous slice gate decisions from `debug.md` section `## Slice Gate Decisions` — helps orient after session breaks

5.5 **Analyze parallelization (slices + file dependencies)**

   Before starting implementation:

   **Slice-aware ordering:**
   1. Grep `tasks.md` for `^# Срез S\d+` — if found, ЗНИ is in **slice mode** (default).
   2. Read slice metadata blocks (Сценарий, Приёмка, Связь со spec, Зависимости) for each slice.
   3. Glob `reports/quality-control-*.md` in change dir — if found, use slice dependency graph and coverage matrix from it.
   4. Порядок срезов по графу зависимостей. Без `--batch`: S<N> стартует, только когда у срезов из `**Зависимости:**` приёмка (`S<K>.accept` или legacy `S<K>.T<M>`) = `[x]`. С `--batch`: достаточно, что предшественник уже прогнан этим пакетом и его рабочие задачи закрыты; отметку приёмки пакет не ждёт.
   5. Within a slice, group tasks by layer/file:
      - Tasks touching different files = independent = can run in parallel (up to 3 concurrent via Task tool).
      - Tasks touching the same file = sequential.
      - Layer ordering inside slice is guidance only (метаданные → UI: Конфигуратор или BSL модуля формы → код → приёмка); enforce via task-level dependency graph from tasks.md.
   6. Display plan:
     ```
     Срезы для выполнения:
     - S1: Флажок в шаблоне (3 задачи + S1.T1)
     - --- Slice Gate S1 ---
     - S2: Копирование флага в БП (4 задачи + S2.T1), зависит от S1
     - --- Slice Gate S2 ---
     - S3: ...
     Без `--batch` реализация останавливается на приёмке каждого среза. С `--batch` остановка — строка «Конечная карточка пакета» в `.cursor/rules/vertical-slices.mdc`.
     ```
   Ref: `.cursor/rules/vertical-slices.mdc`.

   **Legacy mode (no slices in tasks.md):**
   - Warn: "ЗНИ без срезов. Перестройка: `/opsx:extend <name>` (architect slice decomposition) или ручная правка по vertical-slices.mdc."
   - AskQuestion: `[Продолжить без срезов] / [Мигрировать на срезы (verify)] / [Стоп]`.
   - `Продолжить` → fall back to file-only parallelization (tasks touching different files = independent; same file = sequential). Нет slice-gate пауз.
   - `Мигрировать` → STOP apply, предложить `/opsx:extend <name>` или ручную правку tasks.md.
   - `Стоп` → завершить apply.

   **5.6 Determine execution mode**

   **Step-by-slice mode** (DEFAULT for slice mode):
   - Выполнять задачи одного среза подряд (параллелизация по файлам внутри среза допустима).
   - После последней non-acceptance задачи среза — без `--batch` пауза: карточка передачи из правила срезов. В конце текста — основные тесты и последний абзац по §5.2; выбор — форма ответов по §5.2, эти подписи в тексте не повторять; код дальше не писать (шаг передачи ниже). С `--batch` этой паузы нет.
   - Без `--batch` не начинать следующий срез до принятия текущего. С `--batch` зависимый срез стартует, когда предшественник уже прогнан этим пакетом и его рабочие задачи закрыты.

   **Пошаговый режим** (внутренний код `step-by-step`, в чат не цитируется) — пауза после **каждой** задачи только при срабатывании триггеров ниже.

   **Приоритет правил** (сверху вниз):

   1. **Приёмка среза** — без `--batch` пауза на каждом срезе: карточка передачи из правила срезов; в конце текста — основные тесты и последний абзац по §5.2, затем форма ответов по §5.2; подписи формы в тексте не повторять. Форма только в том ходе, где уже есть текст карточки (фраза места, состав, карта, шаги проверки). Ход из одного вызова формы — сдача не отправлена, карточку собрать в чат заново. Запись `reports/handoff-*.md` карточку не заменяет. Код дальше не писать. С явным `--batch` паузы на каждом срезе нет: конечная карточка — строка «Конечная карточка пакета» сводной таблицы slice-gate в `.cursor/rules/vertical-slices.mdc` (формулу не копировать).
   2. **Explicit-request** — пользователь попросил «пошагово» / «по одной».
   3. **Pure mechanical slice** — **нет** auto `slice-size-threshold`; между задачами **тихий успех** (одна строка).
   4. **Mixed slice** (код + UX в одном срезе) — auto step-by-step **не** включать; пауза только на slice-gate.
   5. **`slice-size-threshold`** (≥5 задач в срезе) — только если есть **хотя бы одна** задача с явным ручным критерием (`убедиться`, `проверить`, `**Приёмка:** ручной тест`) **и** срез **не** mechanical/mixed.

   **Триггеры step-by-step:**
   - `explicit-request`
   - `debug-session` — `debug.md` изменён сегодня
   - `fix-slice` — срез Fix/Фикс или fix-задачи в debug
   - `slice-size-threshold` — см. приоритет 5 (не для mechanical/mixed)

   **Детекция mechanical slice** (не grep как единственный SSOT):
   - **Primary:** metadata `**Режим apply:** mechanical`
   - **Fallback:** все рабочие задачи без `**Приёмка:** ручной тест` и без Primary, требующего ИБ; эвристика «миграц», «замен», «rename» только если нет UX-accept
   - **Mixed побеждает mechanical** — одна задача «верифицировать по коду» в UX-срезе не делает срез mechanical

   **Три режима вывода между задачами:**

   | Режим | Когда | Чат |
   |-------|-------|-----|
   | **Тихий успех** (default) | Mechanical; mixed; обычный slice без step-by-step | Одна строка: «Задача `S<N>.<M>` («…») реализована.» |
   | **Explicit step-by-step** | step-by-step + явный критерий в tasks | Шаблон A |
   | **Приёмка среза** | Все рабочие `[x]`, accept `[ ]`, флага `--batch` нет | карточка передачи; в конце текста — основные тесты и последний абзац по §5.2, затем форма ответов по §5.2 |

   **Запрет meta-статуса pipeline в чате:** non-events (`chat-output-budget-full.mdc` §3a) — не выводить служебный шум прогона.

   **Пакет (`--batch`):** явный флаг прогоняет оставшиеся срезы без паузы на приёмке, в том числе у заявки со срезами. Конечная карточка и ответ на неё — строка «Конечная карточка пакета» сводной таблицы slice-gate в `.cursor/rules/vertical-slices.mdc`. Пока пакет идёт, не задаётся только вопрос приёмки. Неясная задача, проблема постановки, ошибка, вопрос про автора и режим формы пакет останавливают.

   **Announce mode** (один раз в начале сессии, не в каждой карточке; язык эффекта, без ярлыка «Пошаговая пауза»):
   - «Пауза на приёмку каждого среза» — без флага `--batch`
   - «В конце одна приёмка на прогнанные срезы» — при явном `--batch`
   - «Остановка после каждой задачи — по вашей просьбе / отладка / фиксы» — при step-by-step
   - «Между задачами — без пауз» — mechanical / тихий успех

   **5.5b Слой чата при apply (анти-шум)** — относится ко **всем** промежуточным сообщениям в чате (старт сессии, между задачами, перед делегированием writer). Финальный **T-HANDOFF** (шаг 7) не отменяется.

   | В чат пользователю | В артефактах / контексте модели |
   |---|---|
   | Блокеры, предупреждения, вопросы с выбором | Полные пути, grep, вывод CLI |
   | Короткий UX-итог: что сделано / что будет дальше (1–3 предложения) | Повторный дословный pre-apply, дубли одной строки PASS |
   | Прогресс: «задача M/N», срез в формате §10 `opsx-output-style` (**Срез S\<N\>: «название»**) | Перечисление сырого `S1.1–S1.T5` в одной строке без названия среза |
   | Режим **человеческим языком**: «пауза после каждой задачи — в срезе много шагов» / «вы просили пошагово» / «активная отладка по debug» | Обязательное цитирование внутренних id триггеров (`slice-size-threshold`, `step-by-step`, `awaiting-acceptance`); при необходимости id один раз в `debug.md` или в конце сообщения мелким блоком «Техническое» |
   | «Маркеры разработчика в proposal заполнены» | Полный текст строк `// +++` / `// ---` в чате |
   | Одна строка со ссылкой на отчёт verify при старте (если нужна): `reports/verification-*.md` | Дважды одно и то же PASS + длинный путь |
   | Остановка после задачи с явным критерием приёмки (шаблон A) | Списки lint/reviewer/spot-check в чат |
   | Pre-apply verify NO-GO — одна строка **только** при первом сообщении apply, если блокирует | NO-GO / OQ в каждой карточке паузы |
   | Роли исполнителей по-русски: «агент», «агент + ревью», «пользователь», «оркестратор» | Имена агентов (`onec-code-writer`, `onec-code-reviewer`, `onec-code-explorer`, `onec-code-architect`, `openspec-quality-controller`) — только во внутреннем контексте делегирования; в чат не цитируются |
   | Обозначение проверки на человеческом языке: «архитектурное ревью закрыто», «проверка прошла резервным агентом» | Имена гейтов (`Architect Gate`, `Slice Gate`, `Implementation Impact Gate`) и техкоды режимов (`Step-by-step`, `checkpoint`, `Tier`, `Standard/Lite/Full`) — только в `debug.md`, отчётах `reports/` и в скрытом контексте модели |

   **Не считать обязательным содержимым ответа пользователю:** нарратив «читаю скилл / по протоколу команды»; строки вида «Explored N files» / «Ran OpenSpec…» как **текст итогового сообщения** (это следы инструментов — остаются в UI, но не обязаны дублироваться в сводке для человека).

   Launch up to 3 independent tasks in parallel via **Task** tool when applicable внутри одного среза. Делегирование субагентам — через инструмент **Task** (см. `.cursor/rules/tool-name-guard.mdc`).

6. **Implement tasks (loop until done or blocked)**

   **Conditional Task Detection (перед началом loop):**
   Просканировать tasks.md на паттерны условного ветвления (ссылки между задачами вида `Если в п.`, `При отрицательн`, `Альтернатив`, `workaround`, `Иначе →`, `Иначе —`).

   Если обнаружены:
   - Идентифицировать **задачу-верификацию** (определяет ветку) и **зависимые задачи-ветки**.
   - После выполнения задачи-верификации — **ОБЯЗАТЕЛЬНАЯ ПАУЗА:**
     ```
     "Задача N (верификация) выполнена. Результат: [краткий итог].
     Следующие задачи зависят от этого результата:
     - Задача X: [при положительном результате]
     - Задача Y: [при отрицательном результате]
     Какую ветку выполнять?"
     ```
   - НЕ выбирать ветку автоматически. Решает пользователь.

   **Task Dispatch (для каждой задачи перед реализацией):**

   Классифицировать задачу по типу и назначить исполнителя:

   | Тип задачи | Маркеры в тексте задачи | Исполнитель |
   |---|---|---|
   | BSL-код (новая логика, правка процедур) | «реализовать», «добавить», «доработать» + путь к .bsl | **onec-code-writer** + **onec-code-reviewer** после |
   | Модуль формы (BSL) | путь `Forms/.../Ext/Form/Module.bsl`, «программно создать элемент», «Элементы.Добавить», «видимость элементов» без правки `Form.xml` | **onec-code-writer** + **onec-code-reviewer** после |
   | Макет / Template.xml | «Template.xml», «макет», «печатная форма», MXL, маркеры `[mxl:assisted]` / `[mxl:manual]` | **Read** Mode Gate § Политика макетов. Default **manual** (WAIT/инструкция). Non-manual / `assisted` → только при записанном разрешении apply (`debug.md` § Apply permissions или маркер `[mxl:…]`) → `1c-mxl/compile`+validate (без сырого Write). Без разрешения — не interpret как form `assisted`. Код заполнения без Template.xml — допустим без permission |
   | Форма / Form.xml / Конфигуратор | «Form.xml», «реквизиты формы», «добавить форму», «колонки в Конфигураторе», создание/изменение XML формы | **Read** `forms-mxl-mode-gate.mdc`. Режим **этой** формы: `form_mode` / map `forms:` (+ fallback lone `artifact_mode`). Пустой/`n/a` без legacy → STOP/extend. `manual`: инструкция Конфигуратор + WAIT. `assisted`: только skill `1c-forms/compile`\|`edit` (без `-FromObject`/form-add/ChildObjects); нет skill → HALT→manual. `bsl-only`: не трогать Form.xml — только Module.bsl. Сырой Write Form.xml запрещён |
   | Верификация метаданных | «проверить соответствие», «проверить наличие» | Оркестратор (Glob/Grep/Read — только проверка, не реализация) |
   | Приёмочная задача (`S<N>.accept` или legacy `S<N>.T<M>`) | «ручной тест», «убедиться», `S<N>.accept`, `S<N>.T<M>` | Без `--batch` — пауза на приёмке среза (шаг передачи). С `--batch` на заявке со срезами приёмку не пропускать предупреждением: она в конечной карточке, строка «Конечная карточка пакета» в `.cursor/rules/vertical-slices.mdc`. У заявки без срезов — прежнее предупреждение и секция «Отложенные ручные тесты» |
   | Создание метаданных | «создать регистр», «создать справочник», «создать форму» | **СТОП** — блокер **pause-wait**: чат по `templates/pause-wait-chat.md`, рецепт в файле по `1c-no-metadata-creation.mdc` |

   **HALT:** Оркестратор НЕ реализует задачи типов BSL-код и модули формы самостоятельно. Оркестратор готовит промпт и делегирует. Прямое использование Write/StrReplace для .bsl и **сырая** правка Form.xml/Template.xml — запрещены. Form/Template при `assisted` — только через skill (см. Mode Gate). Для `Form.xml`/Конфигуратора при `manual`: СТОП — **pause-wait** (чат `templates/pause-wait-chat.md`, рецепт в файле; полный шаблон Form.xml — `1c-xml-write-guard.mdc`) и WAIT до выгрузки/приёмки пользователя. Для программного создания элементов в `Form/Module.bsl`: обычный BSL pipeline — полный эталонный порядок в `.cursor/rules/1c-writer-pipeline.mdc` (writer → ReadLints → IDENTIFIER HYGIENE CHECK → COMMENT HYGIENE CHECK → API/METADATA CHECK → EXTENSION VERIFICATION → reviewer). Always-apply якорь — `1c-agent-delegation.mdc`. Ref: `forms-mxl-mode-gate.mdc`, `1c-xml-write-guard.mdc`, `1c-utility-agents.mdc`.

   **Naming evidence (apply, обязательно):** IDENTIFIER HYGIENE CHECK включает шаг 2b **touched-procedure scope** (`1c-writer-pipeline.mdc`). В промпт reviewer передавать полную таблицу `## Naming Signals (evidence)` с колонкой `Scope`. **Запрещено** помечать legacy-идентификаторы в изменённых процедурах как «pre-existing — skip» / «новых символов нет → naming OK». Reviewer обязан заполнить `Touched-scope identifiers (domain test)` при изменённых процедурах.

   **Code-Truth Journal (mandatory after writer/reviewer success):**
   - После каждой BSL/form-module задачи извлечь из ответа `onec-code-writer` блок `created_or_modified_symbols`.
   - Spot-check: Grep/Read каждый `evidence` или `name` в указанном файле. Если символ не найден — НЕ отмечать задачу `[x]`; pause с рекомендацией `/opsx:extend <change-name> --code-sync`.
   - В `debug.md` записывать только факты из кода, не план:
     ```markdown
     ### Code-Truth — <task-id> — YYYY-MM-DD
     - task: <S<N>.<M> / legacy id>
     - symbols:
       - <name> @ <file>:<lines>, annotation=<annotation>, action=<created|modified|removed>
     - verification: grep/read OK | mismatch <details>
     - source: writer.created_or_modified_symbols
     ```
   - Запрещено писать в `debug.md` имена процедур/хелперов, которых нет в `created_or_modified_symbols` или spot-check.

   **Карта правок (`reports/code-map.md`, mandatory at Slice Gate):**
   - **Автор:** оркестратор (механическое сведение journal + `tasks.md`; без нового агента).
   - **Источник:** записи `### Code-Truth — <task-id>` текущего среза S<N> в `debug.md` + формулировка задачи из `tasks.md` (поле «суть» — одно предложение на русском; **не** из ответа writer).
   - **Файл:** `openspec/changes/<name>/reports/code-map.md` — **append** секция `# Срез S<N> — <имя среза> (YYYY-MM-DD)`; накопительный артефакт на всё ЗНИ.
   - **Формат строки в файле** (эталон):
     ```markdown
     - **S<N>.<M>** · <модуль/объект> · <процедура/функция> (<created|modified>) — <суть из tasks.md>. [`src/.../Module.bsl`](src/.../Module.bsl):<start>-<end>
     ```
   - **`## Explain scope` (SSOT при BSL в срезе):** в конце секции среза (или отдельным блоком в конце `code-map.md` для среза) — обязательная секция для `/opsx:explain`. Канон apply-источника для `@` = **этот** `code-map.md` (не отдельный `temp/explain-handoff-*.md`).
     ```markdown
     ## Explain scope (handoff)

     - source: apply
     - change: <name>
     - focus: slice-S<N>
     - files:
       - path: src/.../Module.bsl
         procedures: [Имя1, Имя2]   # из Code-Truth / строк карты; опц.
     - report: openspec/changes/<name>/reports/code-map.md
     ```
   - **handoff-acceptance-S\<N\>-\*.md:** при наличии BSL — либо **полная копия** секции `## Explain scope` текущего среза из code-map, либо одна ссылка на code-map + `focus: slice-S<N>` (без «и/или» без канона: секция обязательна в code-map; handoff — копия или ссылка).
   - **Чат (acceptance-handoff):** блок `### Карта правок (перед тестом)` — до **5** нумерованных пунктов: **одно предложение прозой**, затем один code-citation [`start:end:path`](...). Строка «Полная карта: `openspec/changes/<name>/reports/code-map.md`». **Не** дублировать §1 «Что реализовано» телеграммой путей.
   - **HALT в блоке карты (чат):** подстроки из `chat-output-budget.mdc` §7; `created_or_modified_symbols`, `spot-check`, имена агентов, «источник: writer», YAML, internal Review Boundaries.
   - **Self-check apply (карта):** каждый пункт карты в чате понятен без открытия `debug.md`; в блоке карты нет HALT-подстрок; при BSL — в code-map есть `## Explain scope`.

   **Investigation Loop при apply.** Если reviewer в отчёте включил секцию `## Investigation Request`:
   1. Вызвать explorer (contract resolution deep) по таблице из Investigation Request. Шаблон: «Explorer — contract resolution (deep)» из `1c-agent-patterns/explorer.md`.
   2. Сохранить вывод в `reports/resolved-contract-<slug>-YYYY-MM-DD.md` (артифакт ЗНИ).
   3. Повторно вызвать reviewer с Resolved Contracts в промпте.
   4. При последующем устранении замечаний — передать Resolved Contracts в промпт writer.
   Протокол: см. `1c-writer-pipeline.mdc` § CONTRACT RESOLUTION; шаблоны: `1c-agent-patterns/explorer.md` (Explorer — contract resolution), `1c-agent-patterns/writer.md` (Writer — review fix), `1c-agent-patterns/reviewer.md` (Reviewer — ревью кода).

   **Task loop:**

   For each pending task:
   - **Slice Gate (после последней non-acceptance задачи среза):**
     Детектор: все рабочие задачи `S<N>.<M>` = `[x]`, приёмочная задача среза (`S<N>.accept` или legacy `S<N>.T<M>`) = `[ ]`.

     **Внутренний verify (обязательно до приёмочного handoff):**
     1. Оркестратор выполняет проверки по скиллу `openspec-verify-change/SKILL.md` для **текущего среза** в `pre-apply` контексте. Переиспользовать YAML `snapshot` последнего `reports/verification-*.md`: `artifact_hashes`, `check_cache`, `invalidation_map`. Глубину прохода и правило смены хэша оси брать из §1c этого скилла (строка «Между срезами» и класс «замена значения»); в этом скилле глубину не назначать. ЗНИ, принятые по старому полному прогону (срез S1 и ранее), остаются принимаемыми: отсутствие новых полей снимка = cache miss, не ошибка формата приёмки. Формат пользовательской приёмки (`S<N>.accept`, T-HANDOFF) **не** менять. **Без** длинного вывода в чат. Optional hygiene дельты среза (контекст/связи/простой язык) — в handoff одной строкой; не требовать полный независимый аудит постановки как способ per-slice integrity.
     2. Сохранить полный отчёт в `openspec/changes/<name>/reports/verification-YYYY-MM-DD.md` (если день уже использовался — суффикс `-2`, `-3`).
     3. **Чат:** если вердикт внутреннего прогона **NO-GO** и флага `--batch` нет — вывести **кратко** по `.cursor/rules/chat-output-budget.mdc` + ссылка на файл отчёта; **не** переходить к шагу приёмочного handoff, пока пользователь не обработает блокеры (как при обычном `/opsx:verify`). При явном `--batch` этот итог паузу посередине не открывает: он виден в конечной карточке (строка «Конечная карточка пакета» сводной таблицы slice-gate в `.cursor/rules/vertical-slices.mdc`), пакет продолжается.
     4. Если вердикт **GO** — **не упоминать** verify в сообщении пользователю.

     **Пакет (`--batch`):** сессию на этом срезе не заканчивать и карточку передачи этого среза в чат не печатать. В обосновании записи `awaiting-acceptance` — общая пометка `пакет:<YYYY-MM-DD сессии>`. Следующий срез стартует, если зависимости приняты или уже прогнаны этим пакетом (рабочие задачи закрыты). Неясная задача, проблема постановки, ошибка, вопрос про автора и режим формы пакет останавливают. Когда оставшиеся срезы прогнаны — конечная карточка по строке «Конечная карточка пакета» (формулу не копировать); сессия заканчивается; ответ — на следующем запуске.

     Сдача предполагается по правилу срезов. Иначе срез остаётся этапом реализации: форму не показывать, статус промежуточного среза не спрашивать, вторую формулу паузы не заводить и перейти к следующему срезу, если он есть.

     Действие без `--batch`, когда сдача предполагается — сгенерировать T-HANDOFF вариант `acceptance` (фраза места, состав, ответы и финальный тест — `.cursor/docs/opsx-output-style.md` §5.2, свою копию не держать), **только после** успешного внутреннего verify по п.1–4. Подписи выбора в тексте карточки не повторять. Сразу после текста — форма ответов по §5.2. Форма только в том ходе, где уже есть текст карточки (фраза места, состав, карта, шаги проверки). Ход из одного вызова формы — сдача не отправлена, карточку собрать в чат заново. Запись `reports/handoff-*.md` карточку не заменяет. Ход на этом заканчивается, код дальше не пишется. Ответ разбирает шаг 5. Карточку без фразы места не отправлять и собрать заново. Финальную карточку без блока теста другого среза с закрытыми работами и открытой приёмкой не отправлять и собрать заново.

     ```
     <первая строка чата: фраза места — opsx-output-style.md §5.2; текст фразы отсюда не копировать>

     ## Срез S<N> — передача на приёмку: <change-name>

     ### 1. Что реализовано
     <2–3 предложения прозой: что именно сделано в коде, какие файлы затронуты. Для нетривиальных срезов — краткое описание логики. Без однострочных списков-телеграмм.>
     - [только при проблеме] Замечание: <spot-check / линтер / ревью — одна строка>

     ### Карта правок (перед тестом)
     <до 5 пунктов: проза + [`start:end:path`](...); полная карта — в `reports/code-map.md`>

     ### 2. Что проверить СЕЙЧАС
     В файле — полный чеклист приёмки среза. На финальном тесте ещё основные тесты других срезов с закрытыми работами и открытой приёмкой, с именем среза. Отсылки к списку задач как к единственному перечню нет. В чат — шаги основного теста по §5.2, необязательные шаги не копировать.

     ### Дальше
     Последний абзац — по §5.2. Пока финал впереди: имя следующего среза и что он даёт на доске. На финальном тесте — одно предложение: открытых работ нет, выбор архива придёт отдельным сообщением после принятия; саму развилку архива здесь не открывать. Таблица задач в чат не копируется, она остаётся в `reports/handoff-*.md`. Свой текст («принято», замечание своими словами) форма не отменяет. Если нужно изменить scope/design/tasks — `/opsx:extend <change-name>`. При BSL и отсутствии блокеров — опционально `/opsx:explain @…/code-map.md` (приоритет ниже extend). Если проверки не было — одно предложение после ответов, не отдельный пункт формы.

     Затем форма. Пункты и заголовок — набор ответов §5.2. Подписи в тексте карточки не повторять. Пакет `--batch` эту форму на каждом срезе не показывает.
     ```

     Параллельно:
     1. **Карта правок:** собрать символы среза из journal + `tasks.md`; **Write/append** `reports/code-map.md` (секция `# Срез S<N> — …`); при BSL — включить `## Explain scope` (SSOT выше).
     2. Append в `debug.md` `## Slice Gate Decisions`:
        ```markdown
        ### Slice S<N> — <имя> (YYYY-MM-DD)
        Срез: S<N> — <имя>
        Решение: awaiting-acceptance
        Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
        Изменения tasks: нет (S<N>.accept остаётся [ ])
        Связанный отчёт: reports/handoff-acceptance-S<N>-YYYY-MM-DD.md
        ```
     3. **Write** полный handoff в `reports/handoff-acceptance-S<N>-YYYY-MM-DD.md` (T-HANDOFF §5.2; все слоты варианта `acceptance`, включая «Карта правок» между «Что реализовано» и «Что проверить СЕЙЧАС»; при BSL — копия `## Explain scope` среза или ссылка на code-map + `focus: slice-S<N>`). **Обязательно** — не только тонкий чат. Отдельный `temp/explain-handoff-*.md` **запрещён**.
     4. T-HANDOFF вариант `acceptance` в **чат** по шаблону выше (заголовок — `## Срез S<N> — передача на приёмку: <change-name>`). Первая строка — фраза места из `opsx-output-style.md` §5.2, свою копию не писать; карточку без фразы места не отправлять и собрать заново. Финальную карточку без блока основного теста другого среза с закрытыми работами и открытой приёмкой не отправлять и собрать заново. Порядок текста: фраза места, что вошло, карта правок, основные тесты, последним абзацем — текст §5.2. Подписи выбора в тексте не повторять. В файле секция «Что проверить СЕЙЧАС» — полный чеклист приёмки среза, а на финальном тесте ещё основные тесты других срезов с закрытыми работами и открытой приёмкой. Блок «Карта правок» — компактно (до 5 пунктов). Строка о срезах с `Решение: принят без проверки` — отдельное предупреждение на карточке финального теста, не на последнем по порядку, пока у раннего открыты доработки, и не внутри фразы места. Если проверки не было — одно предложение после ответов, не отдельный пункт формы. При BSL и отсутствии блокеров verify/extend — опциональная строка `/opsx:explain @…/code-map.md` в том же последнем абзаце (приоритет ниже extend; см. §5.2 `opsx-output-style.md`). Если сдача предполагается — сразу после текста форма ответов по §5.2. Форма только в том ходе, где уже есть текст карточки (фраза места, состав, карта, шаги проверки). Ход из одного вызова формы — сдача не отправлена, карточку собрать в чат заново. Запись `reports/handoff-*.md` карточку не заменяет. Ход заканчивается, код дальше не пишется.
     5. Завершить сессию.
   - **Manual acceptance shortcut:**
     Если пользователь в любой момент сессии обычной фразой подтверждает приёмку («принято», «срез S<N> принят», «проверил, работает») — для среза, у которого все рабочие задачи [x] и приёмка [ ]. Записи одной пометки пакета: «принято» отмечает приёмку каждой, уточнение «какой срез» не задаётся; возврат вместе — размещение по «ИНВАРИАНТ: Defect placement» и строке «Конечная карточка пакета» в `.cursor/rules/vertical-slices.mdc`. На финальном тесте «принято» отмечает этот срез и другие срезы, чьи основные тесты показаны, без уточнения «какой срез». Пока финал впереди, срез, отложенный до финального теста, это уточнение не вызывает. Иначе при неоднозначности (несколько срезов в ожидании) — одно уточнение, какой срез:
     1. Не генерировать Acceptance Handoff Card.
     2. Отметить **родительский** чекбокс приёмки среза: `S<N>.accept` = `[x]`. Для legacy-формата (`S<N>.T<M>` без `S<N>.accept`) — отметить все `S<N>.T<M>` среза = `[x]`. На финальном тесте то же для каждого другого среза, чей основной тест был на карточке.
     3. Фраза «принято без проверки» пишет в `debug.md` `## Slice Gate Decisions` `Решение: принят без проверки`. Обычное «принято» пишет прежнее `Решение: принят` (или «принят (manual shortcut)») без пометки «без проверки».
     4. Развилка архива считается по предикату финального теста и по отметкам после ответа, не по отсутствию следующего заголовка `# Срез S<K>:`.
     5. **Если после ответа остаются открытые рабочие задачи или открытые приёмки** — архив не предлагать. Принять последний по порядку, пока у раннего открыты доработки, развилку не открывает: следующий шаг — эти доработки. Если финал впереди и есть следующий срез — продолжить к его задачам.
     6. **Если после ответа не остаётся открытых рабочих задач и открытых приёмок** — в **чат** (тонко, `chat-output-budget.mdc`): подтвердить приёмку среза с названием (Read только §10 `.cursor/docs/opsx-output-style.md`, не весь стайл-гайд). Затем **единственная формулировка развилки** (SSOT этого хука; на неё ссылаются ветка [1] шага 5, `state: "all_done"` шага 3 и вариант `final` шага 7). Одна фраза: до архива постановку ещё можно дописать. «Принять» на финальной карточке раннего среза открывает эту развилку в том же ходе. Слова вопроса не меняются. Дальше:
        - Если `marker_scope` (шаг 4) = `cfe` или `mixed` — три слова: `ревью` / `архив` / `стоп`. В этом сообщении **нет** второй команды в слоте следующего шага (сигнал — ответ в чате).
        - Если `marker_scope` пуст, `не определён` или `cf` — прежний вопрос: «Архивировать ЗНИ? Напишите `архив` для подтверждения или `стоп` чтобы остановиться.» Слова `ревью` нет.
        - При открытых строках `reports/quality-traces.md` (`status: открыто`) в ту же развилку добавить одну строку: «Открыто замечаний качества: N. Ответ `архив` оставит их открытыми; разобрать можно через `/review <имя>`.» Слова ответа прежние, при любом охвате маркеров. Без файла или без открытых строк строку не добавлять.
        Завершить ход **без** автозапуска archive и **без** запуска `/release-review` до ответа.
     7. **Разбор ответа на шаг 6:**
        - **`ревью`** (слово было в вопросе): в **чат** ровно один следующий шаг `/release-review <change-name>` (один аргумент — имя ЗНИ). Завершить сессию apply **без** запуска предрелиза и **без** второго вопроса в том же ходе. ЗНИ остаётся в `openspec/changes/<name>/`. Архив остаётся доступен командой `/opsx:archive <change-name>` (не печатать её в этом ходе).
        - **`архив`** (или явная эквивалентная фраза) — в **этой же сессии** выполнить шаги скилла `openspec-archive-change/SKILL.md` для `<change-name>` целиком (как при `/opsx:archive <name>`), с **тонким** итогом в чат (T-CONFIRM §5.5); при блокере архива — карточка по правилам archive, не молчать.
        - **`стоп`** — завершить сессию apply без archive.

   - **Ранний выход ("стоп" в любой момент):**
     Пользователь явно: "стоп" / "stop" / "прекрати" / "прерви" / "пока хватит".
     1. Завершить текущий task/subagent.
     2. Append debug.md "решение: стоп" (если прерван на Slice Gate) или просто запись в debug.md секции "Interrupted sessions" (если в середине).
     3. T-HANDOFF вариант `pause` (по шаблону шага 7).
     4. Завершить apply.

   - **Slice Gate log (mandatory for all options):** After the user's decision at a slice gate, append a record to `debug.md` (create section `## Slice Gate Decisions` if absent):
     ```
     ### Slice S<N> — <имя> (YYYY-MM-DD)
     Срез: S<N> — <slice name>
     Решение: awaiting-acceptance / принят / принят (manual shortcut) / не принят / fix предыдущего S<K> / стоп
     Обоснование: <user's rationale or "без замечаний">
     Изменения tasks: <"нет" / "N задач добавлено" / "создан S<K>.fix">
     Связанный отчёт: reports/slice-acceptance-S<N>-YYYY-MM-DD.md (если принят)
     ```
     **External Contract Ledger (возврат и подтверждение):** приёмка, возврат (`не принят`), корректировка или явное исключение обновляют **существующую** связанную запись `## External Contract Ledger` — новый обязательный артефакт не создавать. Если секции нет, slice-gate **сам** её не заводит (только явное внешнее условие из new/extend/verify). В точке первичного события дописать стабильные `primary_event_at` (ISO с поясом), `kind` (`customer-return` | `customer-correction`), тему (`EC-*` + axis) и `primary_event_id`; `source_fingerprint` = SHA-256(`id|kind|primary_event_id|primary_event_at`). Тема неоднозначна → один вопрос «существующая тема / новая тема»; не объединять по текстовой близости.
   - Show which task is being worked on
   - **Classify** (Task Dispatch table above) — announce type and executor
   - **Delegate** to the designated executor (agent or skill)
   - Orchestrator role: prepare prompt with context, delegate, spot-check result
   - **Spot-check (post-verification):** After the agent reports completion, verify the change: Grep for a pattern that confirms the fix (e.g. after "replace ТекущаяДата with ТекущаяДатаСеанса" → Grep for `ТекущаяДата()` in that file must return 0 matches). For batch tasks (5+ files), spot-check at least 3 files (first, middle, last in the list). If the result does not match expectations → STOP, report to user, do NOT mark task complete. **LINT GATE** — см. [`.cursor/rules/1c-writer-pipeline.mdc`](../../rules/1c-writer-pipeline.mdc) § LINT GATE. **Чат (non-events, `chat-output-budget-full.mdc` §3a):** при успешном writer + spot-check + reviewer без MUST_FIX — не выводить служебный шум прогона; между задачами (без пошагового режима) достаточно одной строки «Задача `S<N>.<M>` («…») реализована.».
   - **Carve-out QualityFlag weak / design-prescribed (после apply-reviewer):** `QualityFlag=weak` / tag `design-prescribed` / agreement-override — **не** авто-waive и **не** AskQuestion disposition. Functional MUST_FIX **без** weak/design-prescribed/agreement-override → авто-fix как прежде. Weak / design-prescribed / agreement-override → оставить open и дописать строку в `reports/quality-traces.md` (файл создаётся по первому следу; формат строки задан здесь один раз):

     ```markdown
     - task: <S<N>.<M>>
       file: <путь>
       summary: <суть>
       status: открыто
       who: <кто>
       when: YYYY-MM-DD
     ```

     Открытая строка — `status: открыто` без пометки результата. Пометка «на `/review` потребуется подтверждение качества» живёт в `summary`. **`[x]`:** при open weak — только если след записан; non-weak MUST_FIX блокируют `[x]`. якорь минимума — `1c-agent-delegation.mdc`; полная процедура — `review/SKILL.md` шаг 4.5.
   - Mark task complete in the tasks file: `- [ ]` → `- [x]`
   - **Вывод после задачи** — по режиму из §5.6 (тихий успех / шаблон A / карточка передачи):

     **Тихий успех (default):** одна строка «Задача `S<N>.<M>` («…») реализована.» — без паузы, без кнопок.

     **Шаблон A — explicit step-by-step** (только при step-by-step **и** явном критерии в tasks: `убедиться`, `проверить`, `**Приёмка:** ручной тест`):

     ```
     Задача `S<N>.<M>` («<описание>») выполнена — <одно предложение эффекта, без путей>.
     1. <шаги из критерия приёмки tasks>
     Ответ: Проблема | Пропустить
     Дальше: `S<N>.<M+1>` («…»). `/opsx:apply <name>`
     ```

     Без «Подтвердить», если нет шагов для ИБ. Diff — только по запросу пользователя.

     **Конец среза без пакета:** когда рабочие задачи закрыты, приёмка открыта и флага `--batch` нет — в чате карточка передачи из правила срезов (шаг передачи выше): в конце текста основные тесты и последний абзац по §5.2, затем форма ответов по §5.2; код дальше не писать.

     **Правило «первое упоминание ID — с описанием».** §10 / §10.1 `opsx-output-style.md`.
   - **If this was a verification/decision task** (identified in Conditional Task Detection) → trigger ОБЯЗАТЕЛЬНАЯ ПАУЗА above before proceeding
   - Continue to next task

   **Pause if:**
   - **Конец среза без пакета** — карточка передачи из правила срезов (шаг передачи выше): в конце текста основные тесты и последний абзац по §5.2, затем форма ответов по §5.2; код дальше не писать
   - **Explicit step-by-step** — шаблон A только при явном критерии в tasks
   - Task is unclear → ask for clarification
   - Implementation reveals a design/scope issue → stop implementation and suggest `/opsx:extend <change-name>` (or `/opsx:extend <change-name> --from-review <report-path>` if the issue came from review), затем снова `/opsx:apply <change-name>` после обновления постановки
   - Error or blocker encountered → report and wait for guidance
   - User interrupts
   - **Verification/decision task completed** → пауза условной задачи (см. выше «Conditional Task Detection»)

7. **On completion or pause — T-HANDOFF (единый шаблон)**

   Формат — **T-HANDOFF** из `.cursor/docs/opsx-output-style.md` §5.2.

   **Классификация паузы** (до текста в чат):

   | Вид | Когда | Чат |
   |-----|-------|-----|
   | **pause-wait** | Нет объектов в выгрузке; Form.xml `manual`; макет manual без разрешения compile; задача типа «Конфигуратор» невыполнима без выгрузки | [templates/pause-wait-chat.md](templates/pause-wait-chat.md). Файл — [templates/pause-wait-file.md](templates/pause-wait-file.md). **Не** decision-block. **Не** «прогресс + ничего в коде». |
   | **pause-decision** | Неясное требование, scope, выбор A/B | [decision-block.md](../../docs/templates/decision-block.md) |
   | Пользователь «стоп» | Явный прерыв | Где остановились + `/opsx:apply`; не pause-wait |

   Заголовок **файла** `handoff-pause-*.md` может остаться «Сессия приостановлена»; в **чат** при заголовках срезов первая строка — фраза места из `opsx-output-style.md` §5.2 (свою копию не писать), следом для pause-wait — «где мы», не slug. Остановка по просьбе начинается с той же фразы.

   Формат заголовка файла по варианту:
   - `acceptance` → `## Срез S<N> — передача на приёмку: <change-name>` (handoff в конце среза, default)
   - `pause` → `## Сессия приостановлена: <change-name>` (wait / decision / пользовательский стоп)
   - `final` → `## Реализация завершена: <change-name>` (все срезы приняты)

   **Имена секций одинаковы во всех трёх вариантах** (см. раздел «Output — T-HANDOFF» ниже):

   - `### 1. Что реализовано` — за каждую задачу этого сеанса: `[x] N.M — описание`, файл `path` со строками, «что изменено» одним предложением; строка про автопроверку — **только** при расхождении или замечании ревью (без «OK» в успешном пути — §3a `chat-output-budget.mdc`). Для нетривиальных срезов в чате допускается **2–3 предложения прозой** (что именно сделано в коде, какие файлы затронуты) вместо списка-телеграммы.
   - `### Карта правок (перед тестом)` — **только вариант `acceptance`**: до 5 пунктов (проза + citation); в файле handoff — полный список секции среза из `code-map.md`. Язык — §5.2 «Язык карты».
   - `### 2. Что проверить СЕЙЧАС` — **четыре режима** (согласовано с §5.6):
     - **Slice-gate / acceptance handoff:** в чате — основные тесты по §5.2. В файле — полный чеклист приёмки среза; на финальном тесте ещё основные тесты других срезов с закрытыми работами и открытой приёмкой. Отсылки к списку задач как к единственному перечню нет.
     - **pause-wait:** «сценарий не гонять — сначала объекты в Конфигураторе»; не «чеклист в §6».
     - **Тихий успех между задачами:** «Ручная проверка не требуется» или пропустить секцию.
     - **Explicit step-by-step:** только шаги из явного критерия задачи в tasks — не diff, не pipeline.
     **Запрещено:** перечислять критерии **каждой** закрытой задачи в handoff.
   - `### 3. Следующие задачи` — таблица `Задача | Действие | Тип | Исполнитель | Зависит от | Статус`; 3–5 следующих. Для каждой:
     - **Задача** — ID `S<N>.<M>` / `S<N>.accept` (или legacy `S<N>.T<M>`) в backticks.
     - **Действие** — короткое описание задачи из `tasks.md` (одна фраза в «ёлочках» или без — глагол + что делается). Без имён процедур и кодов категорий.
     - **Тип** — русское обозначение из набора: `Код модуля` (BSL общий модуль / объектный модуль), `Код формы` (BSL `Forms/.../Ext/Form/Module.bsl`, программное создание элементов), `Ручной тест`, `Ручная регрессия`, `Конфигуратор` (создание/правка метаданных через UI 1С), `Проверка` (Grep/Read оркестратора).
     - **Исполнитель** — русские роли: `агент`, `агент + ревью`, `пользователь`, `оркестратор`. Имена `onec-code-writer` / `onec-code-reviewer` / `onec-code-explorer` / `onec-code-architect` в чат не выводятся (см. §3.1 `opsx-output-style.md`).
     - **Зависит от** — ID задач в backticks; если зависимость `[ ]` — пометить «невыполнима до `<id>`».
     - **Статус** — `[x]` / `[ ]`.
   - `### 4. Как вернуться` — `/opsx:apply <change-name>`, одна строка. Если выявлен scope/design mismatch, добавить вторую строку: `Обновить scope: /opsx:extend <change-name>` (затем снова `/opsx:apply <change-name>`).
   - `### 5. Blockers` — нумерованный список задач, которые не могут продолжаться, и почему.
   - `### 6. Issue` — **только `pause-decision`**: развилка по `.cursor/docs/templates/decision-block.md` — блок «**Что решить:**» + триада + варианты A/B, **суть inline**. **Запрещено** заменять суть ссылкой-указателем. Для **pause-wait** секции Issue нет: чат — инвентарь объектов; расхождение имён в ИБ — одна фраза в конце, не A/B в заголовке. Полные таблицы — в файле `reports/handoff-*.md`.
   - `### 7. Short-cut` — **только в варианте `acceptance`**: строка про подтверждение обычной фразой («принято», «срез принят»).

   Если все срезы приняты (`final`) — **чат:** при `marker_scope` `cfe` или `mixed` — та же развилка шага 6 блока «Manual acceptance shortcut» (не одиночная строка с командой архива); при пустом `marker_scope`, `не определён` и `cf` — прежняя строка «All tasks complete. Ready to archive: `/opsx:archive <change-name>`». При открытых строках `reports/quality-traces.md` (`status: открыто`) в ту же развилку добавить одну строку: «Открыто замечаний качества: N. Ответ `архив` оставит их открытыми; разобрать можно через `/review <имя>`.» Слова ответа прежние, при любом охвате маркеров. Без файла или без открытых строк строку не добавлять. **Файл** `reports/handoff-final-*.md`: нейтральный перечень доступных команд (`/release-review <change-name>`, `/opsx:archive <change-name>`) **без** формы вопроса; без кода расширения — только архив, как раньше. Если `pause-decision` из-за design/scope mismatch — предложить `Follow-up: /opsx:extend <change-name>` рядом с вариантами решения. Если `pause-wait` — ждать выгрузки / сообщения в чате. Если `pause-decision` — ждать ответа. Если `acceptance` и сдача предполагается — после текста форма ответов по §5.2, затем конец хода. Если `final` с развилкой — ждать ответа (`ревью` / `архив` / `стоп`).

   **Self-check** (см. §7 стайл-гайда) перед выводом: слои разделены, нумерованные списки, одинаковые имена секций, длина в пределах лимитов.

**Output During Implementation**

Между задачами в **чат** — минимум строк (§3a `chat-output-budget.mdc`): без заголовка `## Implementing`, без `Schema:`, без «✓ Task complete» при успехе. Достаточно: «Задача `S<N>.<M>` («…») реализована.» При ошибке/blocker — кратко что не так.

```
Задача `S2.3` («…») реализована.
```

**Output — T-HANDOFF (единый шаблон, см. `.cursor/docs/opsx-output-style.md` §5.2)**

**Чат vs файл:** в **чат** — по §5.2: `acceptance`/`final`/`pause-decision` тонкие; **pause-wait** — инвентарь «что создать» (`templates/pause-wait-chat.md`), не «прогресс + ничего в коде». Без `**Schema:**`, без markdown-таблиц срезов/следующих задач. Полная структура (Schema, таблицы, рецепт) — в `reports/handoff-*.md`.

Три варианта заголовка при одинаковых именах секций — выбирается по состоянию:

| Вариант | Заголовок | Когда |
|---------|-----------|-------|
| `acceptance` | `## Срез S<N> — передача на приёмку: <change-name>` | все рабочие задачи `[x]`, `S<N>.accept` (или legacy `S<N>.T<M>`) ждёт ручной приёмки |
| `pause` | `## Сессия приостановлена: <change-name>` | pause-wait (Конфигуратор) / pause-decision / пользователь «стоп» |
| `final` | `## Реализация завершена: <change-name>` | Все задачи `[x]`, включая `S<N>.accept` (или все legacy `S<N>.T<M>`) |

**Структура полной версии — только файл `reports/handoff-*.md` (секции 1–5; 6–7 — по варианту):**

```
## <Заголовок варианта>

**Change:** <change-name>
**Schema:** <schema-name>   ← только в файле; в чат не копировать
**Прогресс:** N/M задач [x] (приёмка среза S<N>.accept: <статус>)  ← в чат pause-wait не копировать

## Что создать в Конфигураторе
← только pause-wait; первый человеческий раздел; на него ссылается чат

### 1. Что реализовано
← pause-wait: «код ещё не писали», без XML-дампа

### Карта правок (перед тестом)
…

### 2. Что проверить СЕЙЧАС
← pause-wait: сценарий не гонять

### 3. Следующие задачи
| Задача | Действие | Тип | Исполнитель | Зависит от | Статус |
|--------|----------|-----|-------------|------------|--------|
| … | … | … | … | … | … |
← таблица только в файле; в чат — не копировать

### 4. Как вернуться
`/opsx:apply <change-name>` — продолжит с первого непринятого среза.

### 5. Blockers (если есть)
…

## Приложение: чего нет в выгрузке сейчас
← только pause-wait; не копировать в чат как тело

<!-- pause-decision: ### 6. Issue — decision-block -->
<!-- acceptance: ### 7. Short-cut -->
<!-- final: chat = fork (cfe/mixed) or archive line; file = command list without question -->
```

**Чат:** первая строка при заголовках срезов — фраза места из `opsx-output-style.md` §5.2. `acceptance` — эта фраза, затем что вошло, «Карта правок» ≤5, основные тесты и последним абзацем текст §5.2. Подписи выбора в тексте не повторять. Если сдача предполагается — сразу после текста форма ответов по §5.2. Карточку без фразы места и финальную карточку без нужного блока теста другого среза не отправлять и собрать заново. **`final`** — та же развилка шага 6 при `cfe`/`mixed`, когда после принятия не остаётся открытых рабочих задач и открытых приёмок; иначе строка архива (файл handoff — перечень команд без вопроса). **pause-wait** — `templates/pause-wait-chat.md` (фраза места для среза, который ещё в работе, затем «где мы» и список; не прогресс, не «ничего в коде», без «готов» и без «это финальный тест»). **pause-decision** — фраза места, затем decision-block. Без Schema и без таблиц.

**Имена секций** `### 1`…`### 5` совпадают для `acceptance` / `pause-decision` / `final`. Для **pause-wait** дополнительно раздел **«Что создать в Конфигураторе»** (первый) и приложение выгрузки. Связь в `debug.md` `## Slice Gate Decisions` → «Связанный отчёт» без изменения.

**Self-check перед выводом** (§7 стайл-гайда):
1. В «Что проверить СЕЙЧАС» нет внутренних ID (`R<N>/SC<N>/D<N>`) в тексте пункта — только в скобках в конце.
2. Имена команд / модулей / UI — по типографическим правилам §2.
3. Перечисления — нумерованный список.
4. «Что проверить» — императивы, без формулировок гипотез.
5. Каждая секция ≤7 пунктов; длиннее — выносить в отчёт `reports/`.
6. **Первое упоминание `S<N>.<M>` / `S<N>.accept` (или legacy `S<N>.T<M>`)** в заголовке секции / карточки / handoff-сообщения — с коротким описанием задачи в «ёлочках» (например «Что проверить у себя — задача `S1.2` («перенос флага из шаблона в БП»)»). Голый ID без описания в заголовке (например «к `S1.2`», «`S1.2` закрыта с моей стороны») — провал self-check. Срез — по §10 `opsx-output-style.md`.
7. **Колонка «Действие»** в таблице «Следующие задачи» — обязательна; «Тип» и «Исполнитель» — только из русских наборов значений (см. описание шага 7); имена `onec-code-*` в чат не выводятся.
8. **Англицизмы** (`Step-by-step`, `checkpoint`, `Tier`, `Standard/Lite/Full` как метки) и имена движка (`Architect Gate`, `Slice Gate`, `Implementation Impact Gate`) — в пользовательский вывод не попадают; внутренние ID триггеров (`slice-size-threshold`, `awaiting-acceptance`) — только в `debug.md` / в скрытом контексте модели.
9. **pause-wait:** в чате есть нумерованный список «что создать» и имя раздела файла; нет «0/N» и XML-дампа как тела; не decision-block A/B в заголовке.

**Guardrails**
- **Output style:** T-HANDOFF §5.2 + **Chat Surface Contract** §2.6 `opsx-output-style.md`: handoff среза на языке эффекта; pause-wait — инвентарь объектов, не ссылка без списка; next step — user-action команды (`/opsx:verify`, `/opsx:apply`, `/opsx:archive`, опц. `/opsx:explain` после BSL — ниже verify/extend); thin handoff `acceptance` заканчивается последним абзацем по §5.2, выбор — форма ответов по §5.2, подписи формы в тексте не повторяются; форма только в том ходе, где уже есть текст карточки, ход из одного вызова формы — сдача не отправлена; свой текст («принято», замечание своими словами) форма не отменяет; без internal-команд и перечней файлов. Self-check §2.6 перед отправкой.
- **Explain after BSL:** при acceptance/final с правками `.bsl` — MAY предложить `/opsx:explain` по `code-map.md` (секция `## Explain scope`); не предлагать по умолчанию на pause / только ARCH; не вытеснять primary verify/extend.
- Keep going through tasks until done or blocked
- Always read context files before starting (from the apply instructions output)
- **Spot-check after each task:** Grep (or Read) to confirm the change; for 5+ files, check at least 3. Do not mark task complete if verification fails.
- If task is ambiguous, pause and ask before implementing
- If implementation reveals issues, pause and suggest artifact updates
- Keep code changes minimal and scoped to each task
- Update task checkbox immediately after completing each task
- **Code-Truth Journal:** for every writer-completed BSL/form task, append factual symbols from `created_or_modified_symbols` to `debug.md`; if code and artifacts diverge, pause and route to `/opsx:extend <change-name> --code-sync`.
- **Code Map:** at Slice Gate (acceptance), append `reports/code-map.md` and mandatory `reports/handoff-acceptance-S<N>-YYYY-MM-DD.md`; chat block «Карта правок» — human prose first, anchors second (≤5 items).
- Pause on errors, blockers, or unclear requirements - don't guess
- Use contextFiles from CLI output, don't assume specific file names
- **Task Dispatch:** classify each task before implementation; delegate to the correct executor per dispatch table. Orchestrator MUST NOT implement BSL or form-module tasks directly — only prepare context and delegate.
- **Form XML / Configurator tasks:** Read Mode Gate (`forms-mxl-mode-gate.mdc`). Resolve per-form `form_mode` / `forms:` (+ legacy `artifact_mode`). Empty/`n/a` for in-scope form without legacy → STOP/extend. `manual` — **pause-wait** (чат `templates/pause-wait-chat.md`; рецепт Form.xml — `1c-xml-write-guard.mdc`); do not raw-edit `Form.xml`. `assisted` — only via `1c-forms/compile|edit` skill; no skill → HALT→manual. Do not continue past WAIT until user re-exported (manual path).
- **Template.xml / MXL tasks:** Default manual (**pause-wait** / рецепт в файле). Non-manual/`assisted` → only with recorded apply permission (`debug.md` § Apply permissions or `[mxl:…]`); then `1c-mxl/compile`+validate; no raw Write. Do not resurrect Mode Gate layout question in new.
- **Form module BSL tasks:** if the task changes `Forms/.../Ext/Form/Module.bsl` only (for example `Элементы.Добавить`, visibility, event handlers), run the standard BSL writer/reviewer pipeline; this is not a `Form.xml` task.
- Reference: `1c-agent-delegation.mdc` (BSL gate), `1c-utility-agents.mdc` (forms, queries, tests).
- **vertical-slices.mdc:** вердикт Slice Gate **[3]** и любое добавление `# Срез` — только по **ИНВАРИАНТ: Defect placement** (не создавать fix-срез при приёмочной задаче среза `S<K>.accept` (или legacy `S<K>.T<M>`) = `[ ]`, если инвариант размещения новый заголовок не разрешает).

**Fluid Workflow Integration**

This skill supports the "actions on a change" model:

- **Can be invoked anytime**: Before all artifacts are done (if tasks exist), after partial implementation, interleaved with other actions
- **Allows artifact updates**: If implementation reveals design issues, suggest updating artifacts - not phase-locked, work fluidly
