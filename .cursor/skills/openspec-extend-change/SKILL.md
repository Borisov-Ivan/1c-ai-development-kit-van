---
name: openspec-extend-change
description: Controlled scope extension for an existing OpenSpec change. user-extend (brief + confirm) or repair-from-verify (internal, silent).
license: MIT
compatibility: Does not call writer/reviewer and never edits BSL/XML metadata. May delegate read-only analysis to onec-code-architect / onec-code-explorer when gates require it.
metadata:
  author: project
  version: "1.1"
---

Контролируемо расширить или пересмотреть scope существующего OpenSpec change по новому требованию, отчёту ревью, debug/RCA, verify-отчёту, архитектурному отчёту или итогу `/opsx:explore`.

**Extend правит только артефакты change**: `proposal.md`, `design.md`, `specs/**`, `tasks.md`, `debug.md`, `reports/**`. Код BSL, XML метаданных и реализация остаются за `/opsx:apply`.

## Режимы (user-extend vs repair-from-verify)

| Режим | Триггер | Бриф | Сообщение в чат |
|-------|---------|------|-----------------|
| **user-extend** | `/opsx:extend` от пользователя | T-BRIEF + «Подтвердить?» | Handoff на языке эффекта + следующий шаг по исходу таблицы §1c `.cursor/skills/openspec-verify-change/SKILL.md` |
| **user-extend после ответа на развилку проверки** | `--from-verify` **после** decision 3a | **SKIP** — ответ уже дан | Ответ записывается, кит показывает, что записал + следующий шаг по исходу таблицы §1c |
| **repair-from-verify** | internal из verify Repair Loop (`apply_repairs_from_report`) | **SKIP** | **нет** — вызывающий verify продолжает loop |

**repair-from-verify:** без Entry Protocol, без lite-брифа, без «Подтвердить?»; сразу §6 Artifact update rules по remediation из отчёта verify; запись в `debug.md`; **0** строк в чат.

**user-extend с `--from-verify` после decision:** бриф и «Подтвердить?» не требуются. Ответ записывается, кит показывает, что записал. Запись ответа человека автоматической допиской не считается. Глубина берётся из прежней строки таблицы для ответа заказчика. Обычный user-extend без ответа на развилку проверки свой бриф сохраняет.

Chat Surface Contract — §2.6 `opsx-output-style.md`.

---

## Input (free-form)

Пользователь может передать:

- `<change-name>` — имя change. Если не указано и открыта ровно одна заявка — дописывается она. Если несколько или ни одной — `AskQuestion` по `openspec list --json`. Prompt: «Ответ выбирает, какую заявку дописываем. Остальные не меняются.» Повтор «точно эту?» не ставится (`.cursor/docs/templates/decision-block.md` § «Вопрос-список»).
- Текст нового требования / пересмотра / замечания.
- Ссылки на файлы в любом виде:
  - `@path/to/file.md`
  - относительный или абсолютный путь
  - `--from-review <path>` — отчёт `/review`
  - `--from-debug <path>` — `debug.md` или RCA-отчёт
  - `--from-verify <path>` — отчёт `/opsx:verify`
   - `--from-architecture <path>` — отчёт архитектора
  - `--from-report <path>` — итог `/opsx:explore` или журнал `/opsx:explain`: `temp/reports/<тип>-YYYY-MM-DD-<slug>.md` (trace-analyst / explorer / architect / **explain**) или уже `openspec/changes/<name>/reports/` после переезда; также `temp/explore-handoff-*.md` (опциональный handoff с блоком `## Постановка ЗНИ`). Если файл ещё в `temp` — сначала переезд по `.cursor/rules/preserve-subagent-reports.mdc` § «Переезд в каталог ЗНИ», дальше читать и ссылаться на путь в каталоге ЗНИ; оригинал в `temp` не оставлять.
  - `--from-explore <path>` — **legacy-источники, только по явной ссылке пользователя**: `temp/explore-summary-*.md`, `openspec/sessions/<slug>/analysis.md` (RCA, рецепт, fix-задачи). Новые файлы этих форматов не создаются
  - `--code-sync` — штатная синхронизация OpenSpec-артефактов с фактическим кодом после ручного упрощения, writer/apply или Code-Truth Gate (`phantom-symbol`, устаревшие имена процедур, drift design/tasks/debug).

Если текст требования отсутствует, но указан файл — извлечь намерение из файла и показать в брифе. Если намерение неоднозначно — спросить пользователя после брифа, до правок.

**Output style:**
Стиль вывода в чат (брифы, сводки) — см. `.cursor/docs/opsx-output-style.md` §2.5 «Человеческий слой». **Развилки/блокеры с выбором** — всегда по единому контракту `.cursor/docs/templates/decision-block.md` (блок «Что решить» + триада, суть inline; формулировки **синтезированы по §1c**, не скопированы из артефакта; голый код решения и непереведённая англ-метка запрещены, §1b.8 / §1c `chat-output-budget.mdc`).

---

## Entry Protocol (MANDATORY для user-extend)

**repair-from-verify:** Entry Protocol **пропускается** — сразу §6 Artifact update rules.

Первый шаг команды **user-extend**:

1. Прочитать этот `SKILL.md` (Command → Skill, `session-discipline.mdc`).
2. Определить change:
   - если `<change-name>` указан — использовать его;
   - если имя не указано и открыта ровно одна заявка — дописывается она;
   - иначе `openspec list --json` и `AskQuestion` с prompt из поля `<change-name>` выше. Повтор «точно эту?» не ставится.
