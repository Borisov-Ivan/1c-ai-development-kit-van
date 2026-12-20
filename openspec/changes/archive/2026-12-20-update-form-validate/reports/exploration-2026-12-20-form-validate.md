# Сравнение копий form-validate

## Вводные

- Исходный запрос: положить настройки линтера в `TRS33` и проверить, требует ли обновления kit-копия `form-validate.ps1`.
- Объект: `.cursor/skills/1c-forms/validate/scripts/form-validate.ps1` в kit и эталон `ai_rules_1c` `form-validate` v1.45.
- Дата: 2026-12-20.

Полный отчёт сравнения ниже. Настройки линтера в этот отчёт не входят: файл записан оркестратором в `C:\GitHub\TRS33\.bsl-language-server.json`.

---

**Вердикт: обновление нужно.** Kit-копия — ранний урезанный валидатор; эталон `form-validate` v1.45 закрывает загрузку XDTO, расширения, типы и модуль формы. Полная замена без правки `SKILL.md` сломает текущий контракт вызова.

Фактические размеры совпали с заданием по байтам и по **непустым** строкам: kit 13260 байт / 415 непустых (501 физическая), эталон 193709 байт / 2904 непустых (3079 физических). `SKILL.md` kit — 79 строк, не 60.

---

## 1. Заголовки версии / источника

**Kit** — заголовка версии и источника нет, файл начинается с `param`:

```
 1|param(
 2|	[Parameter(Mandatory)]
 3|	[string]$FormPath,
 4|
 5|	[int]$MaxErrors = 30
 6|)
 7|
 8|$ErrorActionPreference = "Stop"
 9|[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
10|
11|# --- Load XML ---
12|
13|if (-not (Test-Path $FormPath)) {
14|	Write-Error "File not found: $FormPath"
15|	exit 1
16|}
17|
18|$xmlDoc = New-Object System.Xml.XmlDocument
19|$xmlDoc.PreserveWhitespace = $false
20|try {
```

**Эталон** — `form-validate v1.45`, источник cc-1c-skills, локальные дельты в шапке:

```
 1|# form-validate v1.45 — Validate 1C managed form
 2|# Source: https://github.com/Nikolay-Shirokov/cc-1c-skills
 3|# Local: DynamicList attributes without MainTable and QueryText are an error —
 4|# the form loads but fails to open. A type spelled with an export folder name
 5|# (cfg:Catalogs.X) is an error (12). The handler check (22) also refuses a
 6|# handler declared twice (error) and warns on a missing / wrong compilation
 7|# directive and on more mandatory parameters than the platform passes. Local
 8|# checks numbered after upstream's last: 28 — the main attribute of a default
 9|# object / record form belongs to the owner and a zero-length Description / Code
10|# is not bound; 29 — form-data conversion outside &НаСервере. (Local 1 — version
11|# vs Configuration.xml — was replaced by upstream 14, local 15 — Representation —
12|# by upstream 15; local 13 was merged into upstream 22.)
13|[CmdletBinding(PositionalBinding=$false)]
14|param(
15|	[Parameter(Mandatory, Position=0)]
16|	[Alias('Path')]
17|	[string]$FormPath,
18|
19|	[switch]$Detailed,
20|
```

Соседние kit-скрипты `form-compile.ps1` и `form-edit.ps1` уже несут строку `# Source: https://github.com/Nikolay-Shirokov/cc-1c-skills`; у `form-validate.ps1` её нет.

---

## 2. CLI

