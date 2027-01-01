---
name: review
description: Full code review by request context (module, files, extension) with optional fix via writer and reviewer. APPLY GATE exception — см. .cursor/rules/1c-halt-triggers.mdc (секция APPLY GATE).
license: MIT
compatibility: Delegates to onec-code-reviewer (prompt_contract_version=4), onec-code-writer, onec-code-simplifier, onec-code-explorer, onec-code-architect. Requires Task tool.
metadata:
  author: project
  version: "2.3"
  expected_reviewer_prompt_contract_version: 4
---

Провести полное подробное ревью кода в объёме по контексту запроса пользователя, делегировать ревью **onec-code-reviewer**, сохранить отчёт, затем по подтверждению пользователя передать замечания **onec-code-writer** для устранения с обязательным повторным ревью (макс. 2 итерации).

**Input**: объём ревью — шаги 1.1–1.2, второй процедуры объёма здесь нет. Путь к модулю (`.bsl`), каталог, список файлов, имя расширения, имя ЗНИ (каталог `openspec/changes/<name>`), «текущий файл». Без аргументов при живой заявке объём — модули заявки, не все незакоммиченные модули.

**Памятка заказчика (вызов, примеры, отличия `/review` vs `/release-review`):** [`.cursor/docs/review-guide.md`](../../docs/review-guide.md).

**Входы:** `/review` — операционное ревью (этот skill, `release_mode=false`). `/release-review` — предрелиз (`release_mode=true`; команда [`.cursor/commands/release-review.md`](../../commands/release-review.md)).

**Флаги (`/review` only):** `--full` (полное ревью, отключить light-review triage).

**Review Focus Level:** `full` — ревью всего указанного кода в файлах; `diff-focused` — замечания только в изменённых процедурах/функциях и `[module-level]` участках (см. шаг 1.5 и `onec-code-reviewer.md`, Review Boundaries).

**Ключевая идея:** оркестратор собирает **evidence** (scope, границы, линтер, история, whitelist проекта, architectural context). Ревьювер — владелец вердиктов **severity/kind/action/risk** (и эмит `QualityFlag` / `Disposition=needs-confirm|open`). Финальные `as-designed` / `queue-fix` / `deferred` пишет **оркестратор** после шага 4.5. AP-каталог — единственный источник истины для AP-правил (см. `.cursor/rules/bsl-antipatterns.mdc`).

---

## Шаг 0. Флаги и `release_mode`

Зафиксировать до резолва scope:

| Переменная | Условие |
|---|---|
| `release_mode` | `true` — команда `/release-review`; `false` — `/review` |
| `full_review` | `true`, если `--full` **или** `release_mode` |
| `review_mode` | `full-extension` — `/release-review` без change; `change-scoped` — `/release-review` + change; иначе — по таблице 1.2 |
| `extension_name` | имя папки cfe (из аргументов или контекста) |
| `change_name` | имя каталога change при `change-scoped` |

При `release_mode`: первая строка шага 1.1 — «Предрелизное ревью: <scope>, файлов: N. Если scope другой — скажите.»

---

## Шаг 1. Resolve scope (со smart defaults)

Определить scope по **приоритету** (первое совпадение из контекста запроса пользователя). Зафиксировать **`review_focus`** глобально и/или **пофайлово** (см. шаг 1.5).

### 1.0 Приоритет `/release-review` (`release_mode`, до таблицы 1.2)

Если `release_mode = true` и нет имени расширения и нет имени заявки — прогон не начинается. Показать три формы вызова: расширение, расширение и заявка, только заявка.

Если `release_mode = true` и аргумент есть:

| Ввод | Действие | `review_focus` |
|---|---|---|
| Расширение без change (`/release-review <ext>`) | Glob все `*.bsl` в `src/*/cfe/<ext>/`; `extension_all_bsl` = полный список | `full` |
| Расширение + change (`/release-review <ext> <change>`) | Шаг **1.3a** (change-scoped resolver); Tier 1 = `target_files` | `diff-focused` |
| Только change без расширения | Валидировать change; resolver 1.3a; cfe из путей в `target_files` | `diff-focused` |

После резолва — шаг **1.3c** (`extension_all_bsl` для Tier 2). Light-review (1.4) **не применять**.

### 1.1 Smart defaults

После чтения этого навыка и определения охвата первая строка ответа называет охват и число файлов:
> «Ревью: <scope: дифф .bsl / файл / расширение> в <change / ветке>, файлов: N. Если scope другой — скажите.» (подставить актуальный scope). Без «Понял» / acknowledgement (см. `chat-output-budget.mdc` § No Acknowledgement).

Вместо AskQuestion при неоднозначности — применить следующие правила:

1. **Активный change + непустой git diff `.bsl`:**
   - Если в контексте сессии виден активный change (`openspec/changes/<name>/` существует, пользователь ведёт ЗНИ) И `git diff --name-only HEAD` ∪ `--cached` содержит `.bsl`-файлы — **default scope = модули заявки** (`change-scoped diff-focused`), не все незакоммиченные модули.
   - НЕ задавать AskQuestion; вывести явное уведомление пользователю:
     > «Ревью по заявке «<name>»: изменённые модули, файлов: N. Другой охват — напишите.»
   - Если пользователь следующим сообщением не переопределил scope — продолжать с defaults.
2. **Неоднозначность без change и без diff:** AskQuestion (fallback, как в таблице ниже).

### 1.2 Таблица резолва

| Вход пользователя | Действие | `review_focus` |
|-------------------|----------|----------------|
| **Явные пути** к `.bsl` или каталогу | Нормализовать относительно корня репо; для каталога — все `*.bsl` под ним (Glob). | `full` |
| **Текущий/открытый файл** («ревью этого модуля», `review current file`) | Путь из IDE; файл должен быть `.bsl`. | `full` |
| **Расширение** (имя папки cfe или «ревью расширения X») | карточка проекта по обходу `.cursor/rules/1c-agent-delegation.mdc` → пути cfe; файла нет — ревью не останавливается, пути не выдумываются; Glob `*.bsl` в каталоге расширения. | `full` |
| **Имя ЗНИ / каталог change** (`openspec/changes/<name>`, `.../archive/<name>`, или явное имя в тексте) | Валидировать `tasks.md`. Список файлов: задачи `[x]`, пути из `` `src/...bsl` `` + наследование «тот же файл» в секции `##`. При пустом списке — git-fallback по slug. | `diff-focused` |
| **Без аргументов, активный change и непустой git diff** | Smart default (1.1 п.1). | `diff-focused` |
| **Без аргументов, нет active change, есть git diff** | `git diff --name-only HEAD` ∪ `git diff --name-only --cached`, оставить `.bsl`. | `diff-focused` |
| **Без аргументов, scope неясен, git diff пуст** | **AskQuestion** — указать файл/каталог, расширение, имя ЗНИ или подтвердить полное ревью с явным scope. | — |

**Валидация:** пути существуют, расширение `.bsl`. Исключить удалённые-only файлы из списка ревью.

**Итог шага:** список путей к `.bsl` + для каждого файла черновик режима (`full` | `diff-focused`); окончательно уточняется в шагах 1.4–1.5.

### 1.3a Change-scoped resolver (только `release_mode` + change)

Построить списки с provenance:

- **`target_files`** — `.bsl` внутри выбранного cfe; Tier 1 и mandatory evidence.
- **`reference_files`** — `.bsl` вне cfe; read-only context, findings запрещены.
- **`doc_files`** — markdown/spec; не в BSL reviewer.
- **`ambiguous_files`** — пути без однозначного `src/`.