3. Выполнить `openspec instructions apply --change "<name>" --json`.
4. Карточка проекта — по обходу `.cursor/rules/1c-agent-delegation.mdc` (файла нет — дописывание не останавливается и карточку не создаёт). Прочитать артефакты change из `contextFiles`: `proposal.md`, `design.md`, `tasks.md`, `specs/**` при наличии; для расширения scope также прочитать `debug.md` (если есть) — нужен для счётчика Scope Coherence Audit и записей `## Extend`.
5. Прочитать только явно переданные source-файлы (`--from-*`, `@path`, пути в запросе). Трассы — через `/opsx:explore` (профиль bug). `--from-report` принимает (приоритет): `temp/reports/<тип>-YYYY-MM-DD-<slug>.md` (отчёт `Task` из исследования **или** журнал `explain-*` из `/opsx:explain`), `openspec/changes/<name>/reports/` после переезда, `temp/explore-handoff-*.md` (handoff с блоком `## Постановка ЗНИ`); legacy-файлы — только через `--from-explore` по явной ссылке пользователя. **Если путь ещё в `temp/reports/…` или `temp/explore-handoff-*.md` — сначала перенести** в `openspec/changes/<name>/reports/` по `.cursor/rules/preserve-subagent-reports.mdc` § «Переезд в каталог ЗНИ», затем читать и ссылаться **только** на путь в каталоге ЗНИ; оригинал в `temp` не оставлять. Нет файла — тихий пропуск по правилу сохранения, не invent. Если указан `--code-sync`, source = артефакты change + `debug.md` + отчёты `reports/**` + результаты Code-Truth Gate; чтение BSL/XML до брифа всё равно запрещено.
5a. **KB Discovery (internal):** вызов хозяина `.cursor/rules/knowledge-format.mdc` § DISCOVERY через Entry Protocol шаг 1.6 (KB Discovery) `.cursor/skills/openspec-explore/SKILL.md` (anchor-paths из путей в уже прочитанных артефактах и source-файлах; бюджет Top-10). На буквальном чтении отсутствующего списка дописывание не останавливается; своей копии алгоритма нет; список не создаётся. Результат — **не в чат**, только для промптов architect/explorer после «да».
5b. **Brief Depth Classifier** — `.cursor/docs/opsx-output-style.md` §5.1 (B1 по умолчанию; B2 при drift/`--code-sync`/`--from-review` >3 findings; **никогда B3**). После ответа на развилку проверки классификатор бриф не назначает.
6. Сформировать и показать **бриф extend** (B1 или B2) по шаблону ниже. После ответа на развилку проверки бриф не показывается: ответ записывается, кит показывает, что записал.
7. **END TURN.** До подтверждения пользователя запрещены: запись артефактов, вызовы writer/reviewer, вызовы architect/explorer, чтение BSL/XML для анализа логики. После ответа на развилку проверки этот шаг не ждёт второго подтверждения.

Разрешённые действия до брифа: чтение этого скилла, `openspec list --json`, `openspec instructions apply --json`, карточка проекта по обходу `.cursor/rules/1c-agent-delegation.mdc`, чтение артефактов change, чтение явно переданных markdown/text/source-report файлов, KB Discovery по `.cursor/rules/knowledge-format.mdc` § DISCOVERY (шаг 5a, internal).

### Шаблон брифа (T-BRIEF)

SSOT: `.cursor/docs/templates/brief-card.md` (классификатор — `opsx-output-style.md` §5.1). Заголовок: `Бриф: <change-name>`. Файлы `temp/briefs/*.md` не создаются.

**Чат-бриф extend = B1 или B2** (классификатор шаг 5b). Слоты:

| Уровень | Слоты в чате |
|---------|--------------|
| **B1** | **Изменение** (+ опц. **Затронутое**) + **Подтвердить?** |
| **B2** | **Изменение** + **Почему выбор** + **Варианты** (нумерованный список) + **Подтвердить?** (ответ по номеру; голый «да» не принимается) |

Слот с номерами не показывается, когда живая ветвь одна и команда уже назвала заявку и правило: пара «дописать или не делать» не ставится, остаётся подтверждение без номера, и оно принимает «да». Запрет голого «да» остаётся у нумерованного брифа, когда команда правило не назвала или живых ветвей две. Изменение контракта поведения само поднимает карточку с номером в этом втором случае; формулу не переписывать и не сужать шире него. Тройка классификации при неясной команде и отказ после аудита согласованности остаются. Строка «да = первый вариант» в `.cursor/docs/templates/brief-card.md` не меняется.

Бюджет содержания — `brief-card.md` (≤6 слотов, ~30 сек).

**Запрещено в чат-брифе extend:** `Что понял`; слот **План** с перечислением артефактов; `Как буду искать`; `Бриф для исследования`; `Drift-check:`; `proposal.md / design.md` как план шагов; варианты **A/B** буквами.

**Внутренние блоки (до брифа, в чат НЕ попадают — в `debug.md` § Extend после подтверждения):**

```markdown
# (internal, не в чат)
Предлагаемое изменение артефактов: proposal.md / design.md / specs/** / tasks.md / debug.md — что и где.
Соответствие исходному scope:
- Усиливает пункт Why: …
- Затрагивает Non-Goals: yes / no
- Меняет Behavior Contract: yes / no
- Отменяет архивный инвариант: yes / no
- Drift-check: pass / drift-warning / scope-violation

План после подтверждения (internal):
1. Уточнить неоднозначности при необходимости
2. Проверить гейты архитектуры и факты в коде
3. При --code-sync — делегировать исследователя кода → reports/exploration-code-sync-YYYY-MM-DD.md
4. Обновить артефакты change
5. Следующий шаг по исходу таблицы §1c навыка проверки
```

Если extend вызван **internal repair-from-verify** — **B0**, бриф не показывается, правки сразу по §6.

Если extend вызван **user-extend с `--from-verify` после decision** — бриф и «Подтвердить?» не показываются. Ответ записывается, кит показывает, что записал. Это не повтор verify-карточки. Запись ответа человека автоматической допиской не считается. Глубина берётся из прежней строки таблицы для ответа заказчика.

**Матрица входов → уровень брифа:**

| Флаг / вход | Уровень |
|-------------|---------|
| `--code-sync` | B2 (всегда) |
| `--from-review` с >3 findings | B2 (сводка + приоритет в развилке A/B) |
| `--from-verify` после decision | без брифа и без «Подтвердить?»; ответ записывается |
| Конкретное уточнение, drift pass | B1 |
| `drift-warning` / `scope-violation` | B2 |

Строка `drift-warning` по смене контракта поведения по-прежнему поднимает карточку с номером, когда команда правило не назвала или живых ветвей две. Когда живая ветвь одна и команда уже назвала заявку и правило, эта строка и строка `--from-verify` слот с номерами не показывают.

Self-check перед выводом: уровень B1/B2 по классификатору; слоты по `brief-card.md`; UX-поля без `S<N>.T<M>` / `D<N>`; блок **«Соответствие исходному scope»** и **План после подтверждения** заполнены **внутренне**, в чат не выводятся; `rg`-HALT: нет `Как буду искать`, `Что понял`, `Бриф для исследования`.

