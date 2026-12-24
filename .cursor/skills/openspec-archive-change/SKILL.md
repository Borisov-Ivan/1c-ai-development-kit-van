---
name: openspec-archive-change
description: Archive a completed change in the experimental workflow. Use when the user wants to finalize and archive a change after implementation is complete.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: openspec
  version: "1.1"
  generatedBy: "1.1.1"
---

Archive a completed change in the experimental workflow.

**Output style:** для обычного закрытия итог в чат — **одна строка эффекта** («заархивировано») + опц. actionable KB/ADR. Для одиночного закрытия шага серии вместо этой строки — карточка серии с одной командой разбора. **Chat Surface Contract** §2.6: без internal-команд, без перечня non-events. T-CONFIRM §5.5. Self-check §2.6 + §3a `chat-output-budget.mdc`.

**Auto-yes policy:** Invoking archive means the user accepts the recommended path: proceed despite incomplete artifacts/tasks, **sync delta specs to main** when a delta exists, and **extract all ADR-worthy decisions** from architecture reports. Do **not** use **AskQuestion** for ADR/sync. **Не** выводить в чат предупреждения о: незакрытых follow-up в `tasks.md`, пустом диффе маркеров `0/0`, отсутствии analytical reports / KB-кандидатов / отложенном KB (см. шаги 2–3, 5.5). **Исключения (AskQuestion разрешён):** шаг 1 — выбор change при неоднозначности; шаг 3.5 — непринятые приёмочные задачи в slice mode (`S<N>.accept` или legacy `S<N>.T<M>`); шаг 3.7 — открытые следы качества; шаг 6 — выбор серии только при одиночном закрытии, когда одно имя стоит в нескольких сериях. Шаг 5.5 вопроса о сохранении фактов не ставит.

**Input**: Optionally specify a change name. If omitted, check if it can be inferred from conversation context. If vague or ambiguous you MUST prompt for available changes.

**Steps**

1. **Select the change**

   If a name is provided, use it. Otherwise:
   - Infer from conversation context if the user mentioned a change
   - Auto-select if only one active change exists
   - If multiple active changes: run `openspec list --json`, show only active changes (not archived), include schema, and use **AskQuestion** to let user select. Prompt: «Ответ выбирает, какую заявку архивируем. Остальные не меняются.» Повтор «точно эту?» не ставится (`.cursor/docs/templates/decision-block.md` § «Вопрос-список»).

   Имя change **не** дублировать отдельной строкой в чате до итога — оно входит в финальное T-CONFIRM (non-event). При AskQuestion на шаге 1 — эта фраза и варианты выбора, без второго подтверждения.

2. **Check artifact completion status**

   Run `openspec status --change "<name>" --json` to check artifact completion.

   Parse the JSON to understand:
   - `schemaName`: The workflow being used
   - `artifacts`: List of artifacts with their status (`done` or other)

   Maintain a **warnings accumulator** for step 7.

   **If any artifacts are not `done`:**
   - Зафиксировать внутренне (не выводить в чат — non-event по §3a); **do not** use AskQuestion; continue automatically

2a. **Verify freshness (внутренний прогон, без «лишнего» шага для пользователя)**

   Glob в `openspec/changes/<name>/reports/verification-*.md`. Взять последний по дате, прочитать YAML `snapshot` / `verify_mode`. Ключи — `templates/report-header.md`: сырой и `tasks.md#normalized`, `debug.md#without-slice-gate`, суммы узлов. Нет сырого ключа, `tasks.md#normalized` или `debug.md#without-slice-gate` — промах кэша, не ошибка: совпадение не считать, идти в ветку 3. Нет сумм узлов — тоже промах кэша, не ошибка и не само по себе новый отчёт: это разбирает ветка 3.

   Выбрать одну ветку:

   1. **Есть свежий финальный отчёт** — `verify_mode: post-apply` или отчёт границы последнего среза, и нормализованные входы совпали с текущими файлами (хэши `proposal.md`, `design.md`, `specs/**`, ключ `tasks.md#normalized`, ключ `debug.md#without-slice-gate`). Проверку не вызывать, в чат ничего. Отчёт остаётся в `reports/`.
   2. **Свежего финала по ветке 1 нет, нормативные ключи совпали.** Хэши `proposal.md`, `design.md` и `specs/**` совпали с последним отчётом, `tasks.md#normalized` совпал, `debug.md#without-slice-gate` совпал. Проверку не вызывать. `reports/` в условии нет. Полноту требований, закрытие приёмок и сверку артефактов с кодом делают §3–4 и §3.6. Отдельное значение глубины не вводится.
   3. **Сырые суммы или узел разошлись, либо в снимке нет сумм узлов.** Сначала суммы узлов по рецепту `templates/report-header.md`.
      - Узлы совпали — новый отчёт не писать и проверку не вызывать, даже если сырые суммы разошлись. Строка срабатывает и когда в снимке режим был до разработки, а закрытие идёт после неё.
      - В старом снимке нет сумм узлов и сырые суммы совпали — отчёт не писать. Дописать суммы узлов и отпечатки секций `## Extend` в снимок последнего отчёта. Сырые суммы не переписывать.
      - Границу не провести — вопрос строки §1c «границу не провести». Отчёт не писать.
      - Узел изменился — проверка на глубину этого узла по §1c `.cursor/skills/openspec-verify-change/SKILL.md`, не полный разбор из-за смены файла. Молча, без рекомендации отдельной команды verify. Режим финальной проверки: `verify_mode: post-apply`, если незакрытых задач нет. Сохранить отчёт в `reports/verification-YYYY-MM-DD.md` (суффикс `-2`/`-3` при повторе за день). Чат не упоминает факт прогона, если итог чистый и архив не заблокирован. Блокеры или обязательные решения пользователя — **СТОП** до шага 4 (не переносить change в archive): краткая карточка на языке заказчика + путь к `reports/verification-*.md`.

   Шаги §3–4 и §3.6 на всех ветках не пропускаются. **Не** добавлять в warnings текст вида «рекомендуется запустить verify перед архивом».

