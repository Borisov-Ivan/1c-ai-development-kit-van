---
name: openspec-new-change
description: Create or resume an OpenSpec change (ЗНИ) with all artifacts needed for implementation in one go. Picks up the «Постановка ЗНИ» block from chat/handoff as primary input.
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: openspec
  version: "1.0"
  generatedBy: "1.1.1"
---

Создание change (ЗНИ) — generate everything needed to start implementation in one go. Новый change или resume существующего.

**Input**: The user's request may include a change name (kebab-case), a description of what they want to build, or nothing (auto-detect from context).

**Output style:**
- Сводка в чате («что создано», следующий шаг) — шаблон **T-CONFIRM** §5.5 + **Chat Surface Contract** §2.6: handoff на языке эффекта, **без** перечня файлов; если материалы перенесены — одна фраза «материалы разбора перенесены в задачу» (без путей); **один** next step — `/opsx:verify <name>` (не «verify или apply», без auto-chain).
- **Подтверждение постановки перед scaffold:** бриф по `.cursor/docs/templates/brief-card.md` (§5.1 Sync Card). **B0** при свежем `## Постановка ЗНИ` в чате / журнале explain / explore-handoff — **одна информирующая строка без согласования имени** (slug — техническая деталь; END TURN не делается). **B1** при свободном тексте — слот **Изменение** (+ опц. **Затронутое**) + `Подтвердить?`; план работ в чат **запрещён**. **То же короткое подтверждение** (слоты **Изменение** и **Подтвердить?**, ход ждёт ответа, описание и решение до ответа не пишутся), когда имя передано аргументом, а блока постановки нет. Путь с готовым блоком остаётся одной информирующей строкой без подтверждения и без паузы. KB-discovery — internal, в чат не выводится. `temp/briefs/*.md` не создаются.
- **Генерируемые артефакты** `proposal.md`, `design.md`, `tasks.md`, spec deltas — подчиняются §1 «Три слоя» и §3 «Запрет внутренних ID в пользовательских полях»: секции для заказчика/приёмки (`Результат`, `Why`, `What Changes`, `Scope`, `Scenarios`, `Requirements`) — UX-слой; внутренние ID (`S<N>.<M>`, `S<N>.accept`, `D<N>`, `R<N>`, `I<N>`, номера задач `12.9`) — только в `## Slices`, `## Decisions`, `## Tasks`, `## Risks`. Перечисления — нумерованные списки. Перед записью — self-check-5 (§7).

**Steps**

1. **Determine change name**

   a. **If argument provided** — use it as change name (kebab-case).

      Если в контексте сессии, журнале explain (≤48ч) или handoff (≤48ч) уже есть блок `## Постановка ЗНИ` по этой теме — это путь с готовым блоком. Текст информирующей строки не переписывается: «Создаю ЗНИ `<name>` по постановке из чата.» Имя аргумента не заменяется выводом из темы. Подтверждение не спрашивается, ход не останавливается. Дальше шаг 1.25, блок — primary source.

      Если такого блока нет — короткое подтверждение **до** записи описания и решения:
      - Слоты брифа: **Изменение** и **Подтвердить?** План работ в чат не выводить. Ход на этом заканчивается.
      - До ответа не писать описание и решение и не создавать каталог.
      - Согласие: текст ответа считается постановкой (`exploreContext`) на пути с именем. Дальше шаг 1.25. Поле «Architect / verify» этот источник не заполняет и флаг `--skip-architect` не заменяет. Остановка из-за отсутствия блока после согласия не повторяется.
      - Отказ: описание не пишется. В чате одна команда `/opsx:new <name>`. Приглашения начать разбор без задачи нет.

   b. **If no argument — auto-detect from context (приоритет источников: очередь шага серии → чат → explain с постановкой → explore-handoff → legacy → запрос):**

      После исследования шага серии имя папки шага читается из `openspec/roadmaps/<серия>/queue.md` раньше вывода имени из темы блока. Создание без имени после такого исследования берёт это имя, а не имя из темы. Явный заход с серией и номером для этого достаточен. Правило уникальности, конфликт, повтор имени и выбор этапа номером для заявки, которой нет в серии, не меняются.

      0. **Chat short-circuit (приоритет 1):** Найти в **контексте текущей сессии** **самый свежий** блок `## Постановка ЗНИ` (формат — см. `openspec-explore/SKILL.md`, секция «Финал bug-профиля»; legacy-заголовок `## Для /opsx:ff` распознаётся как синоним). **Критерий совпадения темы:** при `/opsx:new` без аргумента берётся последний блок в сессии; при `/opsx:new <name>` — сверка `<name>` со slug темы или путями из «Файлы»; при сомнении — один текстовый вопрос. Если найден:
         - **B0** — одна информирующая строка: «Создаю ЗНИ `<slug>` по постановке из чата.» — **без согласования имени, без END TURN**; сразу к шагу 1.5. Slug — техническая деталь; переименование — только по явной просьбе пользователя.
         - Имя change: если создание идёт после исследования шага серии — имя папки этого шага из очереди, не вывод из темы. Иначе derive из **темы** блока / брифа explore (2–4 значимых слова kebab-case), не из «Что менять»/«Файлы».
         - `exploreContext` = разобранные поля блока (полный список — шаг 1.25). Это **primary source** для `proposal`, `design`, `tasks`; не пересобирать вручную.
      1. **Журнал explain с постановкой (приоритет 2):** `Glob temp/reports/explain-*.md` за последние **48 часов**; при совпадении темы — Read; если есть секция `## Постановка ЗНИ` → `exploreContext` (полный журнал — доп. контекст: заметки, цитаты). **B0:** «Создаю ЗНИ `<name>` из журнала explain.» — без согласования имени.
      2. **Handoff-файл explore (приоритет 3):** `Glob temp/explore-handoff-*.md` за последние **48 часов**. Если найден свежий файл, тема совпадает:
         - Read; извлечь блок `## Постановка ЗНИ` (тот же формат; legacy `## Для /opsx:ff` — синоним) → `exploreContext`.
         - **B0:** «Создаю ЗНИ `<name>` из handoff.» — без согласования имени.
      3. **Legacy-источники (приоритет 4, только если шаги 0–2 пусты и пользователь явно сослался на старый файл):** `openspec/sessions/*/analysis.md` (`## Готовый материал для ЗНИ`) или `temp/explore-summary-*.md` (поля `Architect Gate`, `Ключевые решения`, `Knowledge findings`, `Рекомендации по срезам`) → `exploreContext`. **B0:** «Создаю ЗНИ `<name>` из legacy-файла.»
      4. **`openspec list --json`:** если ровно 1 активный change с незакрытыми артефактами — одна строка в чат: «Найден активный change `<name>` с незакрытыми артефактами. Продолжить — дописываем его, новую заявку не создаём. Новый — эта заявка не меняется, создаём другую.» (текстом). Второй вопрос «точно эту?» не ставится.
      5. **Запрос пользователю (последний шаг):** «Не нашёл готовой постановки в чате, журнале explain или handoff. Опишите change — оформлю по шаблону.» Derive kebab-case name из описания; здесь бриф **B1** с «Подтвердить?». Подтверждённый ответ на этом пути (имени ещё не было) постановкой для снятия остановки не считается.

   **IMPORTANT**: имя change не согласовывается отдельно (B0). Подтверждение постановки нужно на пути B1 (свободный текст, шаг 1b.5) и на пути с именем без блока. На пути с готовым блоком подтверждения нет. Постановкой для снятия остановки считается только подтверждённый ответ на пути с именем.