**Развилки в чате после брифа:** выбор, который номер брифа ещё не закрыл, — слот **Варианты** нумерованным списком `1.` `2.` `3.` в тексте сообщения (как в entry-брифе B2), приглашение ответить **номером варианта**. Форма на этот выбор не вызывается и не заменяет абзац. Коды `<N>a` / `<N>b` / `A`/`B` в чате запрещены. Варианты **в чате**, не только в длинном теле брифа. Этот нумерованный слот не показывается, когда живая ветвь одна и команда уже назвала заявку и правило: пара «дописать или не делать» не ставится, остаётся подтверждение без номера, и оно принимает «да». Неясная команда по-прежнему получает выбор трактовки номером. Отказ после аудита согласованности остаётся вопросом только по § «Ответ закрывает выбор»: первая фраза — новый факт, пункты закрытого брифа не копируются. Изменение контракта поведения само поднимает карточку с номером, когда команда правило не назвала или живых ветвей две; эту формулу не переписывать. После уже данного номера форма на те же исходы не вызывается.

**Закрытый номер.** Номер ответа на бриф закрывает перечисленные ветки. Форма на эти исходы не вызывается. Аудит согласованности и петля приёмки идут по уже выбранному. Несогласие пишется одной строкой в журнал, выбор в чате не открывается. «Оба исправления в этой заявке» — оставление. «Только одна часть в этой заявке» — вынос. Списки «оставить / сузить / не делать» и «записать риск / отложить» в чат не копируются, если номер уже назвал тот же результат. Пункт «не делать» из этих списков не спрашивается. Общее правило — `.cursor/docs/templates/decision-block.md` § «Ответ закрывает выбор». Отказ после аудита, которого в брифе не было, остаётся вопросом только когда без него выбранную дописку нельзя записать; пункты закрытого брифа в этот вопрос не копируются.

### Соответствие исходному scope — критерии заполнения (оркестратор)

Источник правды: текущие `proposal.md` (`## Why`, `## What Changes`) и `design.md` (`## Behavior Contract`, `## Goals / Non-Goals`).

**Затрагивает Non-Goals: yes** — предлагаемое изменение явно описывает или подразумевает действие, перечисленное или запрещённое в `## Non-Goals` design.md.

**Меняет Behavior Contract: yes** — предлагается добавить новый пункт в `## Behavior Contract`, удалить существующий пункт или изменить формулировку пункта так, что меняется наблюдаемое поведение (не просто уточнение терминологии).

**Drift-check:**
- `pass` — ответ **no** по Non-Goals и Behavior Contract **и** «Отменяет архивный инвариант: **no**» **и** «Усиливает пункт Why» указывает конкретный пункт `## Why` (не «не относится напрямую»).
- `drift-warning` — `Затрагивает Non-Goals: yes` **или** `Меняет Behavior Contract: yes` **или** «Усиливает пункт Why: не относится напрямую» **или** осознанное расширение при сохранении архивных контрактов (Behavior Contract меняется, но инвариант не отменяется — пояснить в брифе).
- `scope-violation` — любое из: оркестратор не находит ни одного пункта Why, который усиливается предлагаемым изменением, **и** при этом хотя бы одно из полей Non-Goals / Behavior Contract = **yes**; **или** `Отменяет архивный инвариант: **yes**` при отсутствии заполненной секции `## Blast Radius` в `design.md` (нет таблицы контракт / источник / бизнес-эффект / альтернативы / обоснование). В этом случае **не** использовать `drift-warning` — только `scope-violation`.

Если классификация неоднозначна до подтверждения брифа — слот **Варианты** (brief-card B2) с русскими ярлыками, ответ **номером**; внутренний mapping → `Drift-check`:
   1. «В рамках исходной постановки» → `pass`
   2. «Расширяет постановку, но без ломки инвариантов» → `drift-warning`
   3. «Выходит за рамки / ломает ранее принятое» → `scope-violation`
   Результат отразить в брифе (agent-only коды `pass`/`drift-warning`/`scope-violation` в чат не выводить).

---

## Per-turn Delegation Gate

На каждом follow-up ходе:

1. Если запрос требует обследования кода, трассировки вызовов, проверки метаданных или анализа 3+ модулей — не читать `.bsl`/XML самостоятельно.
2. Сформировать бриф и делегировать:
   - `onec-code-explorer` — для обследования кода;
   - `onec-code-architect` — для выбора/пересмотра подхода;
   - `onec-trace-analyst` не используется в extend; трассы перенаправлять в `/opsx:explore` (профиль bug).
3. До делегирования допустимо читать только OpenSpec-артефакты и явно переданные отчёты.

---

## Source File Classification

После чтения явно переданных файлов классифицировать источник:

| Source | Признаки | Что извлекать |
|--------|----------|---------------|
| `review` | `review-*.md`, `code-review-*.md`, секции `Findings`, `Action`, `Type`, `Severity` | findings, disposition, `ARCHITECTURE`, `MUST_FIX`, противоречия design, пути/anchors |
| `debug` | `debug.md`, `trace-analysis-*`, RCA, `Verified facts`, `Hypotheses`, `Root cause` | verified facts, hypotheses, root cause, target slice |
| `verify` | `verification-*.md`, классы Repair Loop (`decision` / `artifact-hygiene`), `CRITICAL/WARNING/SUGGESTION` | decision cards, scope/design/task issues, recommended remediation |
| `architecture` | `architecture-*.md`, `architecture-review-*` | рекомендуемые изменения design/spec/tasks/ADR, alternatives |
| `explore` | legacy-источники только по явной ссылке пользователя (`explore-summary-*`, `Explore Summary`, `Decisions`, `Open questions`) | сформулированные требования, slice hints, unresolved questions |
| `report` | `temp/reports/<тип>-*.md` (trace-analyst / explorer / architect / **explain**), после переезда `openspec/changes/<name>/reports/<basename>`, `temp/explore-handoff-*.md` (блок `## Постановка ЗНИ`; после переезда — тот же файл в `reports/` ЗНИ) | root cause, verified facts, рецепт, задачи для `debug.md` и `tasks.md`, slice placement; из `explain-*` — заметки, кандидаты класса `решение`, цитаты, опц. `## Постановка ЗНИ`. Ссылки в постановке — на путь в каталоге ЗНИ, не на `temp/reports/` для перенесённого файла |
| `code-sync` | флаг `--code-sync`, `phantom-symbol`, расхождения `design/tasks/debug` с фактическим кодом | фактические символы, устаревшие рецепты, какие артефакты догнать до кода |
| `other` | markdown/text без явных маркеров | факты и open questions; если непонятно — AskQuestion |