2b. **Knowledge verify в scope ЗНИ (soft-gate, не блокирующий)**

   Определить изменённые файлы: `git diff --name-only <merge-base>...HEAD` (точка ответвления change-ветки от main).

   Файлы фактов — те же, что собирает пересборка списка (`/opsx:knowledge-audit --reindex`): `.md` в `openspec/knowledge/`, кроме `_archive/`. Карточки только в `_archive/` в этот набор не входят.

   Чтение списка `openspec/knowledge/_index.yaml` (это не файл словаря `openspec/knowledge/_taxonomy.yaml`):

   - Файла списка нет и файлов фактов нет — фактов ноль, предупреждения о расхождении нет, закрытие идёт дальше к отбору фактов. Строка «нет таксономии» из этого отсутствия не печатается.
   - Файла списка нет, а файлы фактов есть — рассинхронизация, не пустой список. Новый факт не пишется. Строка «нет таксономии» не печатается. Закрытие заявки из-за этого не останавливается. Предложение пересборки в предупреждения не кладётся: в итоге шага 7 одна строка предлагает уже описанную пересборку `/opsx:knowledge-audit --reindex`. Состояние для шагов 5.5, 5.5.b и 7: `Rebuild — reindex`.
   - Файл списка есть, но не читается — отсутствующим он не считается и перезаписью не затирается. Факт не пишется. Строка «нет таксономии» не печатается. Закрытие заявки из-за этого не останавливается. Новая команда не заводится. В итоге шага 7 одна строка предлагает ту же пересборку. Состояние: `Rebuild — reindex`.
   - Файл списка есть и читается, в том числе пустой список — найти KB-факты, чьи `anchor-paths` пересекают diff, и проверить их (алгоритм §3 из knowledge-format.mdc). **Только если** drift > 0: для каждого drift добавить в warnings accumulator краткую строку: `KB-NNNN: <drift type> — <title>`. Если drift = 0 — **silent** (не выводить «verified N, drift 0»). Не блокировать archive.

