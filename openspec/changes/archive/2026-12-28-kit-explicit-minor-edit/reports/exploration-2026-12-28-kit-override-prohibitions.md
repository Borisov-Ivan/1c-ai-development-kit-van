# Обследование: жёсткие стопы кита и обход по явному решению

## Вводные

- **Вопрос исследования:** где кит сейчас останавливает агента на правке файлов, записи XML, создании метаданных, правке BSL, восстановлении файлов из git и на иных жёстких стопах, которые пользователь мог бы захотеть иногда обойти.
- **Исходный запрос:** пользователь хочет иногда обходить запреты кита, когда считает это допустимым — например восстановить файлы из git или внести правку, которую считает уместной и безопасной.
- **Симптом:** кит останавливает действия, которые пользователь иногда считает допустимыми.
- **Объекты/пути:** `.cursor/rules/1c-halt-triggers.mdc`, `.cursor/rules/1c-xml-write-guard.mdc`, `.cursor/rules/1c-agent-delegation.mdc`, `.cursor/rules/1c-no-metadata-creation.mdc`, `.cursor/rules/session-discipline.mdc`, `.cursor/rules/1c-writer-pipeline.mdc`, `.cursor/rules/forms-mxl-mode-gate.mdc`, `.cursor/rules/verified-cause-gate.mdc`, `.cursor/rules/model-adaptation.mdc`, `.cursor/skills/openspec-apply-change/SKILL.md`, `.cursor/skills/openspec-explore/SKILL.md`, `AGENTS.md`, `README.md`

Репозиторий кита `C:\GitHub\1c-ai-development-kit-van`. Конфигурация 1С не обследовалась. Карточки `openspec/project.md` нет — пути cf/cfe не выдумывались. Файлы не правились.

**Вопрос.** Где кит останавливает агента на правке файлов, записи XML, создании метаданных, правке BSL, восстановлении из git и иных жёстких стопах, которые пользователь мог бы захотеть иногда обойти.

**Короткий ответ.** Кит **не содержит** запрета на `git checkout` / `git restore` / `git reset`. Жёсткие стопы касаются сырой записи `src/**/*.xml`, создания метаданных, прямой правки `.bsl` оркестратором, реализации вне `/opsx:apply` и протокола активной команды. Часть стопов уже снимается явной просьбой (форма, макет, схема, «без агентов» / «без ревью», `--skip-architect`, `.gate-override.yaml`). Создание объектов, заимствование, form-add и сырой XML **не** снимаются. Роутер профилей прямо пишет, что формулировка пользователя write guard и гейты метаданных **не** снимает.

---

## 1. Полный список жёстких запретов / стопов

Ниже — стопы, которые мешают прямой правке, XML, BSL вне apply, созданию метаданных, формам/макетам и (косвенно) восстановлению файлов. Процессные паузы workflow (срез, verify, маркеры) включены отдельно: они тоже останавливают действие, но это не write-guard.

### 1.1 Прямая правка файлов агентом / оркестратором