| | Kit | Эталон v1.45 |
|---|---|---|
| Обязательный аргумент | `-FormPath` | `-FormPath` (позиция 0, алиас `-Path`) |
| Необязательные | `-MaxErrors` (30) | `-Detailed`, `-MaxErrors` (30), `-ContextFormPath`, `-ModulePath` |
| Путь | только существующий файл | файл, каталог → `Ext/Form.xml`, `Forms/Имя.xml` → `Ext/Form.xml`, пропуск `Ext/` |
| Код выхода | `0` нет ошибок (WARN допустимы); `1` ошибки / нет файла / битый XML | то же |
| Вывод по умолчанию | всегда подробный: `=== Validation: <имя> ===`, все `[OK]`, итог `Total: …` / `All checks passed.` / `Errors: N, Warnings: M` | краткий: при успехе одна строка `=== Validation OK: Form.<имя> (N checks) ===`; иначе шапка + `[ERROR]`/`[WARN]` + `=== Result: … ===` |
| Подробный вывод | единственный режим | только с `-Detailed` |

Kit `SKILL.md` вызывает:

```
powershell.exe -NoProfile -File .cursor/skills/1c-forms/validate/scripts/form-validate.ps1 -FormPath "<path>"
```

и описывает только `FormPath` и `MaxErrors`. Пример вывода в скилле совпадает с kit-скриптом (подробные `[OK]`).

Эталон без `-Detailed` этот пример **не** воспроизводит.

---

## 3. Что проверяет kit-копия

10 групп в скрипте (в `SKILL.md` таблица из 11 пунктов: уникальность id разнесена на элементы / реквизиты / команды; проверка `Title` в скилле **не** указана).

1. Корень `<Form>`; версия в наборе `2.17`, `2.20` (иначе WARN).
2. `<AutoCommandBar>` есть; `id="-1"` иначе **ERROR**.
3. Уникальность id элементов (пул элементов; колонки id — внутри реквизита).
4. Уникальность id реквизитов и id команд (отдельные пулы).
5. Компаньоны: 12 типов (`InputField`…`Table`); для таблицы — `ContextMenu`, `AutoCommandBar`, три Addition.
6. `DataPath` → корневой сегмент есть среди реквизитов (только тег `DataPath`).
7. Кнопка: `Form.Command.X` существует; `Form.StandardCommand.*` пропускается.
8. События формы и элементов: непустое имя обработчика.
9. У каждой команды есть непустой `Action` — **ERROR**.
10. Не больше одного `MainAttribute=true`.
11. `Title` формы — многоязычный XML (`v8:item`), не плоский текст. В `SKILL.md` отсутствует.

Скрипт читает только переданный `Form.xml`. Модуль, дескриптор формы, `Configuration.xml` и метаданные владельца не открывает.

---

## 4. Что есть в эталоне и нет в kit

Нумерация эталона: проверки 1–11 без номера в тексте ошибки; с 12 номер в строке. Локальные 28 и 29.

### Структура и маршрутизация
- Разрешение пути (каталог / дескриптор / `Ext/`).
- Чужой корень XML → `1. Wrong validator: …` (роль, СКД, MXL, метаданные и т.д.).
- Элемент `ChildItems` без `name`/`id` (проверка 18).
- Известный тег элемента: **38** тегов + **2** старых имени (`LableDecoration`, `LableField`); тег новее версии формата — ошибка.
- Свойства типа: **38** таблиц свойств; чужой регистр / чужое свойство — WARN (20).
- Размещение в контейнере: **12** контейнеров — WARN (21).
- Порядок дочерних тегов: **29** типов — WARN (16).

### Имена
- Дубли имён элементов, реквизитов, команд, колонок, параметров формы. Kit ловит только дубли **id**.

### Типы и пространства имён
- **12:** 10 запрещённых runtime/UI-типов, 39 закрытых типов, 30 префиксов `cfg:`; `cfg:Catalogs.X` (имя папки выгрузки) — ошибка; `External*` в контексте конфигурации — ошибка.
- **13:** префикс в `Type` / `TypeSet` / `xsi:type` должен быть объявлен в файле.
- DynamicList без `MainTable` и `QueryText` — ошибка (локально).
- **17:** `Field`/`CalculatedField`/`Parameter` списка при совместимости < 8.3.19 — WARN (читает якорь выгрузки).