**Источники (приоритет):** `reports/architecture-*.md` (`scope.files`) → `tasks.md` (`[x]`, backticks) → `design.md` (backticks) → git fallback по slug change.

**Suffix matching:** для путей без `src/` — `Glob **/<suffix>`; 1 hit → resolve; >1 или 0 → `ambiguous_files`.

**Scope Preview:** если `target_files` пуст **или** `ambiguous_files` не пуст — **AskQuestion**:

> Объём ревью не собран однозначно: в цели N файлов, рядом M, неясных K ([список]). Ответ выбирает, что читать. Продолжить — только ясные файлы цели. Полное расширение — все модули расширения. Остановиться — ревью не начинается.

Если всё однозначно — продолжить без вопроса. Затем шаг 1.5 для `target_files` (Review Boundaries).

### 1.3c `extension_all_bsl` (только `release_mode`)

Glob `src/*/cfe/<extension>/**/*.bsl`. При `full-extension` — Tier 1 и Tier 2; при `change-scoped` — Tier 2 only (Tier 1 = `target_files`).

---

## Шаг 1.4. Light-review триаж

Выполнять ПОСЛЕ шага 1 и ДО шага 1.5 для `diff-focused` сценариев. Цель — не гонять Phase 0 / Phase 2.5 / Phase 2.6 Identity / Hardcode Audit / AP-пасс на тривиальных правках.

### Алгоритм

Для каждого файла в scope собрать unified diff (как в 1.5.1). Классифицировать изменения:

1. **Whitespace-only** — отличия только в пробелах/табах/пустых строках.
2. **Comment-only** — изменены только комментарии (строки `//`).
3. **Rename-only** — единый find-replace идентификатора (имя переменной/параметра) без изменения структуры/логики.

Если объединение всех файлов batсh попадает **целиком** в (1 ∪ 2 ∪ 3) — предложить light review.

### Решение

- **`release_mode = true`** — пропустить шаг 1.4 целиком (как при `--full`).
- **Активный `--full` флаг пользователя** (явное указание «полное ревью» / «не сокращай») — игнорировать триаж, идти в обычный flow.
- **Default** (без `--full`): применить light review без AskQuestion; уведомить:
  > `Trivial diff detected (<whitespace/comments/renames>). Light review: linter + whitelist check only. Use /review --full to override.`

### Light review scope

- Выполнить шаг 1.8 (Linter pass) — обязательно.
- Выполнить чтение whitelist из project.md (шаг 1.6).
- Выполнить шаг 1.9 (Identifier Hygiene pass) — **обязательно для rename-only diff**: латиница в новом имени (AP-031) не должна молча пройти при тривиальном переименовании.
- Выполнить шаг 1.10 (Comment Hygiene pass) — **обязательно для comment-only diff**: латиница в `//`/JSDoc (AP-054) не должна молча пройти при тривиальной правке комментариев.
- Пропустить шаги 1.5 (procedure mapping не нужен для простых diff), 2–3 (агент не вызывается).
- Отчёт (шаг 4) — короткая сводка: «Light review; линтер: N диагностик; whitelist: K нарушений; Identifier Hygiene: L кандидатов; Comment Hygiene: M кандидатов».
- Если линтер, whitelist-, Identifier Hygiene- или Comment Hygiene-проверка нашли проблемы — эскалировать: AskQuestion «В коротком просмотре нашлись замечания. Полное ревью читает модуль целиком и может найти ещё. Переключиться в полное ревью или оставить короткий просмотр?»

Если триаж НЕ сработал — продолжать стандартный flow с шага 1.5.

---

## Шаг 1.5. Diff extraction и procedure mapping (при `diff-focused`)

Выполнять для файлов, которым назначен **`diff-focused`**. Для **`full`** — шаг пропустить.

### 1.5.1 Baseline для `git diff`

1. **Рабочее дерево (без аргументов, есть незакоммиченные `.bsl`):** объединение `git diff HEAD -- <file>` и `git diff --cached -- <file>`. Baseline: `working tree vs HEAD (+ index)`.
2. **Ветка ≠ основной:** определить основную: `main` → `master` → `origin/main`. `BASE=$(git merge-base <main> HEAD)`; `git diff $BASE..HEAD -- <files>`. Baseline: `merge-base <main>..HEAD = <hash>`.
3. **На основной ветке + scope по ЗНИ:** slug из имени change; `git log --oneline --grep="<slug>"`; диапазон `git diff <parent>^..HEAD -- <files>`; если коммиты не найдены — fallback п.4.
4. **Fallback:** `git log --oneline -10 -- <file>`; **AskQuestion** выбрать baseline-коммит или перейти на `full` с предупреждением.
5. **Пустой diff при ненулевом списке:** предложить `full` по этим файлам или уточнить baseline (п.4).

### 1.5.2 Новый файл в diff

Если для файла `new file mode` / `from /dev/null` — `per_file_focus = full`; в `## Review Boundaries`: `Focus: full`.

### 1.5.3 Извлечение номеров строк в текущей версии

Из unified diff для каждого файла собрать множество номеров строк **новой** версии (префикс `+`, не считая `+++`). Учитывать `@@ -a,b +c,d @@`.

### 1.5.4 Маппинг на процедуры BSL

Прочитать файл; найти границы методов regex: `^\s*(Процедура|Функция)\s+(\w+)` / `^\s*КонецПроцедуры|КонецФункции\b`. Каждую изменённую строку отнести к процедуре или `[module-level]`.

**Результат по файлу:** список `{kind, name, startLine, endLine}` + опционально `[module-level]` диапазоны.

### 1.5.5 Сборка секции `## Review Boundaries`

Вставить в промпт ревьювера (перед `## Reasoning focus`):

```markdown
## Review Boundaries

Focus: diff-focused
Baseline: <baseline-description>

File: <path>
Target Procedures:
- <name> (lines <start>-<end>)
- [module-level] (lines <start>-<end>)

File: <path2>
Focus: full (new file)
```

---

## Шаг 1.6. Project constraints (evidence)

**Чтение:** baseline `.cursor/docs/marker-canon.md` (CRC, zero-config) + карточка проекта по обходу `.cursor/rules/1c-agent-delegation.mdc` (whitelist overlay). Файла нет — ревью не останавливается, overlay пуст. Механические grep-проходы перенесены в агент (AP-040..AP-054, Phase 2 «Release-hygiene pass»). Whitelist exempt **removal** only; AP-053 content — в Phase 2 reviewer.

### 1.6.1 Whitelist и обязательный контроль

Прочитать `.cursor/docs/marker-canon.md` (baseline). Карточка проекта — по обходу `.cursor/rules/1c-agent-delegation.mdc`. Файл есть — секция **«Форматы и соглашения по комментариям BSL»**, таблицы **Whitelist предрелиза** и **Обязательный контроль** (project overlay). Файла нет — ревью не останавливается, overlay-таблицы пусты, строгая гигиена. Whitelist exempt AP-040 **removal**; содержимое domain_label — AP-053 (baseline marker-canon). Если секции project нет — overlay-таблицы пусты, строгая гигиена.

**Памятка по колонкам и слоям:** [.cursor/docs/bsl-comment-formats-project.md](../../docs/bsl-comment-formats-project.md), [.cursor/docs/marker-layers-guide.md](../../docs/marker-layers-guide.md), [.cursor/docs/marker-canon.md](../../docs/marker-canon.md).