| # | Что останавливает | Файл:строка | Когда срабатывает | Уже есть исключение? |
|---|---|---|---|---|
| A1 | Оркестратор не Write/StrReplace `.bsl` | `.cursor/rules/1c-agent-delegation.mdc:11` | Любая правка BSL | Да: halt-triggers LIGHT / MECHANICAL / ИСКЛЮЧЕНИЯ; reviewer обязателен, кроме явного отказа |
| A2 | Apply-gate: writer/reviewer и прямая правка `.bsl` только в `/opsx:apply` | `1c-agent-delegation.mdc:13`; `1c-halt-triggers.mdc:37,54` | Реализация ЗНИ без apply | Да: Light/Mechanical; `/review`/`/release-review` (reviewer всегда, writer после queue-fix) |
| A3 | Explore без change: writer/reviewer запрещены | `1c-agent-delegation.mdc:17`; `1c-halt-triggers.mdc:38`; `openspec-explore/SKILL.md:17,388,390` | Исследование / свободный текст | Нет для кода; следующий шаг — `/opsx:new` |
| A4 | Свободный текст по 1С: не писать код, не править `.bsl` | `session-discipline.mdc:55` | Сообщение без команды, смысл = исследование/дефект/вопрос | Bypass: активная командная сессия; однострочная правка/опечатка; явная другая команда |
| A5 | Командная сессия: свободный режим недоступен; нарушение протокола → СТОП | `session-discipline.mdc:28,30`; `command-session-persistence.mdc:21-28` | Любая команда из `.cursor/commands/` | Выход только явный (другая команда / завершение) |
| A6 | Explore: «добавь X» / «измени design» — не править молча | `session-discipline.mdc:64-65`; `command-session-persistence.mdc:38-39` | Follow-up внутри explore | Предложить правку, ждать подтверждения |
| A7 | `/session-restore`: любые Write/StrReplace по `.bsl` / `src/**/*.xml` | `.cursor/skills/session-restore/SKILL.md:24-26` | Команда restore | Нет; restore = навигация |
| A8 | `/session-save`: без apply и без правок кода | `.cursor/skills/session-save/SKILL.md:3` | Команда save | Нет |
| A9 | `/opsx:explain`: BSL/XML write guard и APPLY GATE без исключений | `.cursor/skills/openspec-explain/SKILL.md:169-170` | Сессия explain | Нет |
| A10 | Writer пишет только существующие `.bsl` | `.cursor/agents/onec-code-writer.md:6,239-241,660-661` | Вызов writer | Нет: нет файла → СТОП |
| A11 | Утилитарные агенты: только `.bsl` в существующих файлах | `.cursor/rules/1c-utility-agents.mdc:18-21` | Simplifier и др. | Нет |
| A12 | docs-fix: прямая правка docs/rules/skills без `src/` | `.cursor/rules/task-triage.mdc:20` | Опечатка вне BSL/XML | Это разрешение, не запрет |
| A13 | XML/BSL guard **не** распространяется на `openspec/` и `.cursor/` | `1c-xml-write-guard.mdc:59`; `1c-agent-delegation.mdc:15` | Правка артефактов кита/ЗНИ | Разрешено читать и писать эти деревья |

Прямая правка **не-BSL и не-`src/**/*.xml`** (markdown ЗНИ, правила кита, отчёты) китом в целом **не** запрещена, кроме протокола команды (A5–A9) и запрета создавать артефакты ЗНИ в обход `/opsx:new` (`sdd-workflow.mdc:58`).

### 1.2 Запись `src/**/*.xml`

| # | Что останавливает | Файл:строка | Когда | Исключение? |
|---|---|---|---|---|
| X1 | АБСОЛЮТНЫЙ ЗАПРЕТ: оркестратор не Write/StrReplace/Delete XML 1С в `src/` | `.cursor/rules/1c-xml-write-guard.mdc:11-15` | Задача касается XML в `src/` | Чтение — да; `openspec/` / `.cursor/` — да |
| X2 | Сырой Write/StrReplace/Delete по `src/**/*.xml` запрещён всегда | `1c-xml-write-guard.mdc:19`; `1c-agent-delegation.mdc:15`; `forms-mxl-mode-gate.mdc:182` | Всегда для оркестратора | Узкие пути skill, не сырой Write |
| X3 | Form.xml `manual`/`bsl-only`: СТОП, инструкция или BSL модуля | `1c-xml-write-guard.mdc:23` | Задача на форму | Явная смена поставки на выполнении → `assisted` + skill (`forms-mxl-mode-gate.mdc:129-149`) |
| X4 | Form.xml `assisted`: только `1c-forms/compile`\|`edit`; нет skill → HALT→manual | `1c-xml-write-guard.mdc:23`; `1c-halt-triggers.mdc:41` | Режим assisted | Skill, не сырой Write |
| X5 | Template.xml макета: default manual | `1c-xml-write-guard.mdc:24`; `forms-mxl-mode-gate.mdc:151-162` | Apply, макет | Записанное разрешение apply, включая явную просьбу; навыки `1c-mxl`; побайтный круг |
| X6 | Template.xml СКД: default manual | `1c-xml-write-guard.mdc:25`; `forms-mxl-mode-gate.mdc:164` | Apply, схема | Явная просьба → `1c-skd/edit` |
| X7 | Остальные XML в `src/` (метаданные, конфигурация): СТОП | `1c-xml-write-guard.mdc:27` | Catalogs, Documents, Configuration.xml и т.д. | Нет; блокер по no-metadata |
| X8 | Rights.xml: скилл `1c-roles/compile` через агента | `1c-xml-write-guard.mdc:26` | Роль | Путь skill, не сырой Write оркестратора |
| X9 | Apply HALT: сырая правка Form.xml/Template.xml запрещена | `.cursor/skills/openspec-apply-change/SKILL.md:341` | Реализация задач формы/макета | Явная смена поставки формы; разрешение макета |
| X10 | README: разметку формы агент сырым XML не правит | `README.md:16` | Поставка в проект 1С | Конфигуратор или явный режим со скриптом |