1.25. **Explore / Session Context Gate**

   После определения имени change зафиксировать `exploreContext` (тот же приоритет источников, что в шаге 1b):
   - Если на шаге 1b.0 уже найден блок `## Постановка ЗНИ` в чате — использовать его (primary).
   - Если на шаге 1b.1 уже прочитан `temp/reports/explain-*.md` с `## Постановка ЗНИ` — использовать его (журнал — доп. контекст).
   - Если на шаге 1b.2 уже прочитан `temp/explore-handoff-*.md` — использовать его.
   - Если на шаге 1b.3 уже прочитан legacy-источник — использовать его.
   - Если имя передано аргументом и `exploreContext` ещё не задан — сначала просмотреть контекст сессии на блок `## Постановка ЗНИ` (или legacy `## Для /opsx:ff`), затем `Glob temp/reports/explain-*.md` (≤48ч, с секцией постановки), затем `Glob temp/explore-handoff-*.md` (≤48ч); legacy-файлы — только по явной ссылке пользователя.

   **Handoff Contract — поля блока `## Постановка ЗНИ`:** см. `templates/handoff-contract.md` (при обрезке SKILL — Read шаблон во втором батче).

   Для legacy-источников — поля из `templates/handoff-contract.md` (legacy-блок).
   - Если найден блок `## Постановка ЗНИ` (в чате, журнале explain или handoff) — это **primary source** для `proposal`, `design`, `specs`, `tasks`; не пересобирать вручную.
   - Если источник старше 48 часов или не относится к change — считать, что `exploreContext` отсутствует.
   - Если `exploreContext` отсутствует, это не блокирует простой запуск new. Design Gate ниже выполнит hard-gate только при структурных триггерах.

1.5. **Metadata Gate (MANDATORY для нового change)**

   Карточка проекта — по обходу `.cursor/rules/1c-agent-delegation.mdc`. Файл есть — секция **«Разработчик по умолчанию»** → `defaultDeveloper` (ФИО с пробелами, trim), `cfMarkerPrefix`. Файла нет — создание не останавливается, карточку не создаёт; для доказанного kit-only вопрос имени разработчика не задаётся. Baseline запреты domain_label — `.cursor/docs/marker-canon.md` ⊕ project overlay.

   **Resume (каталог `openspec/changes/<name>/` уже существует):**
   - Если `proposal.md` есть и `developer` заполнен (не `<ФИО>` / `<developer>`) — **не спрашивать** Metadata Gate; использовать metadata из proposal. Значение `n/a` (kit-only) — заполненный закрытый гейт, не переспрашивать.
   - Если `developer` — плейсхолдер, а `defaultDeveloper` в project.md задан — один проход как ниже (только `comment_suffix`; шаги 2b–2c/3).
   - Если оба плейсхолдера и нет `defaultDeveloper` — полный проход 2a → 2b → 2c/3.

   **Пропуск vs вопрос (kit-only / BSL) — до 2a, не по Impact** (его ещё нет). Смотреть постановку, блок «Постановка ЗНИ», текст запроса и поля «Что менять» / «Файлы»:
   - **Спросить** (проход 2a–2c), если есть `.bsl` или модули в `src/` / расширении.
   - **Спросить**, если постановка на деловом языке без литерала `.bsl` и kit-only не доказан (сомнение, не молчаливый `n/a`).
   - **Пропустить вопрос только при доказанном kit-only:** охват исключительно `.cursor/**`, `openspec/**` и документы kit; нет `.bsl`, нет `src/`, нет модулей расширения. Записать `developer: n/a`, пустой `comment_suffix`, `marker_style: minimal` **без** карточки выбора; **не** END TURN на ответ маркера; гейт **закрыт**. `n/a` не плейсхолдер «пропущен молча» и не даёт WARNING плейсхолдера в сводке.
   Молчаливый пропуск при `.bsl` / `src/` в постановке **по-прежнему запрещён**.

   **Новый change — агент собирает черновик описания (`comment_suffix`) и предлагает принять** (выбор, а не сочинение):

   **Инвариант:** `AskQuestion` — только когда **и** `developer` известен (из project.md или шага 2a), **и** черновик `comment_suffix` собран. Иначе — текстовый вопрос (описание и/или ФИО по порядку).

   2a. **Если `defaultDeveloper` пуст** — один текстовый вопрос только ФИО: «ФИО для маркеров (Фамилия И.О.)» → `developer` (нормализовать пробелы в инициалах). Не смешивать с описанием в одном сообщении. **Иначе** — `developer` = `defaultDeveloper` (trim), без вопроса.

   2b. **Собрать черновик `comment_suffix`** (по убыванию приоритета): поле **«Тема маркера»** из блока `## Постановка ЗНИ` → выжимка из «Симптом»/«Что менять» блока → фраза из Why / What Changes. Требования: 1 фраза по-русски «что меняем и зачем», не kebab-name change, не process-метка (baseline — `.cursor/docs/marker-canon.md` § baseline запреты).

   2c. **Если черновик собран и `developer` известен** — один `AskQuestion` только про описание. Текст prompt (не опции):

   ```markdown
   Разработчик: {developer} (из project.md) — не меняется.

   Черновик описания: «{comment_suffix}»

   Preview (cfe, дата подставится при apply):
   // +++ {developer} {dd.MM.yyyy} {comment_suffix}
   ```

   - `{date}` = сегодня `dd.MM.yyyy`. При опции «Без описания» — preview без `{comment_suffix}`.
   - Опции: «Принять черновик» / «Без описания — только ФИО и дата» / Other.
   - **Preview на шаге 1.5:** scope (`cfe` / `cf`) ещё неизвестен — tasks создаются позже. В gate показывать **cfe-preview** как иллюстрацию transport; полный scope-specific preview — в `/opsx:status` и apply. Cf-формат — в status после tasks.

   3. **Если черновик собрать не из чего** (нет блока, нет Why) — fallback: один текстовый вопрос «Описание для маркера (1 фраза по-русски: что меняем и зачем; можно пусто)». Если `developer` ещё не известен — сначала шаг 2a. Не «ФИО + domain_label» в одном сообщении.

   4. **Soft-reject** (fallback-путь и Other): ответ матчит baseline запретам `marker-canon.md` (и project overlay) → одна строка «это process-метка, укажите доменное пояснение» и повтор (не писать в proposal). При известном `developer`: Other с `// +++ …` или ФИО в начале → «укажите только описание» и повтор.

   **Чистота гейта (HALT):** в вопрос Metadata Gate **запрещено** подмешивать другие решения (развилки A/B, выбор дизайна, имя change, Mode Gate формы). Открытые развилки из постановки идут отдельной карточкой через поле «Открытые решения» (шаг 1.25).

   **Инвариант одного вопроса выбора за ход:** в одном сообщении оркестратора — не больше одного `AskQuestion` / нумерованного взаимоисключающего выбора. Пакет независимых продуктовых вопросов (шаг 5.e.2) эта проверка не разрезает: он остаётся одним сообщением. После вопроса Metadata Gate — **END TURN** (дождаться ответа). **Запрещено** в том же ходе вызывать Mode Gate (шаг 1.55 / design-stage), Design Gate selection или любой второй вопрос выбора. Вопрос про маркер автора и вопрос про способ поставки формы остаются разными ходами.

   **Оговорка к инварианту:** пакет независимых продуктовых вопросов одним сообщением (шаг 5.e.2) — один акт выбора, не второй вопрос. Пошаговые гейты с зависимыми ответами (маркер, режим формы, выбор постановки) остаются по одному за ход. Вопрос о нарезке в этот список не входит.

   Парсинг ответа (fallback/Other):
   - «Принять черновик» → `comment_suffix` = черновик, `marker_style: canonical`.
   - «Без описания — только ФИО и дата» → `comment_suffix:` пусто, `marker_style: minimal`.
   - При известном `developer` (из project или 2a): Other → **только** `comment_suffix`; строки вида `// +++ …` или ФИО в начале — отклонить (см. soft-reject выше).
   - Combined fallback (нет `developer`, один текстовый ответ на шаге 3): первая часть → `developer` (нормализовать пробелы в инициалах); остаток → `comment_suffix` — **только** для шага 3 без AskQuestion.
   - Пустой suffix при новом change → только при явном выборе «Без описания — только ФИО и дата» или пустом текстовом ответе на шаге 3 (`marker_style: minimal`).

   Допустимо: `пропустить` / `позже` → `developer: <ФИО>`, `marker_style: canonical`, follow-up F1; `отмена` / `стоп` → завершить сессию new.

   **После первого указания ФИО** (когда в project.md не было значения) — предложить записать в «Разработчик по умолчанию» по `.cursor/rules/capture-to-project.mdc`.

   **STOP / END TURN:** дождаться ответа (кроме resume с валидным proposal metadata). После сообщения с вопросом Metadata — завершить ход; Mode Gate и прочие выборы — только в последующих сообщениях.

   **Guardrail:** `openspec new change` до закрытия Metadata Gate для **нового** change запрещён. Закрытие = ответ на вопрос маркера **или** запись kit-only (`developer: n/a`, `marker_style: minimal`).

   Запись в `proposal.md` (шаг 5) — **канонический формат** (не list с `zni_id` / `zni_name` / `generate_tz`):
   ```markdown
   ## Metadata (comment markers)

   developer: <ФИО>
   comment_suffix: <domain_label; пусто только при marker_style: minimal>
   marker_style: canonical
   ```

   **Парсинг Metadata (resume / read):** поддерживать оба формата в proposal:
   - yaml-like: `developer:`, `comment_suffix:`, `marker_style:`
   - list: `- **developer:**`, `- **comment_suffix:**`, `- **marker_style:**`
   Follow-up при плейсхолдере: `- [ ] F1 Заполнить developer в proposal.md (и при необходимости project.md) до первого кода`