Результат передать в бриф шага 2 как `## Whitelist & Mandatory Controls (marker-canon + project.md)` — две overlay-таблицы целиком + scope globs + ссылка на marker-canon baseline.

### 1.6.2 Обязательный контроль (regex-based rules)

Если в п.1.6.1 таблица **«Обязательный контроль»** содержит строки с непустым **Regex допустимой строки** — оркестратор может выполнить проверку как evidence (не заменять ревьювера). Алгоритм mandatory control: regex из `project.md` § «Обязательный контроль» на первой значимой `//` после `#Вставка`. Результаты — блок `## Mandatory Control Signals (evidence)`:

```markdown
## Mandatory Control Signals (evidence)

| Rule ID | File:Line | Observed | Expected (regex) |
|---------|-----------|----------|------------------|
| DIR-001 | X.bsl:12 | // стандарт... | ^//\s*Required:\s*.+$ |
```

Ревьювер обязан для каждой строки выдать confirm/dismiss/reclassify.

**Прочие grep-эвристики (kebab-case, жаргон, log-literal, empty methods) оркестратор НЕ выполняет** — кроме **Identifier Hygiene** (шаг 1.9). Остальное делегировано агенту (AP-040..AP-045 + AP-031 naming в Phase 0/1c) с использованием Intent Map / Contract Map.

---

## Шаг 1.8. Linter / LSP pass (evidence, не findings) — S9

Выполнить ДО вызова ревьювера. Собрать статические диагностики как **сигналы** (reviewer решает, что с ними делать).

### Инструменты (порядок предпочтения)

1. `user-1c-syntax-checker-syntaxcheck(code)` для каждого `.bsl` в scope (с учётом Review Boundaries — можно передавать усечённый фрагмент или весь файл).
2. `user-1c-code-checker-check_1c_code(code, check_type)` для logic checks.
3. `bsl_lsp_diagnostics` (если BSL LSP доступен в сессии) — платформенная диагностика.
4. Fallback: `ReadLints` по изменённым файлам (Cursor-native).

### Обработка

- Если инструменты недоступны (LSP офлайн, linter не найден) — gracefully degrade: в промпт ревьювера вставить `## Linter Signals (evidence)` с комментарием `Linter unavailable: <reason>`. В Summary отчёта — warning.
- Если инструмент выдал диагностики — агрегировать в единый блок:

```markdown
## Linter Signals (evidence)

| # | Tool | File:Line | Severity (tool) | Message | Suggested AP/Category |
|---|------|-----------|-----------------|---------|-----------------------|
| 1 | syntax-checker | X.bsl:45 | error | Unclosed НачатьТранзакцию | AP-015 |
```

- Блок передаётся ревьюверу. Ревьювер в **Phase 1b** (`.cursor/docs/standard/reviewer-checks.md` § Phase 1b: BSL Linter Signals Gate) обязан обработать каждую in-scope диагностику: по умолчанию **confirm → MUST_FIX**; dismiss только с явной причиной (`out-of-scope`, `false-positive`, `pre-existing-unchanged`). **Запрещено** откладывать in-scope warning на prerelease («погасим техдолг позже»).

**Важно:** оркестратор НЕ переводит сигналы в findings и не выставляет Action — это работа ревьювера (единый источник вердиктов — S3 принцип). Оркестратор **обязан** передать warnings в блоке evidence, не отфильтровывая их.

---

## Шаг 1.9. Identifier Hygiene pass (Naming Provenance — evidence, не findings)

Выполнить **после** шага 1.8, **до** вызова ревьювера. Алгоритм — **SSOT:** `.cursor/rules/1c-writer-pipeline.mdc` § IDENTIFIER HYGIENE CHECK. Детектор **латиницы в идентификаторе** (AP-031, семейство Export Language вместе с AP-054) — не словарь стоп-слов; allow-list закрыт по построению.

### Входные параметры

- **Scope:** идентификаторы на новых `+`-строках writer-diff **и** (шаг 2b pipeline) все идентификаторы тел процедур/функций с ≥1 изменённой строкой в diff; full-file — in-scope файлы из Review Boundaries.
- Ticket/slug/blocklist — **необязательное усиление**, не основа: основа — латиница в имени вне allow-list (работает и без change-контекста).

### Обработка

- Выполнить grep по алгоритму pipeline (объявления процедур/функций, `#Область`, **переменные и параметры**, ключи ДопСвойств; детектор латиницы; allow-list).
- Агрегировать в блок **`## Naming Signals (evidence)`** — всегда передавать reviewer (кандидаты / «не найдено» / `Identifier scan skipped: no diff`).
- Оркестратор **не** создаёт findings — только evidence (аналог шага 1.8).

```markdown
## Naming Signals (evidence)

| # | File:Line | Match | Class | Scope | Suggested |
|---|-----------|-------|-------|-------|-----------|
| 1 | Module.bsl:824 | БылиPreMatrixОтмены | variable | touched-procedure | AP-031 MUST_FIX |
```

Если кандидатов нет: `Identifier scan: латинских кандидатов не найдено (N файлов). НЕ заменяет доменный тест ревьювера.`

- Блок — **подсказка**, не вердикт. Ревьювер в **Phase 1c** обрабатывает кандидаты (по умолчанию **confirm → AP-031 MUST_FIX**; dismiss с причиной `metadata-name`/`code-prefix`/`protocol`/`false-positive`/`pre-existing-unchanged` **только если процедура не менялась в diff**; **`design term` недопустим**) **и** таблицы `New identifiers` + `Touched-scope identifiers` (domain test).
- **Запрещено** в промпте reviewer: «pre-existing — skip naming», «новых идентификаторов нет → naming OK» для legacy в изменённых процедурах.

**Важно:** «scan clean» НЕ означает «именование OK». Оркестратор передаёт evidence без фильтрации совпадений (кроме исключений pipeline); финальный вердикт по именованию — за ревьювером.

---

## Шаг 1.10. Comment Hygiene pass (evidence, не findings)

Выполнить **после** шага 1.9, **до** вызова ревьювера. Алгоритм — **SSOT:** `.cursor/rules/1c-writer-pipeline.mdc` § COMMENT HYGIENE CHECK. Детектор **латиницы в прозе комментариев и JSDoc** (AP-054) — не словарь стоп-слов; allow-list полон по построению. Работает **без** `openspec/project.md` (встроенный allow-list); project.md только расширяет.

### Входные параметры

- **Scope:** изменённые `.bsl` из writer-diff (apply) или in-scope файлы из Review Boundaries (full-file / Mechanical).

### Обработка

- Выполнить grep по алгоритму pipeline: строки `//` (вкл. JSDoc-шапки и тело блоков `+++`/`---`), убрать backtick-фрагменты и синтаксис маркера, найти латинские слова `[A-Za-z]{2,}`, отфильтровать allow-list (backtick-идентификатор, протокол, имя веб-сервиса, имя продукта, TODO/FIXME).
- Агрегировать в блок **`## Comment Hygiene Signals (evidence)`** — всегда передавать reviewer (clean / matches / `Comment Hygiene scan skipped: no diff`).
- Оркестратор **не** создаёт findings — только evidence (аналог шага 1.9).

```markdown
## Comment Hygiene Signals (evidence)

| # | File:Line | Match | Context | Suggested |
|---|-----------|-------|---------|-----------|
| 1 | Module.bsl:407 | eligibility | JSDoc | AP-054 MUST_FIX |
```