### 1.3 Правка `.bsl` вне apply

| # | Что останавливает | Файл:строка | Когда | Исключение? |
|---|---|---|---|---|
| B1 | Реализация ЗНИ без `/opsx:apply` → СТОП | `1c-halt-triggers.mdc:37,54` | Change есть, apply не вызван | Light/Mechanical без артефактов; review |
| B2 | Apply-gate always-apply: иначе «Артефакты готовы.» | `1c-agent-delegation.mdc:13` | То же | То же |
| B3 | Explore не реализует код | `openspec-explore/SKILL.md:17,390` | `/opsx:explore` | Нет |
| B4 | Light Mode: 2–10 строк, 1 файл, без новых Export/метаданных/межмодульных вызовов | `1c-halt-triggers.mdc:56-66` | Точечный фикс без ЗНИ | Writer+reviewer без OpenSpec; promotion в полный цикл (`:21-28`) |
| B5 | Mechanical: find-replace без смены логики | `1c-halt-triggers.mdc:70-81` | Шаблонная правка | StrReplace оркестратора + reviewer |
| B6 | Исключения прямой правки `.bsl` | `1c-halt-triggers.mdc:83-89` | Вне apply/review | Однострочные; только комментарии; «без агентов»/«без ревью»; Mechanical. **Не действуют** в apply/review, кроме Mechanical+reviewer |
| B7 | Safety floor: reviewer, ReadLints, LINT GATE не ослабляются | `1c-halt-triggers.mdc:13-19` | Любая правка BSL | Явный отказ пользователя снимает только reviewer |
| B8 | Apply: оркестратор не реализует BSL сам | `openspec-apply-change/SKILL.md:341` | Задачи BSL на apply | Делегирование writer→reviewer |
| B9 | Раздел старта apply: без отчёта verify — напоминание, задачи ждут «ок» | `openspec-apply-change/SKILL.md:87-101` | Первый вход apply без verification | «ок» продолжает диалог; флаги apply напоминание не снимают |
| B10 | Запрет старта / открытая развилка последнего verify | `openspec-apply-change/SKILL.md:105,121` | Отчёт есть и запрещает старт | Нет молчаливого обхода; `--skip-architect` старт не открывает (`:100`) |

### 1.4 Создание метаданных

| # | Что останавливает | Файл:строка | Когда | Исключение? |
|---|---|---|---|---|
| M1 | АБСОЛЮТНЫЙ ЗАПРЕТ: никогда не создавать и не изменять файлы метаданных | `.cursor/rules/1c-no-metadata-creation.mdc:8-15` | XML, Configuration.xml, новые каталоги, новый `.bsl` в несуществующей папке | Разрешена только правка существующих `.bsl` через агентов (`:17-19`) |
| M2 | Нет объекта → СТОП, pause-wait, WAIT до выгрузки | `1c-no-metadata-creation.mdc:21-34` | Задача требует отсутствующий объект | Нет |
| M3 | Без исключений: даже «простой» XML не копировать | `1c-no-metadata-creation.mdc:38-40` | Копирование/подделка UUID | Нет |
| M4 | Узкое исключение — правка **уже существующего** Form/Template/СКД | `1c-no-metadata-creation.mdc:42-44` | Объект уже в выгрузке | Не создание, не ChildObjects, не form-add, не заимствование; «напрямую» не открывает синоним/реквизит/состав |
| M5 | Заимствование — всегда блокер | `1c-no-metadata-creation.mdc:46-48`; `forms-mxl-mode-gate.mdc:166-168`; `1c-halt-triggers.mdc:40,42` | «Заимствовать в расширение» | `assisted` не снимает |
| M6 | form-add / template-add / ChildObjects / `-FromObject` | `1c-halt-triggers.mdc:40-42`; `1c-forms/SKILL.md:41,61`; `1c-forms/compile/SKILL.md:12-13,31`; `1c-forms/edit/SKILL.md:10`; `task-triage.mdc:33-35` | Создание/регистрация формы | Нет; kit-van v1 |
| M7 | Apply dispatch: «создать регистр/справочник/форму» → СТОП pause-wait | `openspec-apply-change/SKILL.md:339` | Задача создания метаданных | Нет |
| M8 | Несуществующее имя метаданных → STOP | `1c-metadata-validation.mdc:11,16`; `1c-writer-pipeline.mdc:62` | Имя не найдено в `src/` | Показать варианты; если объекта нет — блокер M2 |
| M9 | Writer: нет модуля/объекта → структурированный СТОП | `onec-code-writer.md:635-643,660-668` | Целевой файл отсутствует | Нет |