1.55. **Forms Mode Gate — не здесь (этап design)**

   Вопрос режима поставки **управляемой формы** задаётся **на этапе design** (шаг 5.d.1), после стабилизации списка форм в scope — **не** сразу после Metadata и **не** до scaffold. Макет (Template/MXL) в `/opsx:new` **не** спрашивается (политика макета — на apply, см. `forms-mxl-mode-gate.mdc`).

   При создании `proposal.md` всегда добавлять секцию `## Forms mode` (см. шаг 5.a): без форм / kit → `form_mode: n/a`; при формах в постановке допустим черновик `form_mode: n/a` или пустой map до цикла Mode на design — финальные режимы дописываются на шаге 5.d.1.

   **Не в том же ходе, что Metadata Gate:** запрещено вызывать Mode Gate формы в сообщении с вопросом маркера / любым вторым выбором.

1.56. **Frontload материальных вопросов (до apply)**

   До передачи на `/opsx:apply` собрать в new/extend: Mode Gate **форм** на design (если есть формы в scope), открытые продуктовые развилки, triage-маршрут при сомнении (см. `task-triage.mdc`). Не оставлять серию уточнений «на потом в apply». Mode-вопрос макета в new **не** входит в frontload.

   Второй пакет этот шаг **не** задаёт. Если пакет продуктовых развилок до первой проверки уже собран (шаг 5.e.2), здесь только проверка: непомеченных продуктовых развилок не осталось. Нашлась непомеченная — вернуть её в шаг 5.e.2, не задавать новый пакет.

2. **Create or resume the change directory**

   Проверить: существует ли `openspec/changes/<name>/`.

   **Если каталог существует (resume):**
   - **НЕ** вызывать `openspec new change`. Второй каталог не создаётся.
   - Если в `proposal.md` описание уже есть, требований ещё нет (нет `specs/**/*.md`), и в чате нет блока `## Постановка ЗНИ`:
     - Подтверждение строится из записанного описания: слоты **Изменение** и **Подтвердить?**. Ход ждёт ответа. Описание заново не пишется.
     - Уже записанные разработчик и режим формы не переспрашиваются (resume шага 1.5 и шаг 5.d.1 п.4).
     - Согласие: ответ считается постановкой на пути с именем; дозавершение продолжается тем же именем с шага 2.1.
     - Отказ: одна команда `/opsx:new <name>`. Приглашения начать разбор без задачи нет.
   - Если требования уже есть, а списка задач ещё нет, найденная причина сверяется с уже записанными описанием, решением и требованиями. Если её там нет, она сначала вносится туда, затем создаются задачи. Источник находки — блок в чате, иначе `debug.md` и `reports/` этой заявки после короткого подтверждения, что изменится и откуда взято. Гипотеза вносится с пометкой. Если находка уже записана или её нет нигде, одна строка и продолжение без вопроса. Содержание правил правки берётся из §6 навыка дописывания, порядок остаётся у создания: решение, проверка решения, требования, затем задачи. След — отдельная запись продолжения в `debug.md`, не секция дополнения заявки. Если изменились решение или контракт поведения, проверка решения идёт заново до списка задач. Отчёт, написанный до внесения находки, этот повтор не закрывает. Если добавился сценарий, раздел срезов пересобирается до задач. Дописывание для этого случая не вызывается.
   - Иначе — одна строка в чат: «Дозавершаю ЗНИ `<name>` (resume)» и переход к шагу 2.1.
   - Если каталог заявки уже есть, повторного предложения привязать имя к узлу нет. Шаг карты серии ниже на продолжении не запускается.

   **Если каталога нет (новый change):**

   **Поиск имени до каталога.** До `openspec new change` ищут текущее имя папки в очередях живых серий `openspec/roadmaps/*/queue.md`. Каталог `openspec/roadmaps/archive/` и очереди внутри него в этот поиск не входят и живой серией не считаются. При одной серии имя ищут в ней. Вопрос о членстве и запись узла остаются после появления каталога. Правило уникальности имени заявки, конфликт и членство в серии не меняются.

   Если создание вызвано без имени после исследования шага, берут имя папки этого шага из очереди, а не имя из темы. Заявка по исследованному шагу создаётся под именем этого шага. Другое имя — обновление имени шага после согласия, не новый шаг.

   Имя стоит больше чем у одного узла — назвать узлы, серии и номера, серию не спрашивать, каталог заявки не создавать, узел не писать и карту не менять. Выход: в разборе дать другому узлу другое свободное имя. Если человек сам назвал одну из этих серий или назвал другую серию, которой среди них нет, исход тот же. Прежнего ожидания выбора серии нет.

   Ровно одно совпадение, и человек не назвал другую серию и другой узел — это шаг самой заявки. Названная серия, в которой это имя и стоит, другой не считается. Каталог создаётся. Вопрос о привязке и вопрос карты не задаются, карта не меняется.

   Конфликт — человек назвал другую серию или другой узел, а имя стоит не там. Имя не записывают, серию не спрашивают и предлагают другое свободное имя. Свободным для имени взамен считается имя, которого нет ни у одного узла любой серии и нет среди открытых и архивных заявок. Пока свободное имя не выбрано, каталог заявки с занятым именем не создаётся и карта не меняется.

   Имени нет ни у одного узла — каталог создаётся, дальше вопрос членства.

   Когда поиск пропускает к каталогу:
   ```bash
   openspec new change "<name>"
   ```
   Создаёт scaffold в `openspec/changes/<name>/`.

   **Карта серии — только новая заявка, не продолжение.** Вопрос про карту не ставить в одном ходе с вопросом маркера и не подменять им единственный следующий шаг `/opsx:verify`. Ссылка в паспорте серию не выбирает. Пустой каталог `openspec/roadmaps/` без живых папок серий картой не считать и вопрос про карту не задавать. Каталог `archive` живой серией не считать.

   1. Поиск имени уже выполнен до каталога. После каталога пару не выбирают и карту из-за повтора не пишут.
   2. Ровно одно совпадение уже разобрано до каталога: вопрос о привязке и вопрос карты не задавать, карту не менять.
   3. Имени нет ни в одной серии — спросить членство. Серию спрашивать только после согласия войти. Этап и запись нового узла — только в выбранную серию и только после явного согласия. Отказ карту не меняет. Отсутствие имени не повод предлагать обновить имя.
   4. Если в выбранной серии нет узлов, этап не предлагать. После согласия писать первый узел: следующий свободный номер, новое имя, свой бриф, пустые цель, этап и зависимости. Без согласия карту не писать.
   5. Если узлы есть, этап предлагать постоянным номером узла. Несколько узлов с одним этапом различать номером. Выбор номера старый узел не переименовывает и указанием узла не считается.
   6. Если имени нет и человек выбрал номер узла, у которого уже записано другое будущее имя, писать новый узел: следующий свободный номер, выбранный этап и новое имя папки. Цель, бриф и зависимости со старого узла не копировать. У нового узла свой бриф; цель и зависимости оставить пустыми, пока их не запишут отдельно. Старый узел свои поля и имя сохраняет. Старый узел имя меняет только если человек отдельно указал этот узел явной фразой.
   7. Повтор имени больше чем у одного узла разобран до каталога: каталог не создают, узел не пишут, карту не меняют, серию не спрашивают.
   8. Обновить имя узла и сохранить старое в прежних только после согласия привязать заявку к конкретному узлу, чьё имя другое. Указание узла — явная фраза человека. Совпадение имени карту не меняет и членство не спрашивает. Выбор этапа согласием на узел этого этапа не считать. Зависимости остаются на номере. Бриф узла эта правка не стирает. Предлагать обновить имя только пока оно свободно во всех сериях и не совпадает с другой открытой или архивной заявкой. Если это имя уже занято другим узлом любой серии, старому узлу его не записывать.

   - Перейти к шагу 2.1.