Если совпадений нет: `Comment Hygiene Signals: clean (N files scanned)`.

- Блок передаётся ревьюверу. Ревьювер в **Phase 1d** (`.cursor/docs/standard/reviewer-checks.md` § Phase 1d: Comment Hygiene Gate) обрабатывает каждую строку: по умолчанию **confirm → AP-054 MUST_FIX**; dismiss только с явной причиной (`code-identifier`, `protocol`, `web-service-name`, `product-name`).
- Транслит-слэнг и непрозрачный термин кириллицей — **семантический** слой ревьювера (Category 9), не grep.

---

## Шаг 2. Контекст для ревьювера

Сформировать бриф:

- **Version contract (S13):** в начало промпта вставить `expected_reviewer_prompt_contract_version: 4` (значение из frontmatter скилла). Ревьювер сверяет с `prompt_contract_version` в своём frontmatter; несовпадение → warning в отчёт.
- Список файлов.
- Стандарты: `.cursor/docs/1c-coding-standards.md`.
- Задача:
  - **`release_mode = false`:** «Полный подробный ревью. Без `mode=prerelease`.»
  - **`release_mode = true`:** «Предрелизное ревью. **mode=prerelease**. Category 12 Release Readiness (`.cursor/docs/standard/reviewer-checks.md` §12). Эскалация severity по AP-каталогу. Release-hygiene AP-040..AP-045.»
  - При `diff-focused`: «Соблюдать `## Review Boundaries` (замечания только в границах).»
- **Whitelist & Mandatory Controls (from project.md)** — блок из шага 1.6.1.
- **Mandatory Control Signals (evidence)** — блок из шага 1.6.2 (если есть).
- **Linter Signals (evidence)** — блок из шага 1.8 (всегда, даже если пусто / unavailable).
- **Naming Signals (evidence)** — блок из шага 1.9 (всегда: кандидаты / «не найдено» / skipped); подсказка, не вердикт.
- **Prior Findings History (S8)** — см. блок ниже.
- **Architectural Context** — см. блок ниже.
- **Review Boundaries** — при `diff-focused` (шаг 1.5), только для файлов батча.
- **Resolved Contracts** — при повторном прогоне после Investigation Loop (шаг 3.5).
- **Base-файл для &ИзменениеИКонтроль:** если в scope есть файлы с этой аннотацией, карточка проекта по обходу `.cursor/rules/1c-agent-delegation.mdc` (секция «Структура репозитория»), подставить cf-путь в пару к cfe-пути. Файла нет — ревью не останавливается, пути не выдумываются. Передать в промпт: «Base-файл: <путь>» для каждого такого файла (EXTENSION GATE из `1c-writer-pipeline.mdc`).

### 2.1 Prior Findings History

Цель — дать ревьюверу видеть повторяющиеся замечания.

1. Определить `scope-slug` (совпадает с именем сохраняемого отчёта из шага 4).
2. Glob:
   - `openspec/changes/*/reports/review-<scope-slug>-*.md`
   - `openspec/changes/archive/**/reports/review-<scope-slug>-*.md`
   - `temp/reports/review-<scope-slug>-*.md` (если temp/ входит в репо)
3. Отфильтровать по дате ≤ 90 дней (mtime файла).
4. Из каждого отчёта извлечь список findings (таблица или нумерация; парсить секцию `## Findings`).
5. Передать в промпт блок:

```markdown
## Prior Findings History

Отчёты ≤ 90 дней по тому же scope. Ревьювер обязан для каждого совпадающего finding (по file:Anchor:AP-NNN) добавить tag `recurrent` и применить эвристику risk model (scope up, confidence ≥ 0.9).

### Отчёт: <путь/имя файла> (<дата>)

| # | AP | Procedure | Anchor | Action | Severity | Status |
|---|----|-----------|--------|--------|----------|--------|
| 1 | AP-015 | ЗаписатьДокументы | НачатьТранзакцию(); | MUST_FIX | CRITICAL | unknown |
```

Если отчётов нет — блок не вставлять (или вставить `## Prior Findings History — none`).

### 2.2 Architectural Context

- Если ревью в рамках ЗНИ (`openspec/changes/<name>`): прочитать `design.md` и `reports/architecture-*.md`. Передать в промпт как `## Architectural Context` (сокращённо или целевой раздел).
- **Framing (обязательно в промпте):** контекст намерения для Intent/Contract Map и поиска design-prescribed / contradiction; **соответствие design ≠ PASS по качеству**; skeptic stance к цитатам постановки.
- **External Contract (change-scoped):** если есть `debug.md` § `## External Contract Ledger`, передать **только** записи, чьи `EC-*` пересекают scope ревью (затронутые файлы / сценарии): ожидаемое `assertion`, объявленные оси, `parity` и подтверждённые отличия. Весь реестр не перечитывать. Секции нет — текущий контракт промпта без дополнительного блока. Цитата design **не** становится автоматическим подтверждением качества.
- Если ЗНИ нет — блок пропустить.

---

## Шаг 3. Делегирование ревью

> Task Pre-call Checklist — `.cursor/rules/tool-name-guard.mdc` (subagent_type из списка; `model` — по `.cursor/rules/model-selection.mdc`).

### Шаблон промпта

| `release_mode` | Шаблон |
|---|---|
| `false` | «Reviewer (ревью кода)» — `.cursor/skills/1c-agent-patterns/reviewer.md` |
| `true` | «Reviewer (предрелиз)» — тот же файл |

Вызвать **Task**(`subagent_type="onec-code-reviewer"`) с промптом по выбранному шаблону:

- Файлы: список из шага 1 (для батча — подмножество).
- `expected_reviewer_prompt_contract_version`: 4.
- **`release_mode = true`:** явно **`mode=prerelease`** в промпте; Category 12; release-hygiene focus.
- **`release_mode = false`:** **не** передавать `mode=prerelease`.
- Диагностики линтера: блок **`## Linter Signals (evidence)`** из шага 1.8 (все severity, включая warning; не сокращать до «линтер чист»).
- Identifier Hygiene: блок **`## Naming Signals (evidence)`** из шага 1.9 (кандидаты / «не найдено» / skipped); подсказка ревьюверу, не финальный вердикт по именованию.
- Whitelist / Mandatory: блоки из шага 1.6.
- Prior Findings History: блок из шага 2.1 (если есть).
- Architectural Context: из шага 2.2 (если есть).
- Review Boundaries: из шага 1.5 (при `diff-focused`).
- Reference Files (только `change-scoped`): read-only context, findings запрещены.
- Base-файл(ы): из шага 2 для файлов с &ИзменениеИКонтроль.
- Resolved Contracts: при повторном прогоне.

**Батчи:** >5–8 файлов — разбить. При **`release_mode = true`** — группы A (object/manager/common), B (`ВызовСервера`/`Глобальный`), C (`Forms/*/Module.bsl`); A >5 → A1/A2 по 3–5 файлов. Для каждого батча — отдельный `## Review Boundaries`. Итоговый список findings — объединение с дедупликацией (шаг 4 S14).

### 3.2 Tier 2 — архитектурный explorer (только `release_mode`)

Параллельно с шагом 3.1 (или после первого батча): **Task**(`subagent_type="onec-code-explorer"`) по шаблону «Explorer — deep-analysis» из `.cursor/skills/1c-agent-patterns/explorer.md`:

- Scope: **`extension_all_bsl`** (все `.bsl` расширения).
- Промпт: архитектурный анализ расширения; `mode=prerelease`; findings `kind=architecture`.
- Результат объединить с Tier 1 в шаге 4 (дедупликация S14).

**Risk Surfacing (release):** в слоте «Что важно» — при `change-scoped`: «Tier 2 покрыл всё расширение; изменения вне `target_files` не блокеры релиза для Tier 1».

### 3.1 Version contract check

После ответа агента: если в самом ответе ревьювер явно сообщил `prompt_contract_version mismatch` или ревьювер пометил, что не поддерживает переданные блоки — записать warning в Summary отчёта, продолжить работу (не падать).
**Honest Subagent Handling:** Если Task завершился ошибкой (`failed`) или был прерван пользователем (`interrupted-by-user`) — следовать протоколу `chat-output-budget.mdc` §5: явно назвать состояние, не придумывать диагноз, предложить retry/fallback.

---

## Шаг 3.5. Investigation Loop (multi-iteration, S11)

1. **Парсинг:** искать `## Investigation Request` в выводе ревьювера. Нет секции → пропустить шаг.
2. **Если есть:**
   - Извлечь таблицу (Метод, Контекст, Что нужно определить).
   - Вызвать **Task**(`subagent_type="onec-code-explorer"`) по шаблону «Explorer — contract resolution (deep)». Передать всю таблицу.
   - Explorer возвращает `## Resolved Contracts`.
3. **Сохранение артефакта:**
   - Активный change: `openspec/changes/<id>/reports/resolved-contract-<scope-slug>-YYYY-MM-DD[-iter<N>].md`.
   - Без change: `temp/reports/resolved-contract-<scope-slug>-YYYY-MM-DD[-iter<N>].md`.
4. **Повторное ревью:** `onec-code-reviewer` — тот же scope + `## Resolved Contracts` + `## Review Boundaries`. Промпт: «Повторное ревью с Resolved Contracts. Секцию Investigation Request НЕ включать **или** включить только для ненайденных контрактов.»
5. **Лимит итераций:** `max_iterations = 3` (reviewer → explorer → reviewer считается 1 итерацией). Если на итерации `k` ревьювер снова выдал непустой `## Investigation Request` — повторить цикл до `max_iterations`.
6. **Termination:** если после `max_iterations` остались нерезолвленные контракты:
   - В итоговом отчёте — секция `## Remaining Unresolved Contracts` (таблица из последнего Investigation Request).
   - Writer получает эти точки как риски с понижением `confidence` (эвристика: confidence ≤ 0.5, blast_radius проекция зависит от операций).
**Honest Subagent Handling:** Любые сбои explorer в цикле обрабатываются по §5 (failed/interrupted-by-user).

### Сохранение промежуточных отчётов

Каждая итерация ревью — отдельный файл: `review-<scope-slug>-YYYY-MM-DD-iter<N>-initial.md` (до investigation) и без `-initial` (после). Итоговый = последний.

---

## Шаг 4. Отчёт (split: main + reasoning appendix, с дедупликацией)

### 4.1 Парсинг ответа ревьювера

Ответ агента состоит из двух секций:

- `## === MAIN REPORT ===` ... (Summary + Findings + опционально Investigation Request / Unverified API / Remaining Unresolved Contracts / Elegance Score).
- `## === REASONING APPENDIX ===` ... (Intent Map, Contract Map, Knowledge Assessment, Evaluation Checklist, Попытка Audit Table, Defensive Checks Table).

Разделить на два артефакта.

### 4.2 Дедупликация findings

Ключ: `(file, anchor_hash, ap_id)`, где:
- `file` — нормализованный относительный путь от корня репо.
- `anchor_hash` — SHA-1 от нормализованного Anchor (trim, lowercase пробелов, убрать лишние пробелы).
- `ap_id` — `AP-NNN` из finding; если finding не AP-based (Phase 0 TYPE или release-hygiene TAG) — использовать сам тег как ключ (например `Phase0-KNOWLEDGE_DEFICIT`, `release-hygiene-AP-040`).

При дубликатах — оставить finding с большим `risk_score`; в сохраняемый отчёт добавить помёту `merged from batch <K>`. Для findings без `risk_score` (теоретически невозможно после S2) — по severity desc, далее — alphabetical.

### 4.3 Сохранение

- **Main report:** 
  - Активный change: `openspec/changes/<id>/reports/review-<scope-slug>-YYYY-MM-DD.md`.
  - Иначе: `temp/reports/review-<scope-slug>-YYYY-MM-DD.md`.
- **Reasoning appendix:**
  - `<тот же каталог>/review-<scope-slug>-YYYY-MM-DD-reasoning.md`.
- В Summary main report — ссылка на appendix.
- Если выполнялся Investigation Loop — путь к `resolved-contract-*.md` в Summary.
- **`## Explain scope` (обязательно в конце main report):** machine-readable охват обработанного `.bsl` для `/opsx:explain`. Формат:

  ```markdown
  ## Explain scope (handoff)

  - source: review
  - change: <name|none>
  - focus: diff-focused | full
  - files:
    - path: src/.../Module.bsl
      procedures: [Имя1, Имя2]   # опц., желательно
  - report: <path этого main report>
  ```

  Список `files` — из фактического scope ревью (шаг 1). Отдельный `temp/explain-handoff-*.md` **не** создавать.

### 4.4 Сводка пользователю (4-слотная карточка)

Вместо техничной сводки вывести в чат компактную карточку (см. `chat-output-budget.mdc` §5):

1. **Что отрецензировано** — UX-формулировка scope (модуль / файлы / расширение / ЗНИ).
2. **Итог** — топ-3 находки в пользовательском языке + общее число (без severity-меток в заголовках).
3. **Что важно** (Risk Surfacing) — «не покрыто этим ревью»: при `diff-focused` — неизменённый код, при `light review` — Phase 0 / Phase 2.5 / Phase 2.6 / AP-пасс, при mismatch контракта ревьювера — затронутые findings.
4. **Куда дальше** — одна команда по приоритету:
   - открытый MUST_FIX ask или нужен `/opsx:extend` → **только** устранение / extend (explain **не** занимает этот слот);
   - иначе при подходящем scope (несколько `.bsl` / ≥2 логических точек / после fix-цикла; **`release_mode`** — почти всегда, с намёком на рамку) → MAY предложить `/opsx:explain @<main-report-path>`;
   - trivial light-review одного файла без findings → propose explain **не** обязателен (мягкий hint допустим);
   - иначе: archive / «только отчёт».
   - При **`release_mode`:** если есть ARCH-findings или MUST_FIX scope/design — `/opsx:extend <change> --from-review <main-report-path>`; иначе устранение через writer или «только отчёт» (+ explain по правилу выше, если слот свободен).
   - Вторичная строка «также можно `/opsx:explain @…`» — **только** после выбора/отказа от primary (fix/extend), не вместо него.

Полный отчёт (счётчики CRITICAL/HIGH/MEDIUM/LOW, разделение CODE/ARCHITECTURE) остаётся в `reports/review-<scope-slug>-YYYY-MM-DD.md` и appendix.

---

## Apply-контур: авто-исправление ревью (полная процедура)

Носитель полной процедуры. Always-apply якорь минимума — `1c-agent-delegation.mdc` (лимит 2 итерации; apply-reviewer; поверхность). Этот скилл — не входной протокол `/opsx:apply`; apply читает якорь в delegation. Финальный disposition as-designed / queue-fix — шаг 4.5.