Если файл содержит несколько типов (например raw review + reasoning appendix) — извлечь все, но в брифе отделить факты от рекомендаций.

---

## Workflow Steps

### 1. Resolve change

- Проверить, что `openspec/changes/<name>/` существует и не находится в `archive/`.
- Если change не найден — спросить пользователя или предложить `/opsx:new <name>`.
- Назвать заявку: «Заявка: `<name>`. Другое имя — в аргументе команды.»

### 2. Load context

- Прочитать `proposal.md`, `design.md`, `tasks.md`, `specs/**`, `debug.md` (если существует).
- Карточка проекта — по обходу `.cursor/rules/1c-agent-delegation.mdc`; файла нет — пути не выдумываются, дописывание не останавливается. Файл есть — извлечь пути cf/cfe (для возможного architect/explorer).
- Прочитать явно переданные source-файлы.
- Не читать BSL/XML для анализа логики на этом шаге.

### 3. Prepare and show brief

- Сопоставить вход с текущим scope change.
- Определить тип изменения:
  - новое требование;
  - уточнение существующего требования;
  - пересмотр архитектурного решения;
  - постановочный дефект по результатам review/debug/verify;
  - перенос open question в решение.
- Для `--code-sync`: перечислить потенциальные drift-точки без чтения BSL/XML: имена процедур из `tasks.md`/`debug.md`, отчёты writer/reviewer/explorer, файлы `src/**`, которые потребуется прочитать через `onec-code-explorer` после подтверждения.
- Заполнить блок **«Соответствие исходному scope»** по критериям из секции под шаблоном T-BRIEF (сопоставить предлагаемые изменения с `## Why`, `## Non-Goals`, `## Behavior Contract`).
- Показать бриф и остановиться до подтверждения.

### 4. Ambiguity Gate

После подтверждения, но до правок, спросить только то, на что номер брифа ещё не ответил. Форма на закрытые исходы не вызывается. Закрытый выбор не повторяется (`.cursor/docs/templates/decision-block.md` § «Ответ закрывает выбор»). Если неясно оставшееся:

- менять существующий `Requirement` или добавить новый;
- inside-slice, fix-срез или новый срез, когда результат или момент приёмки расходятся, в том числе когда одна правка меняет два разных уже записанных результата;
- при том же видимом результате и том же моменте приёмки предыдущий пункт не спрашивает раскладку: её делает инвариант размещения в `.cursor/rules/vertical-slices.mdc`;
- принимать рекомендацию review/architecture или оставить как rejected/deferred — только когда бриф этот выбор не содержал;
  - при `--from-review`: маппинг disposition отчёта — `queue-fix` ↔ `accepted` (очередь на артефакты/код), `as-designed` ↔ `rejected` **с записью причины** (не silent dismiss); не смешивать семантики в одном поле без явного маппинга;
- требуются ли изменения specs;
- считать source finding дефектом кода, постановки или ложным срабатыванием.

### 5. Architect Gate

Проверить `.cursor/rules/architect-gate.mdc`.

#### 5a. Scope Coherence Audit (режим `scope-coherence-audit`)

Цель — обнаружить расползание ЗНИ (scope drift) до дорогого `/opsx:verify`. Отчёт: `reports/architecture-extend-coherence-YYYY-MM-DD.md`. Шаблон промпта: `.cursor/skills/1c-agent-patterns/architect.md`, секция **Architect — scope coherence audit (extend)**.

**Триггер 1 (семантический, из брифа):** в блоке «Соответствие исходному scope» зафиксирован `Drift-check: drift-warning` или `Drift-check: scope-violation`.

**Триггер 2 (объективный, счётчик Extend без архитектора):**

1. Выполнить по `openspec/changes/<name>/debug.md`:
   ```bash
   rg -c "Architect Gate:\\s*(не вызывался|не требовался|declined|—)" debug.md
   ```
   Обозначить результат как **M**.

2. Выполнить `Glob` по `openspec/changes/<name>/reports/architecture-extend-coherence-*.md`.

3. Триггер 2 срабатывает, если **M ≥ 3** и выполняется одно из условий:
   - файлов `architecture-extend-coherence-*.md` **нет**;
   - **или** дата из заголовка последней секции `## Extend — YYYY-MM-DD` в `debug.md` (парсинг ГГГГ-ММ-ДД из строки заголовка) **строго новее** даты из имени новейшего файла `architecture-extend-coherence-*.md` (по дате в суффиксе имени).

Примечание: **M** — число строк в `debug.md`, где поле `Architect Gate:` совпадает с шаблоном «Extend без архитектора» (маркеры выше); это приближение к числу секций `## Extend —`, после которых архитектор не вызывался.

**Триггер 3 (объективный, петля приёмки — зеркало verify Layer 2.5):**

Цель — поймать петлю **до** дорогого `/opsx:verify`, пока пользователь ещё в `/opsx:extend`. Срабатывание — тот же детектор, что в `.cursor/rules/vertical-slices.mdc` § ДЕТЕКТОР ПЕТЛИ ПРИЁМКИ. Второе переоткрытие одной темы останавливает дописывание. Три передачи на приёмку без переоткрытия темы стоп не дают. Своей формулы «максимум из числа передач и числа правок» здесь нет.

1. Прочитать детектор и применить его к журналу, не пересчитывая порог своей формулой.
2. Триггер 3 срабатывает при срабатывании детектора, **и** нет `reports/architecture-loop-redesign-*.md` новее последней `awaiting-acceptance` этого среза, **и** нет действующего (`≤7 дней`) `.gate-override.yaml` с `gate: acceptance-loop`.

**Если сработал Триггер 3** (приоритет над Триггерами 1/2 — разбирается корень, а не дрейф):