2.1. **Перенос отчётов исследования**

   Сразу после появления каталога `openspec/changes/<name>/` (новый scaffold **или** resume), **до** записи proposal/design и **до** Design Gate:

   - Выполнить переезд по `.cursor/rules/preserve-subagent-reports.mdc` § «Переезд в каталог ЗНИ». Алгоритм отбора в скилл **не** копировать.
   - Переписать `report: temp/reports/X` на `reports/X` в постановке (`exploreContext`) и далее в `design.md` при записи.
   - Нет кандидатов — не останавливать, не требовать «приложите отчёт».
   - Resume — тот же шаг идемпотентно.
   - После переезда ingest файла передачи и журнала explain: `openspec/changes/<name>/reports/<basename>` (не только `temp/explore-handoff-*` / `temp/reports/explain-*`).
   - В финальном сообщении: если был переезд — одна фраза «материалы разбора перенесены в задачу»; **не** печатать перечень путей. Тихий пропуск — фразу не добавлять.

3. **Read project context**
   Карточка проекта — по обходу `.cursor/rules/1c-agent-delegation.mdc`. Файл есть — ограничения проекта (editing rules, allowed directories, conventions). Файла нет — создание не останавливается и карточку не создаёт.
   All subsequent artifacts (proposal, design, tasks, specs) MUST respect these constraints.
   In particular: if project.md restricts edits to specific directories (e.g., only cfe/, not cf/) —
   design and tasks MUST NOT propose changes outside allowed directories.

4. **Get the artifact build order**
   ```bash
   openspec status --change "<name>" --json
   ```
   Parse the JSON to get:
   - `applyRequires`: array of artifact IDs needed before implementation (e.g., `["tasks"]`)
   - `artifacts`: list of all artifacts with their status and dependencies