Все кодовые замечания (critical/high/medium/low) **кроме carve-out weak / design-prescribed / agreement-override** → автоматически writer с замечаниями → повторный reviewer. Макс. 2 итерации — согласовано с Phase 7 агента writer.
Архитектурные замечания (новый объект, API, структура хранения, RLS) → СТОП, к пользователю.

**Carve-out QualityFlag weak / design-prescribed (apply-reviewer):** без AskQuestion disposition (скорость apply). Авто-fix — **только** functional MUST_FIX **без** `QualityFlag=weak`, tag `design-prescribed` и agreement-override. Weak / design-prescribed / agreement-override → **только** оставить open и дописать строку в `reports/quality-traces.md` по формату из `openspec-apply-change/SKILL.md` (carve-out weak); **не** авто-waive как as-designed и **не** авто-fix. На задаче реализации выбор по-прежнему не спрашивается, спорный пункт автоматом не чинится и цитатой постановки не закрывается. Финальный выбор as-designed / queue-fix — шаг 4.5: отдельные `/review` / `/release-review` и ворота качества перед карточкой финального теста реализации.

**Поверхность (DISPROPORTIONATE_SURFACE / REFACTOR по шуму):** при полном ревью нового/переписанного модуля с REFACTOR по поверхности — **не закрывать** задачу apply/`/review` без `onec-code-simplifier` или **явного waive** пользователя. Sidecar-шаблоны (`1c-agent-patterns/sidecar.md`) и `1c-utility-agents.mdc` этот MUST **не** содержат и якорь в delegation не заменяют.

**Без прямого StrReplace.** Все кодовые замечания — через writer. Оркестратор НЕ исправляет замечания ревью напрямую (StrReplace), даже если правка кажется «однострочной». Spot-check corrections после writer — тоже через writer.

Принцип: каждое замечание ревьювера = обязательное к исправлению **или** к явному open на disposition / as-designed после `/review` / `/release-review`. Если замечание не стоит ни фикса, ни disposition — ревьювер не должен его выдавать.

**`[x]` в apply:** при open weak — только если след записан; non-weak MUST_FIX блокируют `[x]`.

---

## Шаг 4.5. Disposition (корзины A/B/C) — общий слой для `release_mode` true/false

После сохранения main report и **до** шага 5 классифицировать findings. Один протокол для `/review` и `/release-review` (команды только выставляют `release_mode`). Тот же протокол вызывается из ворот качества реализации перед карточкой финального теста, без отдельной команды заказчика. Отдельные `/review` и `/release-review` остаются.

### Корзины (предикат D2)

| Корзина | Содержимое | Вопрос заказчику |
|---------|------------|------------------|
| **A** | MUST_FIX CODE **без** weak / design-prescribed / agreement-override | Устранить? (как прежде) |
| **B** | `agreement-override` ∪ `design-prescribed` ∪ design-endorsed weak (в т.ч. VERIFIED_OK-via-agreement); **не** каждый HIGH+ | as-designed / queue-fix / defer (пакетно + точечно) |
| **C** | REFACTOR / SURFACE | Упростить? / waive |

**Классификатор agreement-override → корзина B** (даже при `Action=VERIFIED_OK`):

- Evidence-type / признак из «Не в whitelist» design D9: `spec-explicit-tolerance`, `design-hardcode-justification`, HIDDEN_PARTIAL «по design», формальная Hardcode Justification; либо tag `design-prescribed` / `design-endorsed: true` / `QualityFlag=weak` с endorse.
- **HIDDEN_PARTIAL «по design»:** tag `hidden-partial-by-design`; Evidence.type = `hidden-partial-by-design`; **или** подстроки `HIDDEN_PARTIAL` **и** (`по design`|`по постановке`|`by design`). Bare tag `HIDDEN_PARTIAL` **недостаточен**.
- **Формальная Hardcode Justification:** Evidence.type = `design-hardcode-justification` **или** заголовок/поле `Hardcode Justification` **и** нет иного Evidence-type из whitelist D9.
- Evidence из whitelist D9 → silent OK, в B **не** класть.
- Unknown Evidence-type вне whitelist **и** вне «Не в whitelist» → **fail-closed в B**.
- Смесь whitelist + non-whitelist в одном finding → B (non-whitelist побеждает).

**SSOT whitelist silent Evidence** — runtime: `.cursor/agents/onec-code-reviewer.md` § DESIGN AUTHORITY. Каталог здесь не дублировать.

### AskQuestion корзины B

В чат (без имён агентов): «Совпадает с постановкой, но спорно по качеству. Оставить как задумано / исправить / отложить?»

Записать ответ в main report — секция `## Disposition` (см. ниже). Опционально очередь: `openspec/changes/<id>/reports/review-queue-<slug>-YYYY-MM-DD.md` или `temp/reports/review-queue-*.md` без change.

Если замечание есть в `reports/quality-traces.md`, в его строку дописать результат (as-designed / queue-fix / deferred), дату и кто решил. След один — тот же `reports/quality-traces.md`. «Как задумано» закрывает след сразу и модуль не меняет: строка больше не открыта. «Исправить» оставляет след открытым (`status: открыто`), пока модуль не изменился и повторная проверка это не подтвердила. Ответ «отложить» на воротах и на отдельном `/review` / `/release-review` оставляет статус `открыто`: пометка решения сама пункт не закрывает. Закрывает след только «как задумано» либо уже сделанная правка после «исправить». `/release-review` идёт через тот же шаг 4.5. Ворота реализации вызывают тот же шаг.

### Нормализация при as-designed

- **Disposition приоритетнее Action** для gate шага 5/6 и writer: `Action (effective)=waived` (в секции Disposition или annotate у finding). Исходный Action можно сохранить для аудита.
- Finding с as-designed: **не** в writer, **не** блокирует итог шага 5 / PASS отчёта. Модуль не меняется, след закрыт.
- **Prerelease:** as-designed на quality weak **не** снимает Category 12 / release-hygiene без отдельного waive (D4).

### Формат `## Disposition` в main report

```markdown
## Disposition

| Finding | QualityFlag | Disposition | Action (effective) | Design ref | Who/When |
|---------|-------------|-------------|--------------------|------------|----------|
| … | weak | as-designed \| queue-fix \| deferred | waived \| MUST_FIX | design.md#… | user / YYYY-MM-DD |
```

**Владение полями (D2):** агент эмитит `QualityFlag` / `Disposition=needs-confirm|open`; финальные `as-designed` / `queue-fix` / `deferred` пишет **только** оркестратор после ответа.

---

## Шаг 5. Предложение устранить

Слой disposition (шаг 4.5) **общий** для `release_mode` true/false.

1. **Корзина B:** disposition уже выполнен в шаге 4.5; здесь только учитывать результат (as-designed → вне блокирующих MUST_FIX; queue-fix → к шагу 6). Повторный AskQuestion disposition **не** задавать.
2. **Корзина A** (MUST_FIX CODE без weak/agreement): AskQuestion «Устранить дефекты через агента? (Да / Нет, только отчёт)».
3. **Корзина C** (REFACTOR): «Код работает, но ревьюер нашёл N запахов. Упростить код? (Да / Нет)».
   - **Поверхность:** если среди REFACTOR есть `DISPROPORTIONATE_SURFACE` (или «шум поверхности») на новом/переписанном модуле — задача **не** закрыта без упрощения **или** явного waive.