1. Выполнить ADR Discovery и KB Discovery (как ниже).
2. Вызвать `Task(subagent_type="onec-code-architect")` с `mode=deep-analysis` и loop-контекстом: история раундов `S<N>` (записи Slice Gate Decisions + Extend —), ссылки на трассы/отчёты/`debug.md`, вопрос «корень один или N независимых дефектов; consolidation vs минимум».
3. Сохранить полный отчёт в `reports/architecture-loop-redesign-YYYY-MM-DD.md`.
4. Добавить в `debug.md` секцию `## Loop Detection — YYYY-MM-DD` (формат — `vertical-slices.mdc`).
5. Карточку в чат не ставить и форму не вызывать, если номер брифа уже назвал тот же результат: оставление в этой заявке, вынос части, минимальный фикс с записью риска или отложение. Списки «оставить / сузить / не делать» и «записать риск / отложить» в чат не копируются. Несогласие — одна строка в `debug.md`, выбор не открывается. Карточка по `.cursor/docs/templates/decision-block.md` ставится только когда без нового факта выбранную дописку нельзя записать. Первая фраза — факт петли, которого в брифе не было. Пункты брифа и пункт «не делать» не копируются (§ «Ответ закрывает выбор»). Simplicity Check для `deep-analysis` **требуется** (см. `architect-gate.mdc`).

Если Триггер 3 разобран (есть свежий `architecture-loop-redesign-*.md` или override), дальнейший extend идёт обычным путём (Триггеры 1/2 как раньше).

**Если сработал Триггер 1 или Триггер 2:**

**Грейс-исключение (антидубль):** если в ответ на **этот же** подтверждённый бриф уже записан файл `reports/architecture-extend-coherence-YYYY-MM-DD.md`, повторный Scope Coherence Audit до завершения handoff не вызывать. Следующий прогон `/opsx:extend` — новый бриф, грейс не действует.

**Если грейс не применим:**

1. Выполнить ADR Discovery и KB Discovery (как ниже для обычного architect).
2. Вызвать `Task(subagent_type="onec-code-architect")` с `mode=scope-coherence-audit` и шаблоном из `1c-agent-patterns/architect.md`. Оркестратор передаёт блок «Соответствие исходному scope» из брифа, полные тексты артефактов, при наличии — фрагмент исходного `proposal.md` из git (`git show <hash>:openspec/changes/<name>/proposal.md`, где `<hash>` — коммит создания change или первый коммит с каталогом change; если недоступно — явно указать в промпте «исторический proposal недоступен»).
3. Сохранить полный отчёт в `openspec/changes/<name>/reports/architecture-extend-coherence-YYYY-MM-DD.md`.
4. Добавить в `debug.md` запись:
   ```markdown
   ## Extend Coherence Audit — YYYY-MM-DD

   - Триггер: semantic | counter | both
   - Drift-check из брифа: pass | drift-warning | scope-violation
   - Вердикт архитектора: coherent | drift-warning | scope-violation
   - Отчёт: `reports/architecture-extend-coherence-YYYY-MM-DD.md`
   - Решение пользователя: accepted recommendations | partial | rejected — <кратко>
   ```
   Поле «Решение пользователя» берётся из уже названного номера брифа, если этот номер выбирает тот же наблюдаемый результат, что рекомендация аудита, оставление в этой заявке или отказ от дописки. Второй вопрос на эти исходы не ставится, форма не вызывается. Списки «оставить / сузить / не делать» и «записать риск / отложить» в чат не копируются. Несогласие аудита пишется в ту же запись одной строкой.

**Если вердикт архитектора — `scope-violation`, а бриф этот исход ещё не выбирал:** вопрос по `.cursor/docs/templates/decision-block.md` § «Ответ закрывает выбор» ставится только когда без него выбранную дописку нельзя записать. Первая фраза — новый факт. Пункты уже закрытого брифа и отдельный пункт «не делать дописку» в вопрос не копируются. Форма на закрытый выбор не вызывается.

Simplicity Check для режима `scope-coherence-audit` **не требуется** (см. `.cursor/rules/architect-gate.mdc`).

---

Architect обязателен также по общим правилам Gate (ниже). Обычный отчёт расширения без coherence сохранять в `reports/architecture-extend-YYYY-MM-DD.md`, если вызывается архитектор по классическим триггерам **после** или **вместо** coherence — не дублировать два полных прохода без необходимости; при одновременном срабатывании 5a и классических триггеров достаточно **одного** вызова с приоритетом шаблона **scope coherence audit**, если пользователь не запросил явно отдельное архитектурное решение по API/перехватам.

Architect обязателен, если:

- source содержит `ARCHITECTURE` finding;
- предлагается изменить точку расширения (`&Перед`, `&После`, `&Вместо`, `&ИзменениеИКонтроль`);
- меняется контракт/export/API;
- требуется новый объект метаданных;
- есть несколько альтернатив реализации без выбранного решения;
- пересматривается уже зафиксированный `design.md` approach;
- решение затрагивает 2+ файла или UX-сценарий.

Замена значения (класс в §1c `.cursor/skills/openspec-verify-change/SKILL.md`) не считается изменением пользовательского сценария для обязательного вызова архитектора по этому списку. Счётчик дополнений без архитектора (Триггер 2, строки `Architect Gate:` в `debug.md`) такие записи считает. Объективный триггер счётчика в `.cursor/rules/architect-gate.mdc` не меняется.

Для `--code-sync` architect **не обязателен**, если не меняется Behavior Contract / ADR / точка расширения, а артефакты только догоняют фактический код. Если фактический код вводит новый подход (новая точка перехвата, новый контракт, сосуществование расширений), проверить обычные триггеры выше.

Перед вызовом architect:

- выполнить ADR Discovery по `openspec/adrs/`;
- выполнить KB Discovery по `.cursor/rules/knowledge-format.mdc` § DISCOVERY;
- передать `## Existing Knowledge` по правилам проекта.

Если архитектор вызывался **только** по п. 5a (Scope Coherence Audit), полный отчёт уже сохранён в `reports/architecture-extend-coherence-YYYY-MM-DD.md`. Иначе сохранить полный отчёт расширения в `openspec/changes/<name>/reports/architecture-extend-YYYY-MM-DD.md`.

Если пользователь явно отказался от architect — записать отказ в `debug.md` / `reports/extend-decision-*.md` и продолжать только если правила допускают отказ.

### 6. Artifact update rules

Порядок правок:

1. `proposal.md` — если меняется scope / Why / What Changes / Impact. При существенной смене доменной темы — **опционально** один вопрос: обновить `comment_suffix` (domain_label) в `## Metadata (comment markers)`? Не блокер extend.
2. `specs/**/spec.md` — delta spec (`ADDED`, `MODIFIED`, `REMOVED`), минимум один Scenario на Requirement.
3. `design.md` — `Existing Mechanisms`, `Design Rationale`, `Decisions`, `Slices`, `Risks`, `Open Questions`.
4. `tasks.md` — slice-aware вставка:
   - один непринятый срез → inside-slice перед `S<N>.accept` (или legacy `S<N>.T<M>`);
   - дефект двух непринятых срезов: при том же видимом результате и том же моменте приёмки раскладка по инварианту размещения в `.cursor/rules/vertical-slices.mdc` (задачи в открытую приёмку этого результата, без отдельного шага и без вопроса); при двух разных уже записанных результатах или при расхождении момента приёмки вопрос человеку остаётся;
   - принятый срез → fix-срез;
   - новая функциональность → новый срез или расширение непринятого, только после Ambiguity Gate;
   - legacy → подходящая секция или «Рефакторинг и качество».
5. `debug.md` — секция `## Extend — YYYY-MM-DD`:
   - источник (`--from-review`, `--from-debug`, ...);
   - что добавлено/изменено;
   - disposition по findings: `accepted`, `rejected`, `deferred` (из `--from-review`: `queue-fix`→accepted, `as-designed`→rejected+причина);
   - **Темы:** идентичность присваивается при первом упоминании — номер разрыва из разбора (`G<N>`) или номер контракта заказчика (`EC-*`). Повтор и сужение наследуют этот номер. Слияние тем по текстовой близости запрещено. Тема без номера в эту строку не сливается с соседней: она без идентичности и живёт на запасном счёте правок.
   - **`Architect Gate:`** — **обязательное** поле в каждой секции `## Extend —`. Значение: либо ссылка на отчёт (`reports/architecture-extend-*.md` / `architecture-extend-coherence-*.md` / `architecture-loop-redesign-*.md`), либо одно из `не вызывался` / `не требовался` / `declined` / `—`. Поле — детерминированный вход счётчика **M** Триггера 2 (§5a); без него M недосчитывает раунды без архитектора.
   - при классе «замена значения» — строки `Класс изменения: замена значения (<атрибут>: <было> → <стало>)` и `Проверка: не требуется` (формат читает строка §1c «все изменения с прошлого снимка объяснены записями § Extend класса „замена значения“»); если запрашивалось короткое мнение — его вывод в ту же запись.
   - ссылки на отчёты architect/explorer;
   - следующий шаг.
   - если запись объясняет дельту узлов — в ней назван каждый изменившийся узел: файл и сам узел (сценарий, задача или раздел). Предикат тот же, что у входа разработки. Неназванный узел запись годной не делает.
6. **External Contract Ledger (user-extend, первичное событие):** новое **явное** требование заказчика или **явно принятый** референс из подтверждённого брифа → запись в `## External Contract Ledger` (создать секцию только при первом таком условии). Обычное уточнение, исследовательский вывод и `donor` **не** повышаются автоматически. Поля: `source`, `authority`, `external_contract_id` (`EC-*`), дата, `primary_event_id`, `primary_event_at`, `source_fingerprint` (канон — verify § Load artifacts). Authority явного указания **не** понижать без решения пользователя. Неоднозначная тема → один вопрос классификации. `repair-from-verify` этот пункт **не** выполняет.

### 6a. Verify decision ledger (после user-extend `--from-verify` по decision)

**Триггер:** user-extend с `--from-verify` после decision 3a (ответ пользователя на развилку verify, в том числе пакет ответов одной карточки).

**Пакет ответов.** Если карточка проверки содержала несколько вопросов, все ответы записываются **одной** секцией `## Extend —` и одним проходом этого шага: каждый ответ закрывает свою тему, второй заход дополнения ради остальных ответов той же карточки не требуется. После такой записи следующий прогон эти темы повторно не задаёт.

**Действия (до следующего шага по исходу таблицы §1c, без ожидания следующего verification YAML):**

1. Добавить/обновить `debug.md` § **`## Verify decision ledger`** (YAML-блок, agent-only):
   ```yaml
   closed_decisions:
     - id: <snake_case>
       summary: "<проза>"
       closed_at: "YYYY-MM-DD"
       source: verify-user-answer
       confirmed_by: user
       premise: {claim: "<утверждение>", anchor: "<путь:строка или reports/файл#якорь>"}  # либо premise: none
       authority: customer-direct | accepted-reference   # только если развилка несла внешнее условие
       external_contract_id: EC-*                        # парный id темы; иначе поля не писать
   open_decision_id: null
   decision_round: <N+1>
   verify_depth: incremental
   assumptions_accepted: []
   ```
   Если закрываемая развилка — внешнее условие: **обязательны** `authority`, `external_contract_id`, `confirmed_by: user`. Обычная workflow-развилка эти поля **не** получает (детектор verify молчит).
2. **Обязательно** добавить зеркало в `design.md` § **`## Решения verify (зафиксировано)`** — 1–2 строки прозой **без** `id:` (не дублировать параграфы из `## Decisions`) и строку предпосылки: утверждение и доказательство, либо пометка, что решение процессное (`premise: none`). Это **человекочитаемый источник**, из которого `/opsx:apply` воспроизводит решение прозой (apply не читает YAML-ledger для чата). Пропуск этого шага оставит apply без прозы и вернёт голый код развилки — недопустимо.
2a. **Ответ на эскалацию опровержения.** Писать **новую** запись по тому же `decision_id` с `closed_at` позже `detected_at` открытого опровержения. При смене выбора — новая `premise`. Запись в `refuted_premises[]` и прежний ответ заказчика не переписывать. Тема закрывается только этой более новой записью.
3. Удалить из `open_known_questions` (если велся в debug или последнем verification snapshot) темы, закрытые этим decision.
4. Internal mapping: парсинг ответа пользователя → `decision_id` + вариант; при неоднозначности — один уточняющий вопрос **прозой**.
5. **External Contract Ledger:** материализовать или обновить связанную тему `EC-*` (schema — `openspec-verify-change/SKILL.md` § Load artifacts): `primary_event_id`, `primary_event_at`, `source_fingerprint`, `confirmation`/`parity` по ответу. `repair-from-verify` эти поля **не** пишет и **не** ставит `confirmed_by: user`.

**repair-from-verify:** ledger **не** меняет `decision_round`; только технические правки design/tasks.

### 6c. Repair-from-verify: slice acceptance remediation