3. **Check task completion status**

   Read the tasks file (typically `tasks.md`) to check for incomplete tasks.

   Count tasks marked with `- [ ]` (incomplete) vs `- [x]` (complete).

   **If incomplete tasks found:**
   - **Не** добавлять в warnings и **не** выводить в чат (follow-up остаются в архивном `tasks.md` — non-event).
   - **Do not** use AskQuestion; continue automatically

   **If no tasks file exists:** Proceed.

   3.2. **Check developer comment markers balance (HARD BLOCKER)**

   Read `proposal.md` and `openspec/project.md` (`cfMarkerPrefix`) and check for the `## Metadata (comment markers)` block.
   - If the block exists, extract `developer` (ФИО) via dual-parser (yaml or list `- **developer:**`).
   - Build a diff of all `*.bsl` files in the change relative to the baseline (merge-base with main/master).
   - In the diff, count **added** open markers:
     - **cfe canon:** `// +++ {developer}` (substring match on developer FIO)
     - **cfe legacy:** `// +++ {developer} ... [` (contains `[ID#` or `[б/н#` or `[б/н]`)
     - **cf canon:** lines matching `// {cfMarkerPrefix}.*\+\+\+` (cfMarkerPrefix from project.md)
   - Count **added** close markers:
     - **cfe:** `// --- {developer}` (optional trailing `[...]` for legacy)
     - **cf:** `// {cfMarkerPrefix without colon} ---`
   - **If the counts do not match:** hard blocker — сообщить дисбаланс, stop.
   - **If `count_open = 0` and `count_close = 0`:** silent, proceed.
   - **If counts match:** proceed.

   3.5. **Check slice acceptance status (slice mode only — HARD BLOCKER)**

   Detect slice mode: grep `tasks.md` for `^# Срез S\d+`.

   **Legacy mode (нет `# Срез`):** пропустить шаг 3.5.

   **Bypass `--force-legacy`:** Если в команде пользователя есть флаг **`--force-legacy`**, не показывать карточку и AskQuestion шага 3.5. Запомнить для шага 7 одну строку T-CONFIRM (не `### Warnings`): кратко «Архив с --force-legacy; непринятые приёмочные задачи (`S<N>.accept` / legacy `S<N>.T<M>`) остаются `[ ]`» (перечислить только при 1–2 задачах, иначе «см. `tasks.md`»). Вопрос об открытых следах качества (шаг 3.7) этот флаг **не** обходит. Продолжить со шага 3.6, затем 3.7.

   **Если slice mode и нет `--force-legacy`:**

   1. Парсинг `tasks.md` по блокам между заголовками `# Срез S<N>`.
      - **Приёмочная задача среза** (новый формат) — строка чеклиста с ID **`S<N>.accept`**.
      - **Приёмочная задача среза** (legacy формат) — одна или несколько строк с ID **`S<N>.T<M>`** (после первой точки идёт буква **`T`**), при отсутствии `S<N>.accept` в этом срезе.
      - **Рабочая задача среза** — строка с **`S<N>.<число>`**, где после точки только цифры (например `S1.3`), без `T` и без `accept`.
      - Для каждого среза определить **acceptance set**: новый формат — `S<N>.accept`; legacy — все `S<N>.T<M>`. Если в acceptance set есть `[ ]` — пометить срез «есть непринятые приёмочные задачи» и проверить: **все** рабочие задачи этого среза `[x]`? Если да — срез **готов к приёмке из archive**; если нет — срез **не готов** (перечислить незакрытые рабочие ID).

   2. **Если acceptance set всех срезов целиком `[x]`** — продолжить со шага 3.6. В чат **не** выводить строку `Slices: K/K приняты` (non-event), кроме случаев п.5 `--force-legacy` / п.5 вариант **D** / явного принятия задач вариантом **A** при архивации (тогда одна строка в итоговом T-CONFIRM: «Приёмка: зафиксирована при архивации» или «Архив с --force-legacy»).

   3. **Если есть `[ ]` на любой приёмочной задаче (`S<N>.accept` или legacy `S<N>.T<M>`):** показать **краткую карточку** (не полный T-HANDOFF из `/opsx:apply`; итоговый вывод archive остаётся **T-CONFIRM**, §5.5):

      ```
      ## При архивации — непринятые срезы

      | Срез | Primary acceptance (из metadata) | Готовность |
      |------|-----------------------------------|------------|
      | S1: «…» | <текст Primary или «не задан»> | да / нет |
      ```

      Пояснение одной строкой: без **`[x]`** на accept контракт среза не закрыт. Опция **A** — подтверждение, что **Primary пройден на ИБ** (ответственность пользователя).

   3a. **Self-Achievable Primary (hard gate для варианта A)** — до AskQuestion проверить каждый непринятый срез `S<N>` по критерию QC 8b (`.cursor/rules/vertical-slices.mdc` § критерий 8b):

      - **Признак `slice-accept-not-self-achievable`:** Primary `S<N>` дублирует Primary `S<N+1>` (один user-journey); **или** Primary требует слой/результат, который в задачах `S<N>` отсутствует, а есть только в `S<N+1>` при `**Зависимости:** S<N>`.
      - Если срез `S<N>` помечен как недостижимый **и** срез `S<N+1>` (или иной срез, где живёт тот же результат) **не принят** (`accept` = `[ ]`) — **вариант A для `S<N>` недоступен**: нельзя подписать приёмку того, что в этом срезе никогда не было достижимо.
      - В карточке п.3 добавить колонку **«Primary достижим в срезе»** (да / нет). Для срезов с «нет» — одна строка в чат: «**Вариант A недоступен для S<N>:** приёмка описана, но результат виден только после следующего среза; объедините срезы через `/opsx:extend <name>` или используйте `--force-legacy`.»
      - AskQuestion: если **хотя бы один** непринятый срез с недостижимым Primary — **исключить опцию A** (оставить B, C, D и при необходимости `--force-legacy`), даже если все рабочие задачи среза `[x]`.

   4. **Условие опции A:** опция **A** в AskQuestion допустима **только если** (а) каждый срез с `[ ]` в acceptance set **«готов»** (все рабочие задачи `[x]`); **(б)** ни один такой срез **не** помечен `slice-accept-not-self-achievable` (п.3a). Если (а) не выполнено — перед AskQuestion вывести строку «**Вариант A недоступен:** есть срезы с незакрытыми задачами реализации; завершите через `/opsx:apply <name>`.» и выдать **AskQuestion только с опциями B, C, D**. Если (б) не выполнено — см. п.3a (AskQuestion без A).

   5. **AskQuestion** (исключение из auto-yes). Подписи опций должны явно содержать дисклеймер: подтверждение успешного прогона на ИБ — ответственность пользователя.

      - **A.** *(если выполнено условие п.4)* Primary пройден на ИБ — отметить accept каждого незакрытого среза `[x]`, продолжить архив. **Дисклеймер:** подтверждаете успешный прогон Primary на ИБ.
      - **B.** Тесты не пройдены / нужна доработка → **STOP**; рекомендовать `/opsx:apply <name>` или `/opsx:verify <name>`.
      - **C.** Отложить архив → **STOP**.
      - **D.** Принудительное продолжение **без** отметки в `tasks.md` (семантика **`--force-legacy`**) → шаги 3.6, 3.7, 3.8, затем 4–7; вопрос об открытых следах качества вариант D **не** обходит; в warnings: `Archived with --force-legacy: …` (перечислить непринятые приёмочные задачи).

   6. Обработка ответов: **B** или **C** → завершить archive (**return**). **D** → для шага 7 строка T-CONFIRM (не Warnings): «Принудительное продолжение без отметки приёмочных задач; см. `tasks.md`.», продолжить шаги 3.6, 3.7 и 3.8, затем шаг 4. Вариант D вопрос о следах не обходит.

   7. **Ответ A — обязательные артефакты (MUST):**
      - Для каждого затронутого среза заменить acceptance set с `[ ]` на `[x]`:
        - Новый формат: одна строка `- [ ] S<N>.accept …` → `- [x] …` (без изменения чеклиста и текста заголовка).
        - Legacy: каждая `- [ ] S<N>.T<M> …` → `- [x] …`.
      - **Append** в `debug.md` секцию **`## Slice Gate Decisions`** — по **каждому** затронутому срезу отдельный подблок или один сводный с перечнем приёмочных задач; формат:
        ```markdown
        ### Slice S<N> — <краткое имя из заголовка среза> (YYYY-MM-DD)
        Срез: S<N> — <имя>
        Решение: принят (archive)
        Обоснование: подтверждение пользователя при `/opsx:archive`; приёмочные задачи отмечены в tasks.md.
        Изменения tasks: отмечены [x]: <S<N>.accept | S<N>.T<M>, …>
        Связанный отчёт: reports/slice-acceptance-S<N>-YYYY-MM-DD.md
        ```
      - Для **каждого** затронутого среза создать **`reports/slice-acceptance-S<N>-YYYY-MM-DD.md`**: дата, `Primary acceptance: pass | fail | skipped (причина)`, optional-сценарии, перечень accept-задач, напоминание что прогон подтверждён пользователем при archive.

   8. После выполнения п.7 **повторить** парсинг п.1–2: каждый acceptance set должен быть полностью `[x]`. Если после правок остался `[ ]` — **STOP**, сообщить о несоответствии `tasks.md` (ошибка парсера/формата). Иначе — перейти к шагу **3.6**.

   Итог в чат после успешного прохода без force-legacy и без варианта A: **без** строки про срезы. Если был вариант **A** — одна короткая строка в T-CONFIRM (см. шаг 7).

   3.6. **Code-Truth Gate (HARD BLOCKER for completed scope)**

   Выполнить `.cursor/rules/code-truth-gate.mdc` для `design.md`, `tasks.md`, `debug.md`, `specs/**`:
   - извлечь технические символы (`pav_*`, имена процедур/функций в backticks, аннотации расширения, стабильные имена элементов формы);
   - проверить их `Grep`/`rg` по путям из `openspec/project.md` и явно затронутым файлам;
   - игнорировать строки-флаги, ADR/KB/Scenario/Requirement, команды `/opsx:*`.

   Если найден `phantom-symbol`, относящийся к `[x]` задаче, принятому срезу или завершённому legacy-scope:
   - это **hard blocker** (override auto-yes);
   - не выполнять шаги 4–7;
   - показать пользователю:
     ```markdown
     ## Архив заблокирован: артефакты ссылаются на несуществующий код

     Найдены технические имена в `design.md` / `tasks.md` / `debug.md` / `specs/**`, которых нет в выгрузке.

     | Symbol | Artifact | Scope |
     |--------|----------|-------|
     | <symbol> | <path> | <task/slice> |

     Варианты:
     1. `/opsx:extend <name> --code-sync` — если код верен, а артефакты устарели.
     2. `/opsx:apply <name>` — если артефакты верны, а код не реализован.
     ```
   - завершить archive (return).

   Если `phantom-symbol` относится только к незавершённым follow-up задачам — **silent** (не warning в чат); продолжить.

   3.7. **Открытые следы качества (после 3.5 и 3.6, до синхронизации спецификаций)**

   Прочитать `reports/quality-traces.md`. Файла нет или нет строк со `status: открыто` — вопрос о следах не задавать. Имена срезов с `Решение: принят без проверки` в `debug.md` § `## Slice Gate Decisions` вывести одной строкой в том же сообщении, что вопрос о следах, либо единственной строкой, если вопроса нет. Отдельного вопроса и остановки архива из-за этой пометки нет. Если нет ни открытых следов, ни таких срезов — шаг пропустить молча.

   Иначе при открытых следах — короткий список открытых строк (задача, файл, суть) и вопрос `ревью` / `архив без ревью` / `стоп`. Вопрос задаётся и после ответа `архив` на развилке последнего среза. Признак «следы уже показаны» из развилки в архив не передаётся. `--force-legacy` и вариант D шага 3.5 этот вопрос не обходят.

   - `ревью` — архив не выполняется; в чате один следующий шаг `/review <имя>`.
   - `стоп` — архив не выполняется.
   - `архив без ревью` — в каждую открытую строку дописать «архив без ревью, <дата>, <кто>»; `status` остаётся `открыто`; значением решения по качеству запись не считается; архив продолжается со шага 3.8.

   3.8. **Сверка раздела «Результат» (после 3.7, до синхронизации спецификаций)**

   Прочитать `proposal.md`. Если заголовка `## Результат` нет — шаг пропустить молча: раздел не добавлять.

   Если раздел есть — сверить абзац с итоговым контрактом поведения в `design.md` (`## Behavior Contract`), сценариями требований (`specs/**`) и обязательной приёмкой принятых срезов (`**Primary acceptance:**` у срезов с приёмкой `[x]`).

   Абзац переписать на месте по тем же правилам тона, что при создании (2–4 предложения о том, что можно сделать и где это видно; без путей к файлам, номеров внутренних шагов и срезов, имён команд и агентов; старый текст рядом не остаётся), только если он обещает несданное или не называет видимый итог, появившийся по ходу работы. Разница только в формулировке переписывания не вызывает. Если абзац уже совпадает со сданным поведением — текст не менять.

   Если на этом шаге текст изменился — пересчитать SHA-256 нормализованного `proposal.md` по рецепту `.cursor/skills/openspec-verify-change/templates/report-header.md` (перевод строк в LF, снятие хвостовых пробелов) и записать новый хэш в `artifact_hashes` ключ `proposal.md` последнего `reports/verification-*.md`. Туда же обновить `artifacts_mtime` этого файла. Так следующий запуск закрытия не увидит расхождения только из-за этого абзаца и не запустит проверку заново.

   Итог закрытия (шаг 7) строку о переписанном абзаце не добавляет. В `debug.md` строка о переписывании не пишется.

4. **Assess delta spec sync state**

   Check for delta specs at `openspec/changes/<name>/specs/`. If none exist — один вопрос из строки архива `.cursor/rules/openspec-specs-gate.mdc`: «создать требования сейчас». Это не предупреждение о незакрытых задачах. После ответа архив продолжает свои шаги: согласие — создать delta из постановки и перейти к переносу; отказ — продолжить без переноса.

   **If delta specs exist:**
   - Compare each delta spec with its corresponding main spec at `openspec/specs/<capability>/spec.md`
   - Determine what changes would be applied (adds, modifications, removals, renames)
   - **Не** выводить в чат сводку «что было бы смержено» (non-event); при необходимости аудита — опционально `reports/archive-delta-assessment-<name>-YYYY-MM-DD.md` в каталоге change **до** шага 6.

   **Default action (automatic):**
   - If the delta is **already fully reflected** in main specs: **silent** в чат (не писать `Specs: Already up to date`); **do not** re-run sync unless you detect drift
   - If **changes are needed**: **always** execute sync using `/opsx:sync` logic (read and follow `.cursor/skills/openspec-sync-specs/SKILL.md` for the active change)

   Proceed to the next step after sync completes or after confirming no merge was needed.

5. **ADR extraction (architecture decision records)**

   Before reading reports, resolve the **planned archive path** for Source fields: `openspec/changes/archive/YYYY-MM-DD-<change-name>/` (same date and name as in step 6). Use `.../reports/<architecture-file>.md` in each ADR **Source** even though the move happens in step 6.

   Check if `reports/architecture-*.md` exists in the change directory.

   **If architecture reports found:**
   - For each `architecture-*.md`, read the report and identify key **decisions** (not analysis/validation).
   - A decision is ADR-worthy if: it affects future changes, involves trade-offs between alternatives, or establishes a contract/pattern/principle. See criteria in `.cursor/rules/adr-format.mdc`.
   - **Не** выводить в чат список кандидатов ADR до извлечения (non-event).
   - **Automatically extract all** ADR-worthy decisions (equivalent to former option «Да, извлечь все»):
     1. Determine next ADR number: Glob `openspec/adrs/ADR-*.md`, take max NNNN + 1 (or 0001 if empty)
     2. For each selected decision, create ADR file using format from `.cursor/rules/adr-format.mdc`:
        - Status: **Accepted** (decision was implemented in the change being archived)
        - Source: planned archive path to the report file (see above)
        - Area: derive from change context (proposal.md topic)
     3. Update `openspec/adrs/README.md` — add row to the index table
   - If no ADR-worthy candidates exist after review: **silent** в чат (no files created).

   **If no architecture reports found:** Skip this step; **silent** в чат.

5.5. **Facts extraction (single-decision)**

   Использовать единый extraction-протокол из `.cursor/skills/openspec-knowledge-add/SKILL.md` (разделы `Extraction Contract`, `Candidate Validation`, `Save Protocol`) с archive-specific overrides ниже. Раздел `Preview / AskQuestion` при закрытии не применяется: карточки и вопрос о сохранении не показываются. Это единственный источник истины для отбора KB-кандидатов, проверки anchors, dedup, TTL и отказных состояний.

   **Inputs:** `reports/exploration-*.md`, `reports/trace-analysis-*.md`, `reports/resolved-contract-*.md` в каталоге архивируемой ЗНИ. Качество фактов — ответственность самих reports: archive агрегирует verified-факты и применяет фильтры `knowledge-worthy` + `Reuse Value Test`, но не проводит новое обследование кода.

   **Отбор остаётся прежним:** проверка якоря, сверка дублей, проверка пользы. Если эта заявка правила файл якоря, текущий текст якоря сверяется с выводом факта. Файл якоря считается правленным этой заявкой, если он есть в списке изменённых файлов шага 2b, в незакоммиченных правках этой заявки либо назван в задачах или карте правок этой заявки. Список шага 2b сейчас собирается через `git diff --name-only <merge-base>...HEAD` и бывает пустым, когда правки уже лежат в основной ветке; незакоммиченные правки он тоже не включает. Сверка не запускается для факта, чей файл якоря эта заявка не правила. Закрытие не проводит новое обследование кода сверх этой сверки.

   Первый факт в пустой базе, число фактов и слова «возможно», «не уверен» в проверке пользы поводом спрашивать не считаются. Факт с пометкой неуверенности не пишется и вопроса из‑за него нет. Факт, который текущий текст изменённого файла якоря не подтверждает, не пишется и не спрашивается.

   **Спор — только два признака из файлов:**
   - факт заменяет факт, записанный до начала этого закрытия, или стоит на том же якоре, и записанный факт его не покрывает;
   - либо два отчёта этой заявки говорят об одном якоре разное, и поздний отчёт ранний явно не отменяет.

   Тот же якорь — совпадение пути и имени. Для события, объекта метаданных и запроса — совпадение их значения или сигнатуры. Совпадение одного файла без имени якоря тем же якорем не считается.

   Действующим считается факт, записанный до начала этого закрытия, со статусом `active` или `stale` и не лежащий в `_archive/`. Факты того же закрытия друг для друга действующими не считаются.

   Спорный факт не сохраняется. Карточки спорных фактов не показываются. Вопроса нет. Бесспорные сохраняются. Совместимый факт, который совпадает с записанным признаком спора, тоже не сохраняется и не спрашивается.

   Пропущенные факты с причиной («спорит с уже записанным», «код не подтверждает», «отчёты расходятся») записываются в `debug.md` заявки до переноса в архив. В чат они не выводятся. Если сохранённых фактов нет, состояние шага 5.5 — `Skipped N`. Если часть фактов сохранена, состояние остаётся `Saved N`, а пропуск живёт только в `debug.md`.

   **Archive-specific overrides:**
   - Planned stable source для `source.report`: `openspec/changes/archive/YYYY-MM-DD-<change-name>/reports/<report>.md` (тот же путь, куда report попадёт после шага 6).
   - Source bundle **не создаётся**: архивный report сам является стабильным source.
   - Если reports не найдены → state = `Skipped — no analytical reports`.
   - Если нет файла `openspec/knowledge/_taxonomy.yaml` → state = `Blocked — taxonomy missing`; в **чат** в итоге T-CONFIRM одна actionable строка: «База знаний: заблокирована — нет таксономии. Дальше: `/opsx:knowledge-init` или `/init-project`.» (см. шаг 7). Живой файл это состояние не включает: строка в чат не печатается, создание словаря по этому поводу не предлагается. Отсутствующий список фактов этим условием не закрывается. Факт не пишется, закрытие не останавливается.
   - Если шаг 2b дал `Rebuild — reindex` → факт не писать, список не обновлять, вопрос сохранения не задавать. state остаётся `Rebuild — reindex`. Строка «нет таксономии» не печатается. Закрытие продолжается.
   - Если кандидатов нет после фильтров → state = `No candidates after filters`; archive продолжается; **silent** в чат.
   - Если кандидаты отброшены Reuse Value Test → state = `Deferred N — reuse value not justified`; **не** добавлять в warnings и **не** выводить в чат (non-event). Факт с пометкой неуверенности входит сюда: не пишется, вопроса нет.
   - Если кандидаты есть и сохранение не остановлено состоянием `Blocked — taxonomy missing` или `Rebuild — reindex` → все прошедшие отбор факты без признака спора и без отказа сверки якоря записываются без вопроса. Спорные и неподтверждённые не пишутся. Карточки не показываются. AskQuestion не задаётся. Порядок записи прежний: сначала файл факта, затем перезапись `openspec/knowledge/_index.yaml` из каталога → state = `Saved N (KB-NNNN, ...)`. Когда файлов фактов не было и списка не было, та же перезапись создаёт список и включает уже записанный файл факта. Отдельной команды пустого списка нет. Пересборка пустого каталога эту первую запись не заменяет. Нечитаемый список этой записью не затирается. Файлы фактов без списка этой записью не затираются: до сохранения запись уже остановлена состоянием `Rebuild — reindex`. При пустой базе бесспорный факт после отбора создаёт файл факта и список, вопроса нет. Если часть кандидатов пропущена по спору или сверке якоря, пропуск пишется в `debug.md`, в чат не выводится; при отсутствии сохранённых фактов state = `Skipped N`.
   - Состояние `Declined by user` при закрытии не бывает: вопроса о сохранении нет, отказ пользователя не записывается.

   **Mapping состояний (резюме):**

   | Условие | Knowledge state |
   |---|---|
   | Бесспорные факты записаны без ответа | `Saved N (KB-NNNN, ...)` |
   | Кандидаты пропущены по спору, сверке якоря или расхождению отчётов | `Skipped N` (silent в чат; причины в `debug.md`) |
   | Reports есть, кандидатов нет после фильтров | `No candidates after filters` |
   | Кандидаты есть, но все/часть отложены Reuse Value Test | `Deferred N — reuse value not justified` (silent в чат) |
   | Reports не найдены вовсе | `Skipped — no analytical reports` |
   | Reports есть, файла `openspec/knowledge/_taxonomy.yaml` нет | `Blocked — taxonomy missing` |
   | Файлы фактов есть, списка нет, или список не читается | `Rebuild — reindex` |

5.5.b **Invariant extraction (optional, поведенческие ЗНИ)**

   Выполнять, если change содержит принятые срезы и меняет **поведение пользователя** (есть `## Behavior Contract` в design или UX-сценарии в spec). Цель — зафиксировать устойчивые контракты для будущих verify Layer 2.4 / precedent-regression-gate.

   **Эвристика кандидатов (до 5 на change):** прочитать `design.md` и архивный `proposal.md` до переноса; выделить строки в `## Goals`, `## Decisions`, `## Behavior Contract`, содержащие маркеры вроде «сохраняется», «не очищается», «инвариант», «обязательно», «не снимать». Исключить чисто технические ограничения без UX-эффекта.

   **Делегирование:** вызвать `onec-code-architect` с `mode=invariant-extraction`. Архитектор классифицирует каждый кандидат: **Load-bearing ADR** (создать/обновить `openspec/adrs/ADR-NNNN.md` по `.cursor/rules/adr-format.mdc` с `Load-bearing: yes` и `Protects-invariants:`), **invariant KB** (факт в `openspec/knowledge/` с `invariant: true`, якорями и `protected-by-changes:`), или **отклонить** (не несущий контракт). Применить **Reuse Value Test** из `openspec-knowledge-add` перед записью KB.

   **Запись:** новые ADR — по формату adr-format. KB — только если состояние не `Rebuild — reindex`: сначала файл факта, затем атомарное обновление `_index.yaml`. Инвариантный факт без признака спора и с подтверждённым якорем пишется без вопроса. Спорный инвариантный факт и инвариантный факт, который изменённый якорь не подтверждает, не пишутся и не спрашиваются. При `Rebuild — reindex` инвариантный факт не пишется и список не обновляется; в итоге шага 7 та же строка пересборки. Строка «нет таксономии» не печатается. Пропуск спорного в чат не раздувается; закрытие не блокируется.

   **Порядок:** шаг 5.5.b выполнять **после** 5.5 (facts extraction), **до** шага 6 (perform the archive), чтобы пути Source указывали на планируемый архивный каталог.

6. **Perform the archive**

   Create the archive directory if it doesn't exist:
   ```bash
   mkdir -p openspec/changes/archive
   ```

   Generate target name using current date: `YYYY-MM-DD-<change-name>`

   **Check if target already exists:**
   - If yes: Fail with error, suggest renaming existing archive or using different date
   - If no: Move the change directory to archive

   ```bash
   mv openspec/changes/<name> openspec/changes/archive/YYYY-MM-DD-<name>
   ```

   **`reports/code-map.md`:** при архивации переезжает вместе с каталогом change в `openspec/changes/archive/YYYY-MM-DD-<name>/reports/` как **история правок для человека** (non-event в чат — не дублировать путь отдельной строкой, если нет других материальных результатов).

   **Очередь серии.** Статус узла руками не ставить. Состав итога — шаг 7. При вызове из пакета этот шаг очередь не пишет: её пишет пакет после всех переносов.

   После переноса одиночное закрытие считает состояние каждого шага той же серии тем же правилом папок, что просмотр, и записывает это состояние у шагов очереди `openspec/roadmaps/<серия>/queue.md`. Допустимые значения: закрыт, в работе, можно начинать, ждёт. Если в очереди есть строка «состояние в этом файле не хранится», её заменяют этой записью. Отдельный датированный снимок не используется. В очереди закрытый шаг получает «закрыт», следующий зависимый шаг, который после этого можно начинать, получает «можно начинать», и у него остаётся имя будущей заявки.

   Запись состояния шага правкой узла не считается. Номер, этап, цель, имя, зависимости и бриф не меняются. Отдельного подтверждения на эту запись нет. Неназванный хвост не добавляется и записывать его не предлагают.

   Ручное исключение — отложен, отменён, заменён, шаг в Конфигураторе — закрытие не затирает. Брифы и общие решения не переписываются.

   Если имя закрытой заявки стоит в нескольких сериях, одиночное закрытие сначала называет серии, само не выбирает и пишет очередь выбранной серии только после выбора одной. Выбор серии на создании само не подставляется. Этот вопрос ставится только при одиночном закрытии.

   Если имя не совпало ни с одним узлом, серию не показывают и карту менять не предлагают.

7. **Display summary**

   Собрать **T-CONFIRM** в чат по правилам **skip-on-empty** и **§3a** `chat-output-budget.mdc`.

   **Обязательная строка (всегда):**
   - `ЗНИ в архиве: openspec/changes/archive/YYYY-MM-DD-<name>/`
   - Если одиночное закрытие совпало с узлом серии — карточка, не одна короткая строка. В ней серия, закрытый шаг и каждый ставший доступным шаг: номер, этап, цель и имя будущей заявки. Шаг, на который ведёт команда разбора, карточка называет всегда, и тогда, когда этот шаг был доступен до закрытия. Остальные открытые шаги занимают по одной строке. Если новых доступных шагов нет, карточка называет серию и закрытый шаг. Команда в такой карточке возможна, если другой шаг серии уже можно начинать. Полная очередь в карточку не входит. Статус в карте руками не ставить. Несколько серий с тем же именем — сначала назвать серии и показать карточку только после выбора одной. Имени нет ни в одном узле — строку про серию не добавлять и карту менять не предлагать.
   - Если в серии можно начинать хотя бы один шаг, в карточке одна команда `/opsx:explore` с именем серии и номером шага с наименьшим номером среди всех таких шагов и приглашение ответить «да». Команда ведёт на этот шаг и тогда, когда он был доступен до закрытия. Разбор в ходе закрытия не начинается: бриф шага не читается, разбор не запускается. «Да» на следующем ходе считается вызовом показанной команды. Любой другой ответ снимает предложение. «Да» относится только к показанной команде разбора. Если таких шагов нет, команды нет.
   - Пакетное закрытие блок серии не печатает.

   **Опциональные строки (только если есть материальный результат):**
   - **Спека:** если на шаге 4 **фактически изменены** файлы `openspec/specs/**/spec.md` — `Спека обновлена: <path>[, <path>…]`. Если delta уже была в main / синхронизация не меняла файлов — **не** выводить.
   - **ADR:** если создан **новый** файл `openspec/adrs/ADR-NNNN*.md` — `ADR: ADR-NNNN[, ADR-MMMM]`. Если только **обновлён** существующий ADR — `ADR: ADR-NNNN (обновлён)`. Если ADR не создавались и не обновлялись — **не** выводить строку ADR.
   - **База знаний:** если шаги 5.5 и 5.5.b сохранили факты — назвать их заголовками, а не только номерами: `База знаний: <заголовок>[, <заголовок>…]`. Если state = `Blocked — taxonomy missing` — actionable строка с `/opsx:knowledge-init` (см. шаг 5.5). Если state = `Rebuild — reindex` — одна строка: «База знаний: список фактов не собран из файлов. Дальше: `/opsx:knowledge-audit --reindex`.» Если в карточке серии уже есть команда разбора, эти две строки называют её и второй строки «Дальше» не добавляют. В предупреждения строку пересборки не класть. Иные состояния Knowledge — **silent**. Строка базы знаний ответа на команду разбора не ждёт. Для обычного закрытия строка с заголовками сохранённых фактов остаётся допустимой частью короткого итога.
   - **Приёмка / force-legacy:** только если был вариант **A** при архивации — коротко: «Приёмочные тесты отмечены при архивации.»; если **`--force-legacy`** или **D** — одна строка: «Архив с принудительным продолжением: непринятые тесты остались в `tasks.md`.»

   **`### Warnings`** — выводить **только** если после фильтра §3a в accumulator остались пункты (например **только** KB-drift из шага 2b). Если пусто — **не** выводить секцию Warnings. Не включать: незакрытые задачи, пустой дифф маркеров, отсутствие KB-отчётов, Deferred/Declined Knowledge, незапуск invariant-extraction, предложение пересобрать список.