**Напряжение в ките (не стоп, а конфликт текстов):** `1c-xml-write-guard.mdc:26` направляет Rights.xml в `1c-roles/compile`; сам compile (`1c-roles/compile/SKILL.md:7-8,29`) описывает создание метаданных роли и запись в `Configuration.xml` ChildObjects. Это противоречит M1/M6/X7. Apply-dispatch ролей как разрешённого пути не содержит.

### 1.5 Правка форм / макетов

См. X3–X6, X9, M4–M6. Дополнительно:

| # | Что останавливает | Файл:строка | Когда | Исключение? |
|---|---|---|---|---|
| F1 | Default формы — `manual`; агент XML не пишет | `forms-mxl-mode-gate.mdc:14,181-184` | Нет записанного assisted | Вопрос на new; явная смена на apply |
| F2 | Пустой/`n/a` при задаче на форму → блокер apply/verify | `forms-mxl-mode-gate.mdc:125,174`; `openspec-apply-change/SKILL.md:163` | Режим не записан | `/opsx:extend`; не копировать соседнюю форму |
| F3 | Не выбирать `assisted` молча | `forms-mxl-mode-gate.mdc:55,87-88` | Design / apply | Только явный ответ или явная просьба на выполнении |
| F4 | Разового разрешения на одну правку формы без смены режима нет | `forms-mxl-mode-gate.mdc:147` | Просьба править форму | Смена режима на `assisted` до конца этой формы в заявке |
| F5 | Граница «напрямую»: синоним, реквизит, состав объекта не правятся | `forms-mxl-mode-gate.mdc:149`; `1c-no-metadata-creation.mdc:44` | Просьба править объект | Блокер человеку |
| F6 | Макет: без разрешения — manual WAIT | `forms-mxl-mode-gate.mdc:153-160`; `1c-mxl/SKILL.md:10-12` | Apply | AskQuestion / `[mxl:assisted]` / явная просьба; запись в `debug.md` |
| F7 | Побайтный круг макета не совпал → файл не менять | `forms-mxl-mode-gate.mdc:162`; `1c-mxl/compile/SKILL.md:10` | Non-manual макет | Правку делает человек |
| F8 | СКД без просьбы правит человек; полная сборка поверх живой схемы нет | `1c-skd/SKILL.md:10-14`; `1c-skd/compile/SKILL.md:7` | Apply | Явная просьба → точечный `edit` |
| F9 | Utility: работа с Form.xml → СТОП, инструкция | `1c-utility-agents.mdc:14` | Триггер форм | Ссылка на xml-write-guard; Mode Gate новее этой строки |
| F10 | MCP/JSON не обход Mode Gate | `1c-forms/SKILL.md:50` | Попытка обойти skill | Нет |

### 1.6 Git checkout / restore / reset и восстановление файлов

В правилах, скиллах, командах, `AGENTS.md` и `README.md` **нет** запрета на восстановление файлов из git. Подробности — раздел 3.

Косвенно восстановление может упереться в write-guard, если агент трактует `git checkout -- file` / `git restore` как изменение `.bsl` или `src/**/*.xml`.

### 1.7 Иные жёсткие стопы, которые пользователь может захотеть обойти