Действия:
- **Нет** (A/C) — к шагу 7.
- **Да** (A/C) или **queue-fix** (B) — к шагу 6 в том же ходе. Согласие исправить и согласие поправить комментарий передаются в этот существующий цикл правки.
- Только silent VERIFIED_OK (whitelist D9) / OPTIONAL / ARCHITECTURE без B — к шагу 7 (ARCH — шаг 7.2).

---

## Шаг 6. Устранение (при «Да» / queue-fix)

### 6.1 Фильтрация findings

- **Architecture (Type: ARCHITECTURE)** — списком пользователю (шаг 7, architect trigger S10); при queue-fix + ARCH / contradiction design → предложить `/opsx:extend --from-review`.
- **MUST_FIX CODE** с `Disposition=queue-fix` или корзина A (согласие устранить) — передать writer.
- Findings с `Disposition=as-designed` / `Action (effective)=waived` — **не** передавать writer.
- **REFACTOR** — передать simplifier (корзина C, если согласие).
- Сортировка внутри каждой группы — **по `risk_score` desc** (S2), не по severity.

### 6.2 Порядок

1. Writer (MUST_FIX CODE).
2. Simplifier (REFACTOR, если пользователь согласился).

### 6.3 Чеклист перед Task

- Если был шаг 3.5: файл `resolved-contract-*.md` существует; `## Resolved Contracts` включён в промпт writer/simplifier.
- Без блока — НЕ вызывать агента для findings, затрагивающих контракты из Investigation Request.

### 6.4 Для каждого затронутого файла

1. **MUST_FIX:** Task `onec-code-writer` по шаблону «Writer — review fix». В промпте findings отсортированы по `risk_score` desc. Вызов исполнителя кода — один, без отдельной модели. Если вызов не стартовал из-за схемы вызова, в том же ходе повторить правильно: это не сбой цепочки. Сбой уже ушедшего вызова второй такой же вызов не запускает. Старого исполнителя другой задачи вместо нового вызова не возобновляют.
2. **REFACTOR:** Task `onec-code-simplifier` (шаблон: `.cursor/skills/1c-agent-patterns/simplifier.md`).
3. **LINT GATE** — см. [`.cursor/rules/1c-writer-pipeline.mdc`](../../rules/1c-writer-pipeline.mdc) § LINT GATE.
4. **IDENTIFIER HYGIENE CHECK** (шаг 1.9) — evidence `## Naming Signals` обязателен; алгоритм — `1c-writer-pipeline.mdc` § IDENTIFIER HYGIENE CHECK.
5. **COMMENT HYGIENE CHECK** (шаг 1.10) — evidence `## Comment Hygiene Signals` обязателен; алгоритм — `1c-writer-pipeline.mdc` § COMMENT HYGIENE CHECK.
6. **API EXISTENCE CHECK (smart default S12):**
   - По правилам из `1c-writer-pipeline.mdc` § API EXISTENCE CHECK проверить новые вызовы `МодульИмя.МетодИмя(` в diff (порядок шага — `1c-writer-pipeline.mdc`).
   - **Auto-pass правило:** если каждый WARN-вызов имеет **≥ 3 hits в extension scope** (Grep по `МодульИмя\.МетодИмя\(`) — auto-pass с записью INFO в отчёт, без AskQuestion.
   - Если < 3 hits — AskQuestion как обычно.