5. **Create artifacts in sequence until apply-ready**

   Порядок один: постановка, решение без срезов, проверка решения, требования, раздел срезов в решении, задачи. Срезы собираются после требований, потому что ссылаются на их сценарии. Заголовки шагов проверки решения и нарезки этому порядку следуют.

   Use the **TodoWrite tool** to track progress through the artifacts.

   **Error handling (MANDATORY for all Task delegations in new):**
   Strictly follow the Subagent result protocol from `.cursor/rules/chat-output-budget.mdc` §5:
   - For `interrupted-by-user`: PAUSE and ask the user how to proceed.
   - For `failed`: двухшаговая цепочка `model-selection.mdc` (шаг 2 = тот же агент **без** `model=`). После исчерпания — СТОП + канон бюджета §5; **не** подменять отчёт субагента текстом оркестратора и **не** «делать упрощённый вариант сам».
   - **NEVER silently skip** an artifact and **NEVER invent error causes** (like "timeout") without evidence. Every `applyRequires` artifact MUST be written to disk before the new session ends.

   Loop through artifacts in dependency order (artifacts with no pending dependencies first):

   a. **For each artifact that is `ready` (dependencies satisfied)**:
      - Get instructions:
        ```bash
        openspec instructions <artifact-id> --change "<name>" --json
        ```
      - The instructions JSON includes:
        - `context`: Project background (constraints for you - do NOT include in output)
        - `rules`: Artifact-specific rules (constraints for you - do NOT include in output)
        - `template`: The structure to use for your output file
        - `instruction`: Schema-specific guidance for this artifact type
        - `outputPath`: Where to write the artifact
        - `dependencies`: Completed artifacts to read for context
      - Read any completed dependency files for context
      - If the change name/brief was derived from a `## Постановка ЗНИ` block (chat, `temp/reports/explain-*.md`, or `temp/explore-handoff-*.md`) — or from a legacy-файла по явной ссылке пользователя (шаг 1.b, «Legacy-источники») — use it as `exploreContext` for `proposal`, `design`, `specs`, and `tasks` (verified sections only; hypotheses — с пометкой `[hypothesis: план]`).
      - If `exploreContext` exists, use it as source context for `proposal`, `design`, `specs`, and `tasks`: для нового формата (`## Постановка ЗНИ`) — «Что менять» и «Приёмка» (если постановка про дефект — ещё «Симптом») → первый раздел `## Результат`; Симптом → `## Why`, Корневая причина / Что менять → `## What Changes` / scope, Файлы → `## Scope`, Приёмка → `## Acceptance Criteria` / scenarios, Связь с архивом → `## Decisions` (extends/precedent), Architect/verify → Design Gate, Срезы (черновик) → подсказка `## Slices`, Тема маркера → Metadata Gate, **Открытые решения → `design.md` § Открытые вопросы** (и карточка решения пользователю до apply, если решение блокирующее). Для legacy — `Ключевые решения` → scope/design rationale, `Knowledge findings` → context/assumptions, `Рекомендации по срезам` → `## Slices`, `Architect Gate` → Design Gate. Treat `exploreContext` as verified investigation context only to the extent its reports are referenced; do not invent code facts from prose.
      - **Special case: `tasks` artifact (slice-aware task decomposition)**:
        Before delegating tasks, the **Slice Generation Gate** must have been passed (see step 5e.1 below) and design.md MUST contain a `## Slices` section.

        Delegate to **onec-code-architect** with the "Architect — slice-aware task decomposition" template (`1c-agent-patterns/architect.md`).
        Pass: paths to proposal.md, design.md (with approved `## Slices` section, включая `### Матрица приёмки` если есть), specs/, and the `template` from instructions.

        **Primary acceptance context (правило среза 6):** в промпт архитектору явно передать:
        - Primary acceptance per slice из design.md `## Slices`.
        - Требование: в каждом срезе **ровно одна** `S<N>.accept`:
          ```
          - [ ] S<N>.accept Принять срез S<N> «<имя>» — <бизнес-результат>:
            - **Primary (обязательно):** <шаги из **Primary acceptance:**>
            - Scenario «<имя>» (опционально): <…>
          ```
          `[x]` = Primary пройден. Остальные Scenario — optional или `S<N>.<M>`.
        - Metadata: `**Primary acceptance:**` обязателен при `# Срез S<N>`.
        - **User Task Contract** (`.cursor/rules/vertical-slices.mdc` § User Task Contract): от пользователя — только ручное конфигурирование и `S<N>.accept`; unknown API/runtime → `design.md` § Assumptions + кодовые задачи агента; **запрещены** `S<N>.<M>` с user IB/runtime spike.
        - Ссылки: `.cursor/rules/vertical-slices.mdc` (правило среза 6 + «ФОРМАТ S<N>.accept» + User Task Contract), `.cursor/rules/task-readability.mdc` (Исключение 1), `.cursor/skills/1c-agent-patterns/architect.md` (шаблон slice-aware task decomposition).

        The architect produces tasks.md with:
        - H1 headers `# Срез S<N>: <имя>` (one per slice from design)
        - metadata blocks under each slice header (Сценарий, **Primary acceptance**, Приёмка, Связь со spec, Зависимости; опц. **Режим apply:** mechanical)
        - task IDs with slice prefix `S<N>.<M>`
        - **exactly one** acceptance task `S<N>.accept` per slice. Покрытие сценария — правило в `.cursor/rules/vertical-slices.mdc`: сценарий, закрытый задачей среза, в чеклисте приёмки может не стоять отдельной строкой и сиротой не считается. Требования «буллет приёмки на каждый сценарий» здесь нет.
        - slice-gate markers `<!-- slice-gate: <criterion> -->`

        No classification P0–P4, no `# Фаза N`, no `<!-- phase-gate -->`, no multiple `S<N>.T<M>` per slice (legacy format — only for migrated changes). See `.cursor/rules/vertical-slices.mdc` (в т.ч. **ИНВАРИАНТ: Defect placement** — не плодить `# Срез S<N+1>` для дефекта непринятого среза, если инвариант новый заголовок не разрешает).

        Architect reads files independently and returns tasks.md content.
        Save the result to `outputPath`.
        После записи `tasks.md` вызвать **openspec-quality-controller** полным шаблоном `.cursor/skills/1c-agent-patterns/quality-controller.md`, без подмножества критериев. Вызов из создания не удалять. Критические замечания показать пользователю и спросить, пересобрать ли задачи.
        If architect Task fails — двухшаговая цепочка `model-selection.mdc`; после исчерпания — СТОП + канон, не писать tasks.md текстом оркестратора. После сбоя вызова нарезки второго вызова нет: список задач ведущий не пишет, создание останавливается. Двухшаговая цепочка списка задач на сбой нарезки не переносится.

        **Post-tasks self-check (Primary + Acceptance Coverage):**
        После сохранения `tasks.md` — mechanical self-check:
        1. Grep `# Срез S\d+` — для каждого среза grep `**Primary acceptance:**` → CRITICAL если нет.
        2. Grep `^- \[[ x]\] S\d+\.accept\b` — count = count срезов; иначе CRITICAL.
        3. В каждом `S<N>.accept` — sub-bullet `**Primary (обязательно):**` → CRITICAL если нет.
        4. >1 mandatory sub-bullet без «опционально» → WARNING (`acceptance-simplicity-overload`).
        5. Scenario из spec не покрыт Primary/optional/`S<N>.<M>` → WARNING.
        6. Legacy `S<N>.T<M>` → SUGGESTION.
        7. **User Task Contract (grep):** строки `^- \[[ x]\] S\d+\.\d+` — DENY/ALLOW из `vertical-slices.mdc` § User Task Contract; CRITICAL `user-task-contract-violation` → не предлагать apply; в финале — «нужен `/opsx:verify <name>`» или inline-fix tasks (удалить spike, Assumptions в design) до завершения сессии new.
        8. CRITICAL/WARNING → «Рекомендую `/opsx:verify <name>`».
      - **All other artifacts**: Create the artifact file using `template` as the structure
      - Apply `context` and `rules` as constraints - but do NOT copy them into the file
      - **Metadata block**: When creating `proposal.md`, ALWAYS add `## Metadata (comment markers)` (`developer`, `comment_suffix`, `marker_style`) immediately after `## Why`.
      - **Forms mode**: When creating `proposal.md`, ALWAYS add `## Forms mode` with `form_mode:` (`manual` | `assisted` | `bsl-only` | `n/a`) или map `forms:` — по `forms-mxl-mode-gate.mdc`. Без управляемых форм / kit → `form_mode: n/a`. Единый `artifact_mode` в **новых** change не писать как SSOT. Финальные per-form режимы (если формы в scope) — цикл на шаге 5.d.1 до Design Gate AskQuestion.
      - **Результат**: при первом создании `proposal.md` всегда ставить `## Результат` первым заголовком, до `## Why`. Блок `## Metadata (comment markers)` по-прежнему сразу после `## Why`. Источник абзаца — поля постановки «Что менять» и «Приёмка»; если постановка про дефект, к источникам добавляется «Симптом»: абзац говорит, что перестаёт происходить и где это видно, а не только какую правку сделали. Без постановки — уже написанные «что меняется» и критерии приёмки. Тон: 2–4 предложения о том, что можно сделать и где это видно, без путей к файлам, номеров внутренних шагов и срезов, имён команд и агентов. Раздел пишется только при первом создании описания. Если шаблон уже открывается заголовком `## Результат` — заполнить этот раздел, второй такой заголовок не вставлять. При продолжении создания, если в существующем `proposal.md` раздела нет, раздел не добавлять.
      - Show brief progress: "✓ Created <artifact-id>"

   b. **Continue until all `applyRequires` artifacts are complete**
      - After creating each artifact, re-run `openspec status --change "<name>" --json`
      - Check if every artifact ID in `applyRequires` has `status: "done"` in the artifacts array
      - Stop when all `applyRequires` artifacts are done

   c. **If an artifact requires user input** (unclear context):
      - Use **AskQuestion tool** to clarify
      - Then continue with creation

   d. **ADR Discovery (before/during design artifact)**:
      Before creating the `design` artifact, search for existing ADR decisions relevant to this change:
      1. Glob `openspec/adrs/ADR-*.md` — if any ADR files exist
      2. Grep ADR files for keywords related to the change area (from proposal topic, module names, subsystem names)
      3. If relevant ADRs found — include references in the design artifact's Context or Design Rationale section:
         `Связанные ADR: ADR-NNNN (краткое описание) — [ссылка]`
      4. If relevant ADRs found and the proposed approach contradicts an existing ADR — note this explicitly in design.md Risks section

   d.1. **Forms Mode Gate (этап design — после стабилизации scope форм, до Design Gate AskQuestion)**

      **Read** `.cursor/rules/forms-mxl-mode-gate.mdc`.

      **Когда:** после того как черновик design / What Changes позволяет перечислить формы в scope (см. enumeration в Mode Gate); **до** AskQuestion приёмки design/срезов (Design Gate selection). Mode Gate **никогда** не в одном сообщении с Design Gate selection / Metadata.

      **HALT процессных преамбул:** перед вопросом режима формы **не** выводить процессные non-events («Маркер записан», «proposal/design набросаны», лог шагов new и аналоги). Сообщение в чат при **разметке / неясности** = канон вопроса из Mode Gate (и при необходимости **одна** строка, зачем нужен выбор) — без преамбулы внутренних шагов. При **только модуль** канон вопроса не показывать; допускается рекомендуемая поясняющая строка из Mode Gate (не вопрос выбора, ответа не ждать).

      **Алгоритм:**
      1. Построить список управляемых форм в scope (без Template/MXL). Пока список нестабилен — классификатор и Mode-вопросы не начинать; продолжить уточнение scope. Форму «только модуль» из списка **не** исключать.
      2. Нет форм / kit → записать `form_mode: n/a` в `## Forms mode`, вопрос **не** задавать (ветку kit не менять; не писать `bsl-only` вместо `n/a`).
      3. Для каждой формы без валидного записанного режима — **классификатор** из Mode Gate (`forms-mxl-mode-gate.mdc`) **до** канона вопроса:
         - **только модуль** → признаки только по абзацу «Достаточные признаки «только модуль»» в `.cursor/rules/forms-mxl-mode-gate.mdc`, без своей копии списка. Если они есть — записать `bsl-only` без AskQuestion; поясняющая строка MAY (не вопрос выбора). Пустой / `n/a` на задачу модуля формы не ставить.
         - **разметка** или **неясно** → **один** вопрос этой формы (канон Mode Gate с именем **этой** формы; без процессной преамбулы — см. HALT выше) → **END TURN** → записать ответ. «Автоматически» только явным ответом. Пустой ответ на **заданный** вопрос → `manual`.
         - В **одном** ходе с записью «только модуль» (и необязательной поясняющей строкой) допускается **ровно один** вопрос из трёх по **другой** форме. Две и более формы с разметкой/неясностью — по одной за ход с паузой до ответа. Режим соседней формы не копировать.
         - Запись: `form_mode` скаляр при N=1 или map `forms:` при N≥1 / предпочтительно map при N>1.
      4. Resume: валидные режимы уже записанных форм не переспрашивать **и не перезаписывать** (логика пропуска не меняет записанный режим на `bsl-only`). Lone legacy `artifact_mode` без `form_mode`/`forms:` → считать одинаковым `form_mode` на весь текущий form-scope (не переспрашивать гомогенный набор); новая форма без записи — классификатор только для неё.
      5. `assisted` при отсутствии skill `1c-forms/compile`|`edit` → HALT→`manual` (зафиксировать и сообщить).
      6. «Заимствовать в расширение» → блокер человеку; Mode не снимает.
      7. Макет в new не спрашивать (вопрос макета не возвращать).
      8. Все режимы форм **закрыты записью** в proposal до перехода к Design Gate AskQuestion (`bsl-only` без вопроса или ответ на канон).

   d.2. **External Contract Ledger (после `proposal.md`, до Design Gate AskQuestion)**

      Источник записи — только явно подтверждённое поле Handoff Contract или прямой ответ пользователя (явное требование заказчика / явно принятый референс). Исследовательский вывод и донор **не** повышают `authority`.

      - Нет такого условия → **не** создавать `debug.md` и **не** заводить пустую секцию `## External Contract Ledger`. Отсутствие реестра — нормальный режим, не дефект.
      - Есть явное условие → создать `openspec/changes/<name>/debug.md` с `## External Contract Ledger` по schema `openspec-verify-change/SKILL.md` § Load artifacts. Поля: `id: EC-*`, `authority: customer-direct | accepted-reference`, `source`, `axis`, `primary_event_id`, `primary_event_at` (ISO с поясом). Authority явного указания **не** понижать без решения пользователя и **не** выводить по смыслу текста.
      - Тема или ось неоднозначны → **один** вопрос классификации; не объединять по текстовой близости.

   e. **Design Gate (MANDATORY — проверка решения после решения без срезов, до требований)**:

      After the `design` artifact is created and written, **before** proceeding to `specs`:

      1. Check triggers from `architect-gate.mdc` on the just-created design.md:
         - **Objective markers**: Grep design.md for bug fix markers, base procedure interception, new metadata objects
         - **Semantic triggers**: Grep for `&Вместо`, `&После`, `&Перед`; missing `## Existing Mechanisms` or `## Design Rationale` when integration is described
         - **Structural triggers**: >1 file affected, >10 lines of change, contract/API changes
      2. Check if `architecture-*.md` already exists in `reports/` ЗНИ (после шага 2.1 — перенесённый отчёт исследования, не только `temp`). Служебные `architecture-new-*` / `architecture-task-readiness-*` / `design-challenge-*` **не** закрывают Gate как отчёт исследования.
      3. Check поле **«Architect / verify»** из `exploreContext` (machine-readable формат блока):
         - `report: <path>` → treat as existing architecture report only if the path exists and scope intersects the current change; otherwise treat Architect Gate as fired.
         - `required` → Architect Gate is considered fired regardless of design.md wording (unless the current invocation includes `--skip-architect <причина>`).
         - `not-required` → continue with normal trigger evaluation from design.md.
         - Legacy-ключи `passed: <path>` / `required-pending` / `declined: <reason>` распознаются как `report:` / `required` / `required` соответственно.
      4. **Hard-gate when no exploreContext exists:** путь свободного текста без имени, когда `exploreContext` отсутствует, сработали структурные критерии (`>1 file affected`, `>10 lines of change` или смена контракта), отчёта архитектора нет и флаг `--skip-architect <причина>` не передан — показать текст остановки ниже. Путь с именем, где подтверждённый ответ уже считается постановкой, этот текст не показывает: сложное изменение без отчёта архитектора идёт в пункт 5 («Анализ запускается сейчас»).
         ```
         Design создан. Нужен архитектурный разбор (структурные критерии), но постановки из explore (блок «Постановка ЗНИ» или handoff ≤48ч) нет.
         Для сложной постановки сначала выполните `/opsx:explore` или сознательно повторите `/opsx:new <name> --skip-architect <причина>`.
         Создание specs/tasks остановлено.
         ```
      **Прерванный ход до требований** (каталог пути с именем уже есть; это не остановка пункта 4): в чате одна команда `/opsx:new <name>`. Приглашения начать разбор без задачи нет. Пропуск разбора решения в этот текст не вставлять.
      5. **If triggers fired AND no architecture report**:
         - **MANDATORY PAUSE** — Если пользователь не передал флаг `--skip-architect <причина>`, вывести информационное сообщение (без выбора пропуска в том же абзаце). Строка запуска анализа несёт имя заявки. Пропуск — отдельная строка, явная пометка со следом в заявке, не равный выбор:
           ```
           Design создан. Нужен архитектурный разбор: [list].
           Анализ по заявке `<name>` запускается сейчас.

           Пропуск разбора решения — только явная пометка со следом в заявке: `/opsx:new <name> --skip-architect <причина>`.
           ```
         - Delegate to `onec-code-architect` with design review brief. Save report to `reports/architecture-new-YYYY-MM-DD.md`. If architect suggests design changes — apply them to design.md, show diff to user.
         - **Error handling for architect:** Если вызов разбора решения вернул сбой, действует двухшаговая цепочка. После двух сбоев создание останавливается: самодельный разбор решения не пишется, уже созданные артефакты сохраняются, человеку предлагают повторить создание. Файл `reports/architecture-new-selfreview-YYYY-MM-DD.md` как замена разбора не пишется.
         - **If `--skip-architect <причина>` was provided:** Создать файл `.gate-override.yaml` в корне change с содержимым:
           ```yaml
           gate: architect
           reason: "<причина>"
           timestamp: <текущая дата ISO>
           ```
           Продолжить без вызова архитектора. След в `.gate-override.yaml` остаётся только для этого разбора решения и первую проверку заявки не снимает. Для нарезки и списка задач флаг пропуска самодельную запись не открывает.
      6. **If triggers fired AND architecture report exists** → OK, continue
      7. **If no triggers fired** → continue without pause
      8. **Продуктовые развилки не закрывать авторским ответом.** Находка архитектора с классом «продуктовая развилка», пункт «Открытые решения» передачи и открытый вопрос описания о наблюдаемом поведении не вписываются в `## Decisions` как выбранный агентом вариант. Они остаются открытыми и передаются в шаг 5.e.2. Вопрос о способе реализации в этот класс не входит: его агент закрывает сам.

   e.1. **Slice Generation Gate (MANDATORY — после требований, до задач):**

      После записи требований (`specs`) и пройденной проверки решения, **до** `tasks`. Раздел срезов не ставится раньше требований.

      1. Read the just-created `design.md` and all `specs/**/spec.md`.
      2. Count likely tasks volume from design scope (rough estimate — files, procedures, UI elements).
         - If estimated ≤ 5 tasks (Lite tier) — slice decomposition is OPTIONAL; may proceed with a single container slice `S1`.
         - If estimated ≥ 6 tasks — slice decomposition is **MANDATORY**.
      3. Grep `design.md` for existing `## Slices` section.
      4. **If `## Slices` section is absent (or empty) AND tier ≥ Standard:**
         - Delegate to **onec-code-architect** with the "Architect — slice decomposition" template (`1c-agent-patterns/architect.md`).
         - Pass: paths to proposal.md, design.md (without Slices), specs/; **User Task Contract** — Risks с «runtime-verify» → Assumptions + «проверка в Primary accept», не user-задача.
         - The architect returns the `## Slices` block (table of slices + scenarios + files + acceptance + dependency graph + coverage matrix).
         - Insert the returned block into `design.md` (append after existing sections, before "Risks" if present).
         - Show the user a compact summary:
           ```
           Предложенная декомпозиция на срезы:
           - S1: <имя> — <сценарий одной строкой>
           - S2: <имя> — <сценарий>
           - ...
           Всего срезов: N. Сценариев покрыто: K/M.
           ```
         - Перечень показывается. Вопроса нет.
      5. **If `## Slices` section is present:** ранняя проверка раздела срезов до списка задач остаётся за архитектором декомпозиции (шаг 4). Контролёр срезов здесь не вызывается. Проверка нарезки после списка задач остаётся.
      6. **Негодная нарезка** (после показа перечня, до списка задач):
         1. Grep `specs/**/spec.md` for `scenario-implementation-leak` per `.cursor/rules/openspec-specs-gate.mdc` (implementation-leak markers in `- **THEN**` only — structural check).
         2. Нарезка не годится, если срез не даёт законченной возможности (`slice-foundation-with-gate` / `slice-not-vertical`) или в требовании виден способ реализации (`scenario-implementation-leak` у требования, которое стало бы своим срезом).
         3. Тогда перечень один раз собирается заново без вопроса: повторное делегирование с указанием собрать законченную возможность и убрать способ реализации из требования. Перечень показывается снова. Вопроса нет.
         4. Если после этого она всё ещё не годится, работа останавливается сообщением. Трёх кнопок в сообщении нет. К списку задач ход не идёт.
         5. Если нарезка годится, в том числе после этой одной пересборки, ход идёт к списку задач.
         6. User-spike inside slice (Risks «пользователь верифицирует на ИБ») — слить в Assumptions + Primary accept (User Task Contract), без вопроса.
      7. **Primary acceptance pre-check (правило среза 6):**
         - For each slice in `## Slices`: Primary acceptance column filled; one blocking journey.
         - In § Risks design не должно остаться «пользователь верифицирует на ИБ» — только Assumptions + accept.
         - Hint for task decomposition: mandatory Primary sub-bullet in `S<N>.accept`.
      7. **Guardrail:** do NOT invoke the tasks architect template until `design.md` contains the `## Slices` section (or Lite tier was explicitly chosen).

      **Error handling:** если вызов разбора нарезки вернул сбой, второй такой же вызов не запускается. Создание останавливается: самодельный раздел `## Slices` не пишется, уже созданные артефакты сохраняются, человеку предлагают повторить создание. Повторный `/opsx:new` продолжает с места остановки. Один контейнерный срез при оценке не больше пяти задач остаётся обычным правилом декомпозиции, не запасным ходом при сбое. Для перестройки legacy tasks — `/opsx:extend <name>` с architect slice decomposition или ручная правка по `vertical-slices.mdc`.

   e.2. **Пакет продуктовых развилок (после Design Gate и Slice Gate, до финальной сводки и до первой проверки):**

      1. Собрать все открытые продуктовые развилки: находки архитектора с классом «продуктовая развилка», «Открытые решения» из передачи, открытые вопросы описания (`design.md`), помеченные продуктовыми. Шаг только собирает уже помеченное; сам метку не присваивает.
      2. Продуктовая развилка — выбор наблюдаемого для заказчика поведения (что видно, когда, по какой формуле). Способ реализации в список не входит.
      3. Список пуст — молча к сводке.
      4. Список непуст — одно сообщение-пакет по `.cursor/docs/templates/decision-block.md` § «Пакет развилок»: нумерованные вопросы, у каждого два-три варианта с честным «но», одно приглашение ответить на весь пакет. **END TURN.** Утверждение о системе, от которого зависит выбор в пакете, подавать по правилу доказательства `.cursor/docs/templates/decision-block.md` § «Доказательство утверждения о системе». Факт проверять в уже идущем вызове архитектора или исследователя до пакета. Непроверенный факт включать в пакет нумерованным вопросом о самом факте, без варианта на этом утверждении. Отбор продуктовых развилок не менять.
      5. Ответы записываются в журнал решений (`debug.md` § `## Verify decision ledger` и зеркало в `design.md`) **до** первой проверки. У каждой записи писать `premise: {claim, anchor}` — утверждение и доказательство, на которых принят выбор, либо `premise: none` для процессного решения. Свой ответ на помеченную продуктовую развилку в постановку не вписывать.
      6. Пока известные на момент создания продуктовые развилки не закрыты ответами, первая проверка не стартует.

   f. **Проверка раздела «Результат» (только первое создание описания)**

      Перед итогом первого создания прочитать `proposal.md`. Если этот прогон впервые записал описание:
      - описание начинается с `## Результат`;
      - в разделе 2–4 предложения;
      - в тексте нет пути к файлу, номера внутреннего шага или среза, имени команды или агента.
      Если проверка не пройдена — переписать раздел на месте по тем же правилам тона. Итог создания (шаг 6) не выводить, пока проверка не пройдена.
      Если описание уже существовало и раздела `## Результат` в нём нет — проверку не запускать и раздел не добавлять.