**Триггер:** internal repair-from-verify; в `quality-control-*.md` или verification report есть блоки `### Remediation (auto-repair)` для slice acceptance alerts.

**Ограничения:** repair **не** ставит `[x]` на accept; **не** архивирует; **не** меняет scope/spec Requirement без decision. Слияние срезов, у которых видимый результат и момент приёмки совпадают, идёт по инварианту размещения в `.cursor/rules/vertical-slices.mdc`: вопрос не нужен, уже открытая приёмка из текста ошибки снимается, а не остаётся. Когда результат или момент приёмки расходятся, решение человека остаётся.

**Алгоритм:**

1. Parse все `Remediation (auto-repair)` из последнего `reports/quality-control-*.md`.
2. Порядок правок: `design.md` (`## Slices`, матрица, Primary column) → `tasks.md` (metadata, accept, merge) → sync `**Связь со spec:**`.
3. По alert-id:
   - `primary-acceptance-missing` — добавить `**Primary acceptance:**` в metadata; первый sub-bullet `**Primary (обязательно):**` в `S<N>.accept` из Behavior Contract / design.
   - `accept-bullets-missing-scenario` — optional sub-bullet в `S<N>.accept` **или** agent `S<N>.<M>` «верифицировать по коду» **или** explorer в apply; user IB spike **запрещён** (User Task Contract).
   - `acceptance-simplicity-overload` — оставить один mandatory Primary; остальные → «(опционально)» или `S<N>.<M>`.
   - `slice-not-vertical` / `slice-foundation-with-gate` — делегировать **onec-code-architect** `mode=slice-restructuring`; merge foundation → consumer; затем post-merge checklist ниже.
4. Append `debug.md` § `## Verify repair — slice acceptance` (дата, alerts, files touched).

**Post-merge checklist** (после merge foundation → consumer):

1. Перенумерация `# Срез S<N>` и `S<N>.<M>` без пропусков.
2. `**Зависимости:**` пересчитаны; нет ссылок на слитый срез.
3. Ровно один `S<N>.accept` + `<!-- slice-gate -->` на оставшийся срез.
4. `**Primary acceptance:**` синхронны в design и tasks.
5. Append `debug.md` § `## Verify repair — slice merge` (было S1+S2 → стало S1).
6. Grep: нет orphan `S<K>.` в задачах других срезов.

### 6d. Repair-from-verify: user task contract

**Триггер:** internal repair-from-verify; в `quality-control-*.md` или verification report есть `user-task-contract-violation` (CRITICAL).

**Ограничения:** repair **не** ставит `[x]`; **не** меняет scope/spec Requirement без decision; `[x]` задачи **не** перенумеровывать.

**Алгоритм:**

1. Удалить нарушающие `S<N>.<M>` (user runtime-spike).
2. Grep `tasks.md` и снять условные зависимости: «При успешном verify S*.2», «после verify S*», «после стенда».
3. Слить blocked кодовые задачи в одну без условия «после стенда».
4. `design.md`: open question из spike → § Assumptions; § Risks — «runtime-подтверждение в Primary accept среза».
5. Перенумеровать только `[ ]` задачи; `[x]` не трогать (номера выполненных могут остаться с gap).
6. Append `debug.md` § `## Verify repair — user task contract` (дата, удалённые задачи, files touched).

### 6b. Code-sync update rules (`--code-sync`)

После подтверждения брифа:

1. Делегировать `onec-code-explorer` с точным списком файлов из `tasks.md`/`debug.md`/reports; запросить:
   - реальные процедуры/функции/аннотации;
   - порядок вызовов;
   - расхождения `artifact says` vs `code says`;
   - цитаты `file:line` для каждого вывода.
2. Сохранить полный отчёт в `reports/exploration-code-sync-YYYY-MM-DD.md`.
3. Оркестратор перепроверяет ключевые цитаты точечным `Read` перед правкой артефактов.
4. Обновлять `proposal.md`, `design.md`, `specs/**`, `tasks.md`, `debug.md` так, чтобы они отражали код как source of truth.
5. Если код противоречит Behavior Contract, не «догонять» артефакты молча: остановиться, сформировать decision card (код править через `/opsx:apply` или менять scope через extend).

### 6e. Замена значения

Перед выбором исхода §7 применить к дельте класс «замена значения». Условия класса не копировать: они в §1c `.cursor/skills/openspec-verify-change/SKILL.md`. Сумма раздела решений с обратной подстановкой считается режимом `DecisionsHash` `.cursor/skills/openspec-verify-change/scripts/plan-snapshot.ps1`. Своей копии рецепта нет.

**Оценка воздействия.** Условия 1–5 оцениваются по артефактам ЗНИ. Если из постановки не видно, влияет ли значение на поведение (значением различаются ветки обработки или оно похоже на признак состояния), запросить короткое мнение архитектора об одной этой замене: дельта «было → стало», цитаты затронутых мест, один вопрос о воздействии. Без разбора всей ЗНИ, без альтернатив и без полного архитектурного отчёта. Модель вызова — обычная цепочка архитектора по `.cursor/rules/model-selection.mdc` (не независимый разбор постановки и не сверка готовности задач). Мнение не запрашивается, когда ответ очевиден в обе стороны. Вывод мнения попадает в запись § Extend. Осталось сомнение и после мнения — класс не присваивается, исход выбирает остальная таблица §1c (нужна проверка, если таблица даёт полный проход).

**Поиск старого значения.** Если класс присвоен, до выбора исхода найти старое значение в proposal, design, specs и тексте невыполненных задач и заменить найденные вхождения. Выполненные задачи, `debug.md` и `reports/` в поиск не входят. Область совпадает с §1c.

**Таблица состояний среза** (правило замороженного среза — ссылка на `.cursor/rules/vertical-slices.mdc` § Defect placement, без копии):

| Состояние среза, где живёт значение | Что делает дополнение | Приёмка |
|-------------------------------------|------------------------|---------|
| Задачи с этим значением не выполнены | Правит нормативный текст: proposal, design, specs, текст невыполненных задач. Текст выполненной задачи не переписывает | Та же открытая `S<K>.accept` |
| Задачи выполнены, срез не принят | Текст выполненной задачи не переписывает; добавляет внутри того же среза перед `S<K>.accept` задачу «заменить значение» с поиском старого значения в затронутых файлах | Та же открытая `S<K>.accept` |
| Срез принят | Новый срез с одной задачей замены и своей приёмкой | Новая `S<N+1>.accept` |