7. При `&ИзменениеИКонтроль` — EXTENSION VERIFICATION (base vs код вне #Вставка/#Удаление). Сверка уже записала совпадение этого сравниваемого текста, и текст не изменился: то же равенство второй раз не судится (норма — раздел «Принципы» в `.cursor/rules/sdd-workflow.mdc`). Суждение о смысле пометки, строки обязательного контроля и ревьюер остаются. Согласие с решением спорное качество не закрывает. Сравниваемый текст изменился: это новый факт, сверка снова обязательна. Запрет стоит здесь, в проверке до приёмки, а не в необязательном пункте приёмки.
8. Task `onec-code-reviewer` по изменённым файлам. Пересобрать `## Review Boundaries` (новый diff). Передать Linter / Naming / Comment Hygiene evidence.

**Максимум 2 итерации writer → review.** После — к шагу 7 даже при оставшихся findings. Если после согласия «исправить» модуль не изменился, след остаётся открытым, и следующий шаг продолжает ту же правку. Пустое «напишите любое сообщение» следующим шагом не считается.

### 6.5 Запись в карту заявки

Правка ревью не собирается обходом файлов в момент показа. Состав сторон и пунктов — `opsx-output-style.md` §5.2, абзац «Сводка переноса на финальном тесте»; свою копию не держать.

1. Пишут ревью этой заявки и предрелизный контроль этой заявки. «Эта заявка» — заявка задана в вызове или выбрана по умолчанию. Ревью без заявки и предрелиз без заявки карту не создают.
2. Каждый запуск дописывает свой блок в конец `reports/code-map.md` заявки, с датой. В середину файла строки не вставляются. Финальный тест уже был, когда у срезов заявки нет открытых рабочих задач, по определению в `opsx-output-style.md` §5.2; свою копию определения не писать. Тогда блок называется «После финального теста», иначе «До финального теста». Обе не секция среза. Строка без номера задачи: опознаватель — заголовок замечания. В `## Explain scope` строка не входит. Сводка читает все такие блоки. «Первая запись» — первая по порядку файла.
3. Источник — перечень символов исполнителя кода, если он есть. «Процедура» — любой вид, кроме блока модуля: процедура, функция, обработчик события, перехват. Если перечня нет, сравнивается текст процедур того же модуля до и после правки, не только заголовки, и пишется строка на каждую процедуру, у которой изменились заголовок или тело. Если сравнить нельзя — строка уровня модуля: сводка говорит перенести модуль целиком. Заголовок замечания остаётся опознавателем и эти поля не заменяет.
4. Карта внутри реализации по-прежнему пишется на сдаче среза. Этот шаг её момент не меняет.
5. И обычное ревью заявки, и предрелизный контроль, дописав блок «После финального теста», печатают список. Запрета «ревью список не печатает» нет.

---

## Шаг 7. Итог и Architect trigger

### 7.1 Резюме

- Что отрецензировано (scope).
- Сколько findings устранено / осталось. Эта строка стоит до списка «Что переносить».
- Пути: main report, reasoning appendix, resolved-contract (если есть).

Когда в карте заявки есть блоки «После финального теста», список печатается здесь. Состав — `opsx-output-style.md` §5.2, абзац «Сводка переноса на финальном тесте», без копии правила.

1. В отчёт этого шага записывается сводка: те же заголовки и предложения, что на финальном тесте, прочитанные из карты, включая все блоки «После финального теста».
2. В чате итога печатается тот же список целиком. Строка, сколько устранено и сколько осталось, стоит до списка.
3. Файл сдачи финального теста не переписывается.
4. Список печатает и обычное ревью заявки, и предрелизный контроль, когда в карте есть блоки «После финального теста», даже если этот прогон ничего не устранял. Правка основной конфигурации видна в чате того ревью, которое её сделало.
5. Граничный случай «замечаний нет» не заменяет список путём к отчёту, если в карте уже есть блоки «После финального теста».

### 7.2 Architect trigger — при Architecture findings > 0

Если в финальном отчёте есть findings с `Type: ARCHITECTURE` (после всех итераций):

**AskQuestion:**
> Выявлено N архитектурных замечаний, которые нельзя закрыть правкой кода модуля (нужны метаданные / контракты / права / точка расширения). Запустить архитектурный разбор постановки (`design.md` / RCA / openspec)? (Да / Нет — оставить в отчёте)

**При «Да»:**
- Вызвать **Task**(`subagent_type="onec-code-architect"`) по шаблону «Architect — глубокий анализ» или «Architect (ревью плана)» (в зависимости от контекста: есть `design.md` или нет).
- Передать:
  - Список ARCH-findings из отчёта (полный блок с Evidence, Counterfactual, Remediation).
  - Текущий `design.md` (если есть).
  - `reports/architecture-*.md` (если есть).
  - Главный вопрос: «Требуется ли обновление design.md / spec / создание ADR для устранения этих findings? Если да — что конкретно?»
- Результат архитектора сохранить:
  - Активный change: `openspec/changes/<id>/reports/architecture-review-<scope-slug>-YYYY-MM-DD.md`.
  - Иначе: `temp/reports/architecture-review-<scope-slug>-YYYY-MM-DD.md`.
- Уведомить пользователя о пути к отчёту архитектора; если архитектор рекомендует обновить `design.md` / `specs/` / `tasks.md` или finding оказался дефектом постановки, вывести handoff:
  `Follow-up: /opsx:extend <change-name> --from-review <main-report-path>` (и при наличии архитектора: `--from-architecture <architecture-review-path>`). После extend — `/opsx:verify <change-name>`.

**При «Нет»:** оставить ARCH-findings в отчёте без действия; сообщить: «ARCH-findings требуют ручного решения; рекомендуется `/opsx:extend <change-name> --from-review <main-report-path>` для обновления ЗНИ, либо `/opsx:explore` для обсуждения подхода».

### 7.2b Scope/design rework trigger

Если в финальном отчёте нет `Type: ARCHITECTURE`, но есть одно из:
- finding `MUST_FIX`, исправление которого противоречит `design.md`, ADR, `tasks.md` или проверенным метаданным;
- finding указывает, что постановка стимулирует плохой код (например, локальная копия типового поведения, альтернативная точка расширения, несогласованность `proposal`/`design`/`tasks`);
- reviewer просит изменить scope, контракт или подход, а не только код;

не передавать это writer как обычный CODE fix. В Summary добавить **Design contradiction — extend required** и предложить:

`/opsx:extend <change-name> --from-review <main-report-path>`

Цель extend: показать обязательный бриф, классифицировать findings (accepted/rejected/deferred), при необходимости вызвать architect, обновить `proposal.md` / `design.md` / `specs/` / `tasks.md`, затем вернуть в `/opsx:verify`.

### 7.3 Remaining Unresolved Contracts

Если есть секция `## Remaining Unresolved Contracts` — вывести её в сводку пользователю с пометкой: «Требуют ручной верификации контракта; writer получил их как точки с пониженным confidence».

### 7.4 Propose `/opsx:explain` (после закрытия primary)

Если слот «Куда дальше» / AskQuestion шага 5 уже отработал (пользователь отказался от fix, либо findings только VERIFIED_OK/OPTIONAL/ARCHITECTURE без обязательного ask) **и** нет нерешённого MUST_FIX ask / обязательного extend:

- при подходящем scope (см. §4.4 п.4) — в финале предложить `/opsx:explain @<main-report-path>` (опираясь на `## Explain scope` в отчёте);
- при **`release_mode`** с очень широким scope — в предложении намекнуть, что бриф даст **Варианты** рамки (не весь cfe сразу);
- trivial light-review 0 findings — не требовать propose.

---

## Интеграция

- **session-discipline.mdc:** первый инструмент в первом батче — Read этого скилла; протокол действует весь `/review`.
- **1c-agent-delegation:** правки `.bsl` только через writer/simplifier; после правок — обязательный reviewer; LINT GATE и API EXISTENCE CHECK — `1c-writer-pipeline.mdc`; EXTENSION GATE и EXTENSION VERIFICATION при `&ИзменениеИКонтроль`. **Investigation Loop** (шаг 3.5) — multi-iteration (max 3). Формат — `1c-writer-pipeline.mdc` § CONTRACT RESOLUTION.
- **Review Focus Boundaries:** при `diff-focused` оркестратор формирует `## Review Boundaries`; reviewer следует Review Boundaries Protocol.
- **Evidence separation:** все механические проверки (linter, whitelist, mandatory controls, prior history) — **evidence**; вердикты severity/kind/action/risk — **reviewer**; финальный Disposition (as-designed / queue-fix / deferred) — **оркестратор** (шаг 4.5).
- **Release-hygiene:** AP-040..AP-045 каталога (не grep оркестратора); reviewer использует Intent Map / Contract Map.
- **APPLY GATE:** writer и reviewer в `/review` и `/release-review` разрешены без `/opsx:apply` — исключение в `.cursor/rules/1c-halt-triggers.mdc` (секция APPLY GATE).

---

## Граничные случаи

- **Замечаний нет:** сообщить, указать путь к отчёту. Если в карте уже есть блоки «После финального теста», путь не заменяет список «Что переносить» (п. 7.1).
- **Только архитектурные:** шаг 5 пропустить; шаг 7.2 предложить architect.
- **Нет открытого файла при «текущий файл»:** AskQuestion.
- **Нет изменений `.bsl` в git и scope не задан:** smart default не срабатывает → AskQuestion.
- **Не удалось определить baseline:** fallback на `full` или выбор пользователя.
- **Linter недоступен (S9):** `## Linter Signals (evidence)` = `Linter unavailable: <reason>`; warning в Summary.
- **Нет строки `Checklists read:`** в отчёте reviewer — дефект того же класса, что отсутствие блока `## Linter Signals (evidence)`: не принимать отчёт, вернуть ревьювера дописать перечень прочитанных чек-листов.
- **Light review triggered (S15):** линтер + whitelist only; если найдены проблемы — эскалировать.
- **Prompt contract version mismatch:** warning в Summary; продолжить (fail-open).
- **Investigation loop превышен (S11):** `## Remaining Unresolved Contracts` в отчёт; writer работает с пониженным confidence.

---

## Self-check (Conversational Discipline)

Перед выводом финального сообщения пользователю проверить:
1. **Scope line:** первая строка ответа была «Ревью: …» / «Предрелизное ревью: …» (шаг 1.1), без «Понял».
2. **Карточка 4 слота:** сводка выведена строго в 4 слота (Что отрецензировано / Итог / Что важно / Куда дальше).
3. **Risk Surfacing:** слот «Что важно» заполнен (неизменённый код, AP-пасс, unresolved contracts).
4. **Honest Subagent:** сбои агентов названы честно (`failed` / `interrupted-by-user`), без выдуманных причин.
5. **HALT-жаргон:** в чате нет CRITICAL/HIGH/MEDIUM/LOW, нет внутренних ID; сырые `QualityFlag` / `as-designed` / `queue-fix` — только с русским пояснением рядом (как в review-guide: «оставить как задумано» / «поставить в очередь»).
6. **Полный отчёт:** счётчики и технические детали сохранены в файл `reports/review-*.md`.
7. **Explain scope:** в main report есть секция `## Explain scope` с `source: review` и списком `files` (шаг 4.3).
8. **Propose explain:** если слот «Куда дальше» свободен от MUST_FIX/extend и scope подходит — рассмотрен `/opsx:explain` (§4.4 / §7.4); explain не вытеснил primary fix/extend.