6. **Show final status**
   ```bash
   openspec status --change "<name>"
   ```

**Output**

After completing all artifacts, summarize in chat (T-CONFIRM, Chat Surface Contract §2.6):
- Change name (one line, language of effect — «ЗНИ создано»)
- Если шаг 2.1 перенёс файлы — одна фраза «материалы разбора перенесены в задачу» (**без** перечня путей). Тихий пропуск — фразу не добавлять.
- **Risk Surfacing (ОБЯЗАТЕЛЬНО):** 1–3 границы на UX-языке («Что меняется / что НЕ меняется»)
- Architect Gate status: one line if actionable for user; details in `reports/`
- **One next step only:** `/opsx:verify <name>` — без auto-chain, без «или apply». Подтверждение карты этот шаг не заменяет и с вопросом маркера не смешивается.
- **Do NOT** list created artifact paths in chat (non-events / file list handoff — fail)

**Artifact Creation Guidelines**

- Follow the `instruction` field from `openspec instructions` for each artifact type
- The schema defines what each artifact should contain - follow it
- Read dependency artifacts for context before creating new ones
- Use `template` as the structure for your output file - fill in its sections
- **IMPORTANT**: `context` and `rules` are constraints for YOU, not content for the file
  - Do NOT copy `<context>`, `<rules>`, `<project_context>` blocks into the artifact
  - These guide what you write, but should never appear in the output