### Привязки данных
- Не только `DataPath`, а **8** тегов: `DataPath`, `TitleDataPath`, `FooterDataPath`, `HeaderDataPath`, `MultipleValue*`, `RowPictureDataPath`.
- Цепочка `Items.<Таблица>.CurrentData.*`.
- Прочие `*DataPath` и `xr:DataPath` в своей части файла (без снимка `BaseForm`).
- Числовые ссылки Конфигуратора (`10`, `1/0:<uuid>`) пропускаются.

### События, команды, модуль
- **11:** у расширения — версия `BaseForm`, `callType` ∈ {Before, After, Override}, id добавленных реквизитов/команд ≥ 1000000; `callType` без `BaseForm` — WARN.
- **22:** сверка обработчиков и `Action` с `Ext/Form/Module.bsl` (или `-ModulePath`): нет процедуры — ERROR; двойное объявление — ERROR; нет/неверная директива и лишние обязательные параметры — WARN (**40** ключей арности); несвязанная процедура — WARN.
- **24:** `Перем` модуля с именем реквизита формы — ERROR.
- **29:** `РеквизитФормыВЗначение` / `ЗначениеВРеквизитФормы` вне `&НаСервере` — ERROR.

### Компаньоны и дополнения
- Та же таблица обязательных компаньонов, что в kit (проверка 4).
- **19:** компаньон не того типа / дубль компаньона; **7** видов компаньонов, шире kit (включая `RowActionsPanel`, `SelectedItemsActionsPanel`, PDF).
- **23:** `AdditionSource` у SearchString / ViewStatus / SearchControl.

### Перечисления, оформление, цвета
- **15:** **210** наборов допустимых enum-значений, **39** типов в области проверки, **7** старых имён, **5** синонимов ввода.
- **25:** поля условного оформления.
- **26:** `Enum.X.EnumValue.Y` в `DesignTimeValue` — ошибка.
- **27:** палитры `web:` (**146**) и `win:` (**30**).

### Метаданные и версия формата
- Диапазон формата **2.17–2.21** (kit знает только 2.17 и 2.20).
- **14:** версия `Form.xml` (и `BaseForm`) = дескриптор `Forms/<Имя>.xml`; расхождение с остальной выгрузкой — WARN. Читает `Configuration.xml` / корень EPF как якорь.
- **28:** основная форма объекта/записи: тип главного реквизита = владелец; привязка `Description`/`Code` при нулевой длине — ошибка. Читает XML владельца.

По грубой мере: в kit **16** вызовов `Report-Error`, в эталоне **56**.

---

## 5. Что kit проверяет, а эталон — нет

Отдельной группы проверок у kit нет. Отличия — строгость и покрытие тех же тем:

| Тема | Kit | Эталон |
|---|---|---|
| `AutoCommandBar id` ≠ `-1`, но число | ERROR | WARN (в корпусе УТ/БП/ERP так у 3 форм из 21097) |
| Команда без `Action` | ERROR | WARN (назначение в рантайме, 406 команд на 275 формах корпуса) |
| Версия `2.21` | WARN («known: 2.17, 2.20») | OK внутри 2.17–2.21 |
| Текст ошибки `Title` | «Fix in Configurator / metadata export» | «Use top-level 'title' key in form-compile DSL» |
| Подробный `[OK]` без флага | всегда | только `-Detailed` |

Проверка `Title` есть в обоих скриптах; в kit-`SKILL.md` её нет.

---

## 6. Ломающие отличия при замене скрипта

Вызов из `SKILL.md` (`-File … -FormPath "<path>"`) **формально останется валидным**: `-FormPath` и `-MaxErrors` сохранены, коды `0`/`1` те же.

Изменится поведение, на которое опирается текущий скилл:

1. **Вывод.** Скилл обещает блок `[OK] …` и `All checks passed.` Эталон без `-Detailed` печатает одну строку успеха или только проблемы.
2. **Код выхода на типичных формах.** Пустой `Action` и `AutoCommandBar id` ≠ `-1` в kit дают `exit 1`, в эталоне — WARN и `exit 0`.
3. **Новые ERROR → `exit 1`.** Дубли имён, DynamicList без источника, типы, префиксы, enum, цвета, обработчик не найден в модуле, столкновение `Перем`, проверка 28/29. Форма, которую kit пропускал, может начать падать.
4. **Чтение соседних файлов.** Эталон сам открывает `Form/Module.bsl`, дескриптор формы, якорь выгрузки, XML владельца. Kit этого не делает. Для read-only скилла это допустимо, но скилл сейчас обещает проверку только `Form.xml`.
5. **Путь.** Эталон примет каталог формы; kit требует файл. Текущая команда скилла от этого не ломается.

Итог: заменить только `.ps1` и оставить `validate/SKILL.md` как есть — да, сломает документированный контракт (вывод, список проверок, severity `Action`/`AutoCommandBar`, версии 2.17/2.20).

---

## 7. Лицензия / NOTICE

В самом эталонном `form-validate.ps1` **нет** текста MIT, строки `Copyright` и слова `LICENSE`. Есть только:

```
# Source: https://github.com/Nikolay-Shirokov/cc-1c-skills
```

MIT, Nikolay-Shirokov / cc-1c-skills объявлены в `C:\GitHub\ai_rules_1c\content\skills\1c-metadata-manage\NOTICE.md`:

- Upstream: `https://github.com/Nikolay-Shirokov/cc-1c-skills`
- `form-validate` в списке PowerShell-валидаторов, база слияния `8b65398` (2026-12-05)
- `Licence: MIT`

Текст лицензии там:

```
MIT License

Copyright (c) 2025-2026 Nick Shirokov

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

Рядом с эталонным скриптом (`tools/1c-form-validate/`) отдельного NOTICE нет. В kit у `1c-forms/validate` NOTICE тоже нет.

---

## 8. Вердикт и рекомендация

**Обновление нужно.**

1. Kit закрывает ранний каркас (id, компаньоны, один `DataPath`, пустой обработчик) и пропускает ошибки, из‑за которых платформа не грузит форму: незаявленный xmlns, неверный enum/цвет, `cfg:Catalogs.X`, DynamicList без источника.
2. Нет уникальности имён, проверки расширения (`BaseForm` / `callType` / id ≥ 1000000) и сверки с модулем формы.
3. Нет сверки версии с дескриптором и типа главного реквизита формы объекта (проверки 14 и 28).
4. Kit считает ошибкой то, что эталон после прогона по корпусу УТ/БП/ERP перевёл в предупреждение (`Action`, `id` командной панели) — ложные отказы на типовых выгрузках.
5. Набор версий kit устарел: `2.21` уже в проверенном диапазоне эталона.
6. `SKILL.md` kit уже расходится со своим скриптом: нет проверки `Title`.

**Рекомендация: полная замена** `form-validate.ps1` эталоном v1.45, не cherry-pick. Поздние проверки опираются на встроенные таблицы (enum, структура элементов, палитры, арность) и на разрешение пути/якоря выгрузки; выборочный перенос быстро разъедется.

Вместе со скриптом на стороне kit:

- переписать `.cursor/skills/1c-forms/validate/SKILL.md`: параметры (`Detailed`, `ContextFormPath`, `ModulePath`), разрешение пути, краткий вывод по умолчанию, `-Detailed` если нужно сохранить нынешний пример `[OK]`, полный список проверок, severity WARN для `Action` и `AutoCommandBar id`, диапазон 2.17–2.21, чтение `Module.bsl` и соседних XML;
- в команду скилла либо добавить `-Detailed` (сохранить текущий пример вывода), либо сменить пример на краткий вердикт эталона;
- при вендоринге — шапка Source и NOTICE/MIT, как уже сделано у compile/edit по строке Source;
- строка в `.cursor/skills/1c-forms/SKILL.md` («структурная проверка Form.xml») остаётся верной по роли, детали — в validate/`SKILL.md`.