| # | Стоп | Файл:строка | Исключение? |
|---|---|---|---|
| O1 | Первый ход команды: FIRST AND ONLY Read SKILL | `session-discipline.mdc:19`; `command-skill-gate.mdc:21-24` | Follow-up той же команды |
| O2 | Не читать ввод пользователя до Entry Protocol | `session-discipline.mdc:21` | После скилла |
| O3 | Context-strategy: 3+ файла вне src → СТОП, читать скилл | `session-discipline.mdc:47-51` | Bypass 1–2 файла; src всегда explorer |
| O4 | Explore до брифа: запрещены Task, чтение `.bsl`/трасс, Grep `src/` | `openspec-explore/SKILL.md:52,77` | После «да» |
| O5 | 1С-обследование только `onec-code-explorer`; explore/generalPurpose запрещены | `1c-agent-delegation.mdc:17`; `tool-name-guard.mdc:21-23,47-57`; `1c-halt-triggers.mdc:45` | Нет |
| O6 | Трасса → СТОП, onec-trace-analyst | `1c-halt-triggers.mdc:44`; `1c-error-analysis.mdc:16-28` | Нет ручного чтения трассы |
| O7 | Verified-cause: hypothesis → СТОП | `verified-cause-gate.mdc:9-27` | Workaround по явной просьбе (`:71`); рефакторинг/опечатки (`:69-70`) |
| O8 | Architect Gate blocking на new/explore | `architect-gate.mdc:107-108` | `--skip-architect` + `.gate-override.yaml` (`openspec-new-change/SKILL.md:390-396`) |
| O9 | Precedent: нет Blast Radius → СТОП | `verified-cause-gate.mdc:48-55`; `precedent-regression-gate.mdc:49,55-59` | Blast Radius или аудит архитектора; принятие риска в verify |
| O10 | Профиль модели не снимает write guard / HALT / гейты; «формулировка пользователя не снимает» | `model-adaptation.mdc:44-46,50` | Нет |
| O11 | Цепочка Task исчерпана → СТОП | `model-selection.mdc:231`; `tool-name-guard.mdc:76-79` | Явное согласие продолжить без агента + запись риска |
| O12 | Layer 4 / петля приёмки | `openspec-verify-change/SKILL.md:349,391-393,446,672` | `.gate-override.yaml` ≤7 дней |
| O13 | Создать ЗНИ вручную в обход `/opsx:new` | `sdd-workflow.mdc:58` | Нет |
| O14 | Extend до подтверждения: запись артефактов запрещена | `openspec-extend-change/SKILL.md:72` | После ответа |
| O15 | Archive без отчёта verify — вопрос; `--force-legacy` его не снимает | `openspec-archive-change/SKILL.md:58,121` | Отказ записывается и закрытие продолжается |
| O16 | Archive при непринятых срезах — пауза | `openspec-archive-change/SKILL.md:123,429` | Вариант A / `--force-legacy` / D |
| O17 | ROI/часы запрещены | `no-roi-estimates.mdc:10-13` | Техпроект |
| O18 | Writer pipeline: расхождение `&ИзменениеИКонтроль` → СТОП | `1c-writer-pipeline.mdc:324` | Нет |
| O19 | API не найден → AskQuestion; «метод не существует» → СТОП writer | `1c-writer-pipeline.mdc:248-250` | Вариант 3: пропустить проверку |
| O20 | HALT CONDITIONS проверять до любого действия | `1c-halt-triggers.mdc:31-50` | Строки таблицы с исключениями |

`AGENTS.md` сам стопов не формулирует: это индекс (`AGENTS.md:3,17-18`).

---

## 2. Карточки запретов (формулировка, триггер, исключение)

Формат: файл:строка — формулировка — когда — исключение.

**Прямая правка BSL**