- **Design Rationale (for design artifact)**: если решение предполагает интеграцию с существующим кодом, добавить секцию «## Design Rationale» — обоснование выбора: почему эта точка реализации, какие контракты, какие паттерны проекта. **Важно:** самописный Rationale НЕ закрывает Architect Gate — критерии валидности и триггеры в `architect-gate.mdc`.
- **Existing Mechanisms (for design artifact)**: если создаётся новый объект, workflow или хранилище при интеграции с базой — обязательна секция `## Existing Mechanisms`: какие штатные механизмы обследованы, почему не подошли, какой уровень Preference Hierarchy выбран. Шаблон секции — в `existing-mechanism-priority.mdc`.
- **Behavior Contract (for design artifact)**: для каждой UX-значимой или интеграционной доработки добавить секцию `## Behavior Contract`. В ней фиксировать наблюдаемое поведение, инварианты, условия включения/выключения, acceptance-критерии на уровне результата. Не фиксировать конкретные имена процедур, если они ещё не verified по коду или не являются архитектурным контрактом.
- **Blast Radius (for design artifact)**: если сработал `.cursor/rules/precedent-regression-gate.mdc` или во входном контексте есть блок `## Cross-Archive Context` / явное указание оркестратора на конфликт с архивным change — **обязательна** секция `## Blast Radius` в `design.md`. Таблица (или список строк) со столбцами: **Контракт** | **Архивный источник** (путь к архивному `spec.md` / `proposal.md` или `ADR-NNNN`) | **Бизнес-эффект** (что увидит конечный пользователь 1С — не только имена процедур и реквизитов) | **Альтернативы** | **Обоснование**. Без этой секции Architect Gate по precedent не считается закрытым (см. `architect-gate.mdc`).
- **Implementation Options (for design artifact)**: для UI, интеграций, перехватов и переносов поведения добавить секцию `## Implementation Options`. Минимум: `Option A / Option B`, выбранный вариант, почему он проще/надёжнее, какие варианты отклонены. Конкретная реализация в `tasks.md` должна ссылаться на выбранный вариант, но задача формулируется через результат, а не через рецепт.