Во всех трёх состояниях исход — «проверка не требуется». Не выполнено хотя бы одно условие класса (нет первой полной проверки, повторная замена того же значения до приёмки, новое значение занято другим состоянием, порог или смена формулы, момента, порядка шагов, новый сценарий) — класс не присваивается; исход даёт остальная таблица §1c.

### 7. Verification Gate

После обновления артефактов:

- проверить, что tasks/spec/design согласованы по названиям срезов и сценариев;
- если specs менялись — пройти Delta Specs Gate;
- если добавлены задачи фикса — проверить defect placement invariant из `vertical-slices.mdc`;
- если запуск был `--code-sync` — выполнить Code-Truth Gate из `.cursor/rules/code-truth-gate.mdc`; `phantom-symbol` после синхронизации = BLOCKER до повторной правки артефактов;
- **User Task Contract (user-extend):** mechanical grep DENY/ALLOW (`vertical-slices.mdc` § User Task Contract) на добавленные/изменённые `S<N>.<M>`; CRITICAL `user-task-contract-violation` → не завершать extend без правки;
- исход проверки постановки — применением таблицы §1c `openspec-verify-change` к дельте этого дополнения; второго классификатора нет. Запись автоматической дописки сама по себе полную проверку не назначает: следующий шаг берётся из §1c. Условия класса и глубины в этот навык не копировать:
  1. **Проверка не требуется** — одна таблица §1c, две причины: класс «замена значения» и строка починки с прежним результатом. Пять условий строки в этот пункт не копировать: они остаются в таблице §1c. Третьего исхода нет. Ответ заказчика внутри выбранного подхода без задач починки в эти две причины не входит: для него остаётся короткая сверка изменённого. Разбор этот исход сам не выбирает. Следующий шаг: `/opsx:apply <name>`. Строка «узлы совпали» остаётся тишиной полного совпадения входов и третьей причиной не становится. Строка «границу не провести» — вопрос без отчёта, не полный разбор и не третья причина. Запись объясняет дельту узлов, только если в ней назван каждый изменившийся узел: файл и сам узел (сценарий, задача или раздел). Предикат тот же, что у входа разработки.
  2. **Достаточно короткой сверки** — таблица относит дельту к точечному, `incremental` или `lite` проходу. Следующий шаг: `/opsx:verify <name>`.
  3. **Нужна проверка** — таблица относит дельту к полному проходу. Следующий шаг: `/opsx:verify <name>`.
- `repair-from-verify` этот выбор исхода не выполняет: как и раньше, без сообщения в чат и без подмены своего шага.
- в чат не дублировать длинный handoff — см. п. 8.

### 8. Handoff

Финальный вывод в **чат** — Chat Surface Contract §2.6 + §3a `.cursor/rules/chat-output-budget-full.mdc`:

- **repair-from-verify (internal):** **нет** сообщения в чат.
- **user-extend, правок не было:** одна строка на языке эффекта: «Артефакты соответствуют запросу, правок не потребовалось.»
- **user-extend, проверка не требуется** (класс «замена значения»): «<атрибут>: было → стало. Проверка постановки не требуется. Следующий шаг: `/opsx:apply <name>`.»
- **user-extend, проверка не требуется** (строка починки с прежним результатом): «Проверка постановки не требуется, следующий шаг — реализация. `/opsx:apply <name>`.»
- **user-extend, достаточно короткой сверки:** «Постановка дополнена. Следующий шаг: `/opsx:verify <name>` — проверка затронет только изменённое.»
- **user-extend, нужна проверка:** «Постановка дополнена, можно проверять. Следующий шаг: `/opsx:verify <name>`.»

В каждом исходе ровно один следующий шаг. В тексте для чата нет жаргона движка. Перечня файлов и internal-команд с флагами нет.

Полный перечень правок — в `debug.md` (`## Extend — YYYY-MM-DD`) и при необходимости `reports/extend-summary-*.md`, **не** в чат.

**Запрещено:** «Обновлено: `tasks.md`, `design.md`, … Дальше: `/opsx:extend --from-verify …`».

Если изменения не внесены из-за неоднозначности — компактная развилка (исключение из однострочного режима).

---

## Integration

- `session-discipline.mdc`: первым tool call при `/opsx:extend` — Read этого скилла; протокол extend действует на каждом follow-up ходе.
- `1c-agent-delegation.mdc`: extend не реализует BSL/XML и не вызывает writer/reviewer (BSL и XML write guard — там).
- `openspec-specs-gate.mdc`: при изменении specs соблюдать delta-формат.
- `vertical-slices.mdc`: все изменения `tasks.md` slice-aware.
- `code-truth-gate.mdc`: `--code-sync` — штатный remediation path для `phantom-symbol` и drift code↔artifacts.
- `verified-cause-gate.mdc`: если вход — defect/RCA, разделять Verified facts и Hypotheses.
- `preserve-subagent-reports.mdc`: сохранять полные отчёты architect/explorer.
- `architect-gate.mdc`: scope-drift триггеры и закрытие Gate через `architecture-extend-coherence-*.md` (см. п. 5a).

---

## Common Follow-up Recommendations

Команды семейства `/opsx:*` должны ссылаться на extend, когда вывод показывает необходимость изменить scope:

- `/review`: `Architecture findings` или findings, противоречащие `design.md` → `/opsx:extend <name> --from-review <report-path>`.
- `/opsx:explore`: следующий шаг после разбора — раздел «Handoff в ЗНИ» навыка исследования. Приём отчёта через `--from-report` остаётся: файл в `temp/reports/…` переезжает в `reports/` этой ЗНИ по правилу сохранения; дальше ссылки на путь в каталоге ЗНИ.
- `/opsx:explain`: журнал прохода → `/opsx:extend <name> --from-report <path>` (`temp/reports/explain-*.md` переезжает; либо уже `openspec/changes/<name>/reports/explain-*.md`).
- `/opsx:verify`: Repair Loop даёт класс `decision` по scope/design/tasks → `/opsx:extend <name> --from-verify <report-path>`.
- `/opsx:apply`: реализация выявила scope mismatch → `/opsx:extend <name>`.
- `/opsx:explore`: есть активный change и обсуждение даёт новое требование — следующий шаг по разделу «Handoff в ЗНИ» навыка исследования.