- `1c-agent-delegation.mdc:11` — «оркестратор не Write/StrReplace `.bsl`». Всегда при правке BSL. Исключения: halt-triggers § LIGHT / MECHANICAL / ИСКЛЮЧЕНИЯ; reviewer кроме явного отказа.
- `1c-agent-delegation.mdc:13` — writer/reviewer и прямая правка `.bsl` только `/opsx:apply`. Иначе СТОП. Исключения: Light/Mechanical и `/review` по halt-triggers.
- `1c-halt-triggers.mdc:37` — «Реализация ЗНИ без /opsx:apply → СТОП. writer/reviewer запрещены.» Исключение в той же ячейке: Light/Mechanical; review.
- `1c-halt-triggers.mdc:54` — «прямая правка `.bsl` — только в `/opsx:apply`». Change есть, apply не вызван → СТОП.
- `1c-halt-triggers.mdc:83-89` — исключения прямой правки; «без агентов» / «без ревью»; не действуют в apply/review кроме Mechanical+reviewer.
- `openspec-apply-change/SKILL.md:341` — оркестратор не реализует BSL сам; Write/StrReplace `.bsl` запрещены.
- `session-discipline.mdc:55` — свободный вход по 1С: не писать код, не править `.bsl`.
- `openspec-explore/SKILL.md:388` — «BSL write guard, tool-name-guard, 1c-agent-delegation — без исключений.»

**XML**

- `1c-xml-write-guard.mdc:13` — абсолютный запрет Write/StrReplace/Delete XML в `src/`. Если начал — остановись.
- `1c-xml-write-guard.mdc:19` — сырой Write запрещён всегда; далее узкие skill-пути и явная просьба для макета/СКД.
- `1c-agent-delegation.mdc:15` — сырой Write/StrReplace/Delete `src/**/*.xml` запрещён.
- `forms-mxl-mode-gate.mdc:182` — оркестратор никогда не делает сырой Write/StrReplace/Delete по `src/**/*.xml`.

**Метаданные**

- `1c-no-metadata-creation.mdc:10` — «Никогда не создавать и не изменять файлы метаданных 1С».
- `1c-no-metadata-creation.mdc:38-40` — «Без исключений», даже если XML «просто».
- `1c-halt-triggers.mdc:39` — «Новый объект метаданных. СТОП. Никогда не создавать».
- `1c-no-metadata-creation.mdc:44` — просьба «напрямую» не создаёт объект и не правит синоним/реквизит/состав.

**Формы / макеты**

- `forms-mxl-mode-gate.mdc:14` — manual: агент не пишет XML.
- `forms-mxl-mode-gate.mdc:129-139` — явная просьба на выполнении меняет режим формы на assisted и правит через skill; сырой записи нет.
- `forms-mxl-mode-gate.mdc:147` — разового разрешения без смены режима нет.
- `forms-mxl-mode-gate.mdc:158-160` — макет: три формы разрешения, включая явную просьбу.
- `1c-halt-triggers.mdc:42` — `-FromObject` / borrow / ChildObjects: СТОП, запрещено в kit-van v1.

**Протокол сессии**

- `session-discipline.mdc:30` — нарушение ограничений скилла → СТОП, сообщить пользователю.
- `command-session-persistence.mdc:21` — свободный режим внутри командной сессии недоступен.
- `model-adaptation.mdc:44` — ни overlay, ни профиль, ни формулировка пользователя не снимают write guard, HALT, гейты метаданных/форм.

**Apply / verify (процесс)**

- `openspec-apply-change/SKILL.md:95` — нет отчёта проверки: задачи не начинаются до «ок» или verify.
- `openspec-apply-change/SKILL.md:121` — запрет старта последнего отчёта остаётся в силе.

---

## 3. Запрет восстановления файлов из git

**В ките такого правила нет.**

Проверено:

- все 42 файла `.cursor/rules/*.mdc`;
- скиллы apply/explore/review/session-*;
- `AGENTS.md`, `README.md`, FAQ, quick-start;
- поиск `git checkout|restore|reset|clean`, `восстанов* файл`, `откат файл`.

Что кит про git **говорит** (это не запрет restore):

- `README.md:62` и `.cursor/docs/kit-template-workflow.md:35-39` — публикация поставки: `git checkout main`, merge, обычный push без `--force`.
- `openspec/specs/kit-distribution/spec.md:32` — `push --force` в `main` запрещён; это закон ветки поставки кита, не запрет restore рабочих файлов.
- `/review` и archive используют `git diff` / `git show` как чтение (`review/SKILL.md:69-85,156-161`).
- `session-restore` восстанавливает **заметки сессии**, не файлы git.

Откуда отказ restore может взяться на практике:

1. **Пользовательские rules Cursor** (вне репозитория кита). В этой среде действует Git Safety Protocol: не выполнять destructive git (`reset --hard`, force push и т.п.), пока пользователь явно не попросил. Явная просьба «восстанови файлы» этим протоколом как раз допускается.
2. **Общие ограничения агента / платформы:** осторожность к необратимым командам; sandbox; подтверждение опасных shell-команд.
3. **Косвенное чтение write-guard кита:** `git restore` меняет `.bsl` или `src/**/*.xml` без writer/skill. Агент может остановиться по `1c-agent-delegation.mdc:11,15` или `1c-xml-write-guard.mdc:13`, хотя текст этих правил говорит про Write/StrReplace/Delete, а не про git.
4. **Протокол команды:** внутри explore/apply/restore свободный «почини дерево git» может быть отвергнут как действие вне скилла (`session-discipline.mdc:28-30`).
5. **Нет хуков кита:** `.cursorrules`, `hooks.json`, `.cursorignore` в репозитории не найдены.

Итог для цели «иногда восстановить файлы»: отдельного kit-запрета снимать не нужно. Нужно либо явно разрешить git-restore в правилах, либо зафиксировать, что restore не считается сырой правкой XML/BSL. Сейчас это не записано ни как запрет, ни как разрешение.

---

## 4. Абсолютные запреты vs уже допускающие явное разрешение

### 4.1 Абсолютные (исключения нет или исключение не про «пользователь разрешил»)

| Запрет | Почему абсолютный |
|---|---|
| Создание / изменение файлов метаданных, копирование XML, новые каталоги объектов | `1c-no-metadata-creation.mdc:8-15,38-40` «Никогда» / «Без исключений» |
| Заимствование, form-add, template-add, ChildObjects, `-FromObject`, remove-form | `1c-halt-triggers.mdc:40-42`; Mode Gate `:168`; no-metadata `:44-48` |
| Сырой Write/StrReplace/Delete оркестратора по `src/**/*.xml` | `1c-xml-write-guard.mdc:19`; `forms-mxl-mode-gate.mdc:182` «никогда» |
| Правка синонима / реквизита / состава объекта по просьбе «напрямую» | `forms-mxl-mode-gate.mdc:149` |
| Explore / explain: реализация кода | `openspec-explore/SKILL.md:388-390`; `openspec-explain/SKILL.md:169` «без исключений» |
| session-restore: Write `.bsl` / XML | `session-restore/SKILL.md:24-26` |
| Профиль модели / overlay / формулировка пользователя снимают write guard | `model-adaptation.mdc:44` — прямо запрещено считать это разрешением |
| Built-in explore/generalPurpose для 1С | `tool-name-guard.mdc:49` |
| Ручное создание артефактов ЗНИ в обход `/opsx:new` | `sdd-workflow.mdc:58` |
| Writer создаёт новые файлы/папки или XML | `onec-code-writer.md:660` |

Узкое исключение no-metadata (`:42-44`) **не** делает создание объектов разрешимым: оно про уже существующие Form/Template/СКД через skill.

### 4.2 Уже допускают явное разрешение / узкий обход