**Guardrails**
- **HALT — dual selection questions (self-check перед отправкой):** пакет независимых продуктовых вопросов (шаг 5.e.2) эта проверка не разрезает: он остаётся одним сообщением с нумерованными вопросами. Вопрос про маркер автора и вопрос про способ поставки формы остаются разными ходами: Metadata Gate и Mode Gate в одном сообщении запрещены. Прочий черновик с **двумя или более** вопросами выбора (`AskQuestion`, нумерованные взаимоисключающие варианты, две карточки выбора) не отправлять; пересобрать с ровно одним вопросом выбора. Поясняющая строка «записываю поставку программно» вопросом выбора **не** считается. Пошаговые гейты с зависимыми ответами пакетом не становятся.
- **Metadata Gate MUST NOT be silently skipped** (новый change): не вызывать `openspec new change` без закрытого Metadata Gate. Гейт закрывается ответом пользователя **или** обоснованным пропуском kit-only (`developer: n/a`, `marker_style: minimal`). Молчаливый пропуск при BSL/`src/` в постановке запрещён. Перед финальной сводкой проверить `proposal.md` на `<ФИО>`, `<developer>`, «Уточнить до». Значение `n/a` при kit-only — не плейсхолдер и не WARNING. Если плейсхолдеры (`<ФИО>` и т.п.) и пользователь не выбирал «пропустить» — WARNING в сводке.
- **Explore context MUST NOT be used only for naming**: Если в последних сообщениях чата найден свежий блок `## Постановка ЗНИ`, или свежий `temp/reports/explain-*.md` / после шага 2.1 `openspec/changes/<name>/reports/explain-*.md` с секцией `## Постановка ЗНИ`, или свежий `temp/explore-handoff-*.md` / после шага 2.1 `openspec/changes/<name>/reports/explore-handoff-*.md` — прочитать как source context и перенести все поля Handoff Contract (Симптом, Корневая причина с маркером, Что менять, Файлы, Приёмка, Связь с архивом, Architect/verify, Тема маркера, Срезы (черновик), Открытые решения) в `proposal`, `design`, `specs`, `tasks`, Metadata Gate и Design Gate. Legacy-файлы — только по явной ссылке пользователя (шаг 1.b, «Legacy-источники»).
- Create ALL artifacts needed for implementation (as defined by schema's `apply.requires`)
- Always read dependency artifacts before creating a new one
- If context is critically unclear, ask the user - but prefer making reasonable decisions to keep momentum
- If a change with that name already exists, **resume** (шаг 2) — не предлагать отдельную команду continue
- Verify each artifact file exists after writing before proceeding to next
- **Completion checkpoint (MANDATORY on every turn):** Before processing a user follow-up message during new, run `openspec status --change "<name>" --json`. If any `applyRequires` artifact has status != `"done"`: (1) Notify the user: «Артефакт `<id>` не создан. Продолжить создание?» (2) Complete the missing artifact BEFORE handling the follow-up request. Rationale: user follow-ups are still part of the new session (`session-discipline.mdc`, Persistence). Missing artifacts must not be silently dropped.