**Output On Success**

```
## Архивация выполнена

ЗНИ в архиве: openspec/changes/archive/YYYY-MM-DD-<name>/
[Карточка серии: серия, закрытый шаг, ставший доступным шаг, команда разбора и приглашение ответить «да»]  ← только одиночное закрытие шага серии; пакет блок серии не печатает
[Спека обновлена: <paths>]  ← только если были правки main spec
[ADR: ADR-NNNN …]           ← только если созданы/обновлены
[База знаний: <заголовки сохранённых фактов> …]     ← только Saved шагов 5.5 и 5.5.b, заголовками; или строка про отсутствие словаря; или одна строка пересборки списка. Если в карточке уже есть команда разбора, строки словаря и пересборки называют её без второй строки «Дальше»
[Приёмка / force-legacy — одна строка при необходимости]

### Warnings
- … ← только KB-drift или иные остаточные actionable пункты; иначе секцию опустить
```

**Guardrails**
- Always prompt for change selection if not provided (step 1 only)
- Use artifact graph (`openspec status --json`) for completion checking
- **Don't block archive** на soft-gates; hard blockers — шаги 3.2 (дисбаланс маркеров), 3.5 (карточка + **3a self-achievable gate** — вариант A запрещён при недостижимом Primary), 3.6 (phantom по принятому scope), внутренний verify 2a при блокерах.
- **EXCEPTION (slice mode, step 3.5):** при любой приёмочной задаче среза (`S<N>.accept` или legacy `S<N>.T<M>`) = `[ ]` — **pause** до **AskQuestion**: варианты **A** (отметить `[x]` и продолжить при готовых срезах), **B/C** (стоп), **D** / **`--force-legacy`**. Флаг **`--force-legacy`** в команде обходит карточку.
- **Recommended actions are automatic:** delta spec sync when merge is needed; ADR extraction for all ADR-worthy decisions from `reports/architecture-*.md`
- Preserve `.openspec.yaml` when moving to archive (it moves with the directory)
- Use `openspec-sync-specs` approach (agent-driven) whenever sync runs
- If delta specs exist, always run the sync assessment **без вывода сводки в чат** (шаг 4); при необходимости — файл в `reports/`.
- Уже закрытые заявки, в том числе закрытые 16 и 17 декабря, этим шагом не переносятся и повторно не извлекаются.