| Механизм | Что снимает | Что не снимает | Где записано |
|---|---|---|---|
| «без агентов» / «без ревью» | Прямая правка `.bsl` / отказ от reviewer | Не действует в apply/review (кроме Mechanical+reviewer) | `1c-halt-triggers.mdc:86-89` |
| Light / Mechanical / однострочная / комментарии | Полный OpenSpec и writer (для Mechanical) | Safety floor, promotion | `1c-halt-triggers.mdc:56-89` |
| Явная просьба сменить поставку формы | `manual`/`bsl-only` → `assisted` + skill | Сырой Write; создание формы; состав объекта | `forms-mxl-mode-gate.mdc:129-149` |
| Явная просьба / `[mxl:assisted]` / AskQuestion | Ручной макет | Сырой Template.xml; провал побайтного круга | `forms-mxl-mode-gate.mdc:151-162` |
| Явная просьба по схеме | Ручная СКД | Полная сборка поверх живой схемы; сырой XML | `forms-mxl-mode-gate.mdc:164` |
| `--skip-architect <причина>` | Architect Gate на new | Первая проверка; нарезка задач | `architect-gate.mdc:108,135`; `openspec-new-change/SKILL.md:390-396` |
| `.gate-override.yaml` `design-challenge` / `acceptance-loop` | Layer 4 / петля, ≤7 дней | Бессрочный обход | `openspec-verify-change/SKILL.md:349,391-393` |
| «ок» на старте apply без verify | Напоминание, не сам write-guard | Следующий новый чат снова напомнит | `openspec-apply-change/SKILL.md:95-99` |
| Явное согласие после исчерпания Task | Продолжить без агента | Подмена отчёта без пометки риска | `model-selection.mdc:231` |
| Workaround по явной просьбе | Verified-cause HALT | Нужны риски и follow-up | `verified-cause-gate.mdc:71` |
| `--force-legacy` | Карточка непринятых срезов на archive | Вопрос отсутствия verify; следы качества | `openspec-archive-change/SKILL.md:121,214` |
| `--batch` | Пауза приёмки каждого среза | Write-guard, Mode Gate, маркеры | `openspec-apply-change/SKILL.md:282` |
| docs-fix | Прямая правка docs/rules | BSL/XML `src/` | `task-triage.mdc:20` |
| `-api` / явная модель | Режим без API / таблица моделей | Гейты (`faq-kit.md:30`; `model-adaptation.mdc:44`) | `session-discipline.mdc:32-39` |

### 4.3 Что это значит для «вшить обход по явному решению»

Кит уже умеет **узкие** явные разрешения: форма, макет, схема, skip-architect, gate-override, «без ревью». Общего выключателя «пользователь разрешил — делай что угодно» нет. Наоборот, `model-adaptation.mdc:44` закрывает обход write guard формулировкой пользователя.

Чтобы по умолчанию запреты продолжали действовать, существующий образец такой:

1. Default остаётся стоп.
2. Срабатывает только явная просьба в текущем сообщении (не handoff, не «продолжай», не голая цифра) — как в `forms-mxl-mode-gate.mdc:131,160`.
3. Решение записывается (`debug.md` § Apply permissions или `.gate-override.yaml`).
4. Обход не расширяется на соседние запреты (форма ≠ создание объекта; skip-architect ≠ verify; макет ≠ сырой Write).

Для git restore отдельный запрет снимать нечего: его нет. Имеет смысл явно сказать, что restore по просьбе пользователя не считается сырой правкой XML/BSL — иначе агент может остановиться по write-guard.

---

## 5. Ключевые цитаты (лимит 30 строк)

```
1c-xml-write-guard.mdc:13  Оркестратор НЕ использует Write, StrReplace, Delete для XML-файлов 1С в src/
1c-xml-write-guard.mdc:19  Сырой Write/StrReplace/Delete оркестратора по src/**/*.xml — запрещён всегда.
1c-no-metadata-creation.mdc:10  Никогда не создавать и не изменять файлы метаданных 1С
1c-no-metadata-creation.mdc:38  Без исключений
1c-agent-delegation.mdc:11  BSL: оркестратор не Write/StrReplace .bsl.
1c-agent-delegation.mdc:13  Apply-gate: writer/reviewer и прямая правка .bsl — только /opsx:apply
1c-halt-triggers.mdc:54  Реализация (writer/reviewer, прямая правка .bsl) — только в /opsx:apply.
1c-halt-triggers.mdc:86  «без агентов» / «без ревью» от пользователя
forms-mxl-mode-gate.mdc:147  Разового разрешения на одну правку без смены режима нет.
forms-mxl-mode-gate.mdc:182  Оркестратор никогда не делает сырой Write/StrReplace/Delete по src/**/*.xml.
model-adaptation.mdc:44  ни формулировка пользователя не снимают write guard, LINT GATE, … гейты метаданных/форм
session-discipline.mdc:30  Нарушение → СТОП, сообщить пользователю (не выполнять молча).
openspec-explore/SKILL.md:388  BSL write guard, tool-name-guard, 1c-agent-delegation — без исключений.
```

Git: в `.cursor/rules` совпадений на `git checkout|restore|reset` нет. Единственные kit-упоминания `git checkout` — публикация шаблона (`README.md:62`, `kit-template-workflow.md:35`).
