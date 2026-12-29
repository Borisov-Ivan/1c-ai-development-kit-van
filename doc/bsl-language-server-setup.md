# BSL Language Server в Cursor

Мануал: установка, настройка, включение и выключение по проектам, диагностика.

Расширение **Language 1C (BSL)** (`1c-syntax.language-1c-bsl`) даёт подсветку само. Анализ кода, подсказки и замечания делает отдельная программа **BSL Language Server**. Если сервер не стартовал, файлы `.bsl` открываются, но счётчик наполнения контекста не появляется и в панели «Проблемы» нет замечаний сервера.

Проверено на расширении **2.1.4** и ручной Windows-сборке сервера **0.29.0**.

Шаблоны для копирования: [`.cursor/templates/bsl-language-server/`](../.cursor/templates/bsl-language-server/).

Каталог `doc/` в проект 1С не копируется. Та же инструкция для поставки лежит в [`.cursor/docs/bsl-language-server.md`](../.cursor/docs/bsl-language-server.md).

## 1. Что ставить

| Компонент | Зачем |
|-----------|--------|
| Cursor | Редактор |
| Расширение Language 1C (BSL), издатель `1c-syntax` | Подсветка и запуск сервера |
| BSL Language Server | Анализ `.bsl` |

Для Windows-сборки с `bsl-language-server.exe` отдельная Java **не нужна**: внутри архива уже есть среда выполнения.

Сервер стартует только когда в окне открыт файл языка BSL. В проекте без `.bsl` он не поднимается.

## 2. Установить расширение

1. `Ctrl+Shift+X`.
2. Найти **Language 1C (BSL)**.
3. Установить. Если Cursor просит — Reload Window.

## 3. Поставить сервер

Есть два рабочих способа. Для своей папки установки используйте ручной способ: автозагрузка кладёт сервер в служебный каталог Cursor и иногда скачивает неполную сборку.

### 3.1. Автозагрузка

Подходит, если GitHub доступен и скачанная сборка запускается.

В User settings:

```json
{
  "language-1c-bsl.downloadLanguageServer": true,
  "language-1c-bsl.languageServerExternalJar": false,
  "language-1c-bsl.languageServerEnabled": true
}
```

Сервер окажется здесь:

```text
%APPDATA%\Cursor\User\globalStorage\1c-syntax.language-1c-bsl\bsl-language-server\
```

Если после открытия `.bsl` сервер сразу падает, смотрите раздел диагностики. Частый случай: в автосборке нет файлов часовых поясов (`tzdb.dat`), процесс завершается, расширение перезапускает его несколько раз и останавливается.

### 3.2. Ручная установка Windows-сборки в свою папку

Это рекомендуемый способ, если автозагрузка ломается или нужен свой каталог.

1. Откройте https://github.com/1c-syntax/bsl-language-server/releases
2. Скачайте архив Windows, обычно `bsl-language-server_win.zip`.
3. Выберите базовый каталог **без кириллицы**, например `C:\Tools`. Расширение на Windows отказывается работать, если в `languageServerBaseInstallDir` есть русские буквы.
4. Разложите файлы так, как их ищет расширение 2.1.4:

```text
C:\Tools\                                  ← languageServerBaseInstallDir
└── bsl-language-server\
    ├── SERVER-INFO                        ← версия, которую возьмёт расширение
    └── 0.29.0\                            ← имя папки = версия из SERVER-INFO
        └── bsl-language-server\
            ├── bsl-language-server.exe
            ├── app\
            │   ├── bsl-language-server-0.29.0-exec.jar
            │   └── bsl-language-server.cfg
            └── runtime\                   ← встроенная JRE
```

`SERVER-INFO` — текстовый файл в одну строку:

```json
{"version":"0.29.0","lastUpdate":0}
```

Имя папки версии должно совпасть с полем `version`. Если архив распаковался сразу в `C:\Tools\bsl-language-server\bsl-language-server.exe`, этой схемы нет: расширение будет искать `...\0.29.0\bsl-language-server\bsl-language-server.exe` и не найдёт файл.

5. Проверьте запуск в PowerShell:

```powershell
& "C:\Tools\bsl-language-server\0.29.0\bsl-language-server\bsl-language-server.exe" --version
```

Ожидается строка вида `version: 0.29.0`. Предупреждения `sun.misc.Unsafe` нормальны.

### 3.3. Прописать ручную установку в Cursor

`Ctrl+Shift+P` → **Preferences: Open User Settings (JSON)**.

Для своей папки `C:\Tools` и Windows-сборки `.exe`:

```json
{
  "language-1c-bsl.downloadLanguageServer": false,
  "language-1c-bsl.languageServerExternalJar": false,
  "language-1c-bsl.languageServerBaseInstallDir": "C:\\Tools",
  "language-1c-bsl.languageServerEnabled": true,
  "language-1c-bsl.languageAutocomplete": "ru"
}
```

Готовый фрагмент: [`user-settings.windows-manual.json`](../.cursor/templates/bsl-language-server/user-settings.windows-manual.json).

Смысл ключей:

| Ключ | Для Windows `.exe` |
|------|---------------------|
| `downloadLanguageServer` | `false`, иначе расширение снова полезет на GitHub |
| `languageServerExternalJar` | `false`. Этот режим запускает `java -jar` и ждёт файл `.jar` |
| `languageServerBaseInstallDir` | Базовый каталог, **внутри которого** лежит папка `bsl-language-server` |
| `languageServerEnabled` | `true` — сервер включён во всех проектах, пока проект сам его не выключит |
| `languageAutocomplete` | `ru` — русские подсказки |

В JSON обратные слэши удваиваются: `C:\\Tools`.

После правки User settings сделайте **Reload Window** в каждом открытом окне проекта, где нужен сервер.

### 3.4. Свой путь установки

Меняется только базовый каталог. Пример: сервер лежит в `D:\1C\bsl-language-server\...`, тогда:

```json
"language-1c-bsl.languageServerBaseInstallDir": "D:\\1C"
```

Проверка глазами:

- есть файл `D:\1C\bsl-language-server\SERVER-INFO`;
- версия в этом файле совпадает с именем следующей папки;
- существует `D:\1C\bsl-language-server\<версия>\bsl-language-server\bsl-language-server.exe`.

Не указывайте в `BaseInstallDir` путь к самому `.exe` и не ставьте каталог с русскими буквами.

### 3.5. Режим External Jar — только для `.jar`

Этот режим нужен, если у вас файл `bsl-language-server.jar` и установленная Java. Путь к `.exe` сюда писать нельзя: расширение 2.1.4 всё равно вызовет `java -jar <путь>`. Если Java нет в PATH, будет ошибка `Can't find "java" executable at: java`.

```json
{
  "language-1c-bsl.downloadLanguageServer": false,
  "language-1c-bsl.languageServerExternalJar": true,
  "language-1c-bsl.languageServerExternalJarPath": "C:\\Tools\\bsl-language-server.jar",
  "language-1c-bsl.languageServerExternalJarJavaPath": "C:\\Program Files\\Java\\jdk-17\\bin\\java.exe",
  "language-1c-bsl.languageServerEnabled": true
}
```

Шаблон: [`user-settings.external-jar.json`](../.cursor/templates/bsl-language-server/user-settings.external-jar.json).

## 4. Включить и выключить сервер

Включение и выключение задаёт ключ `language-1c-bsl.languageServerEnabled`.

Порядок такой:

1. User settings — значение для всех проектов.
2. Файл проекта `.vscode/settings.json` — перекрывает User settings только в этом окне.

Файл `.bsl-language-server.json` сервер **не включает и не выключает**. Он задаёт язык замечаний, корень конфигурации, исключения и момент анализа.

`.cursorignore` прячет файлы от индекса Cursor. Обход каталогов сервером BSL он не останавливает.

### 4.1. Маленький проект — сервер включён

Можно ничего не писать в проект: сработает User settings с `"languageServerEnabled": true`.

Явно включить в проекте:

[`.vscode/settings.json`](../.cursor/templates/bsl-language-server/workspace-enable.json)

```json
{
  "language-1c-bsl.languageServerEnabled": true
}
```

### 4.2. Тяжёлый проект — сервер выключен

Положите в корень проекта [`.vscode/settings.json`](../.cursor/templates/bsl-language-server/workspace-disable.json):

```json
{
  "language-1c-bsl.languageServerEnabled": false
}
```

После этого Reload Window. Подсветка BSL останется, анализ сервера в этом проекте не запустится. Другие окна с включённым сервером не затрагиваются.

### 4.3. Оставить сервер, но сузить обход

Если сервер нужен, а выгрузка большая, ограничьте анализ файлом `.bsl-language-server.json` в корне workspace.

Корень конфигурации — папка, где лежит `Configuration.xml`. Для выгрузки вида `src/cf/Configuration.xml` это `src/cf`, не `src` и не родитель контура.

Пример для небольшой конфигурации с расширениями рядом:

[`project-small.json`](../.cursor/templates/bsl-language-server/project-small.json)

```json
{
  "$schema": "https://1c-syntax.github.io/bsl-language-server/configuration/schema.json",
  "language": "ru",
  "configurationRoot": "src/cf",
  "excludePaths": [
    ".git",
    "temp"
  ],
  "diagnostics": {
    "computeTrigger": "onSave",
    "analyzeOnStart": false,
    "skipSupport": "withSupportLocked"
  }
}
```

Пример для большого репозитория с несколькими контурами: корень — рабочая конфигурация, эталоны и второй контур исключены.

[`project-large.json`](../.cursor/templates/bsl-language-server/project-large.json)

```json
{
  "$schema": "https://1c-syntax.github.io/bsl-language-server/configuration/schema.json",
  "language": "ru",
  "configurationRoot": "src/ТРС33/cf",
  "excludePaths": [
    ".git",
    "temp",
    "src/ЕРПУХ",
    "src/ЕРПУХ33",
    "src/ТРС"
  ],
  "diagnostics": {
    "computeTrigger": "onSave",
    "analyzeOnStart": false,
    "skipSupport": "withSupportLocked"
  }
}
```

Подставьте свои пути. Если `configurationRoot` указывает на папку без `Configuration.xml`, сервер хуже понимает состав конфигурации и может дольше наполнять контекст.

`analyzeOnStart: false` не гоняет полную диагностику всех модулей при старте. `computeTrigger: onSave` пересчитывает замечания при сохранении.

Путь к платформе 1С нужен только если пользуетесь возможностями сервера, которым требуется каталог `bin` платформы:

```json
"v8platform": {
  "binPath": "C:/Program Files/1cv8/8.3.27.2214/bin"
}
```

## 5. Проверить, что сервер работает

1. Reload Window.
2. Откройте любой `.bsl`.
3. Дождитесь окончания наполнения контекста. Пока идёт обход, в строке состояния виден прогресс; когда обход закончен, счётчик останавливается.
4. Откройте панель **Проблемы**. У замечаний источник `bsl-language-server`.
5. В модуле должны появиться подсказки (`Ctrl+Space`) и, если включены, оценки сложности над процедурами.

Дополнительно:

- `Ctrl+Shift+P` → **Language 1C (BSL): Restart the BSL Language Server**
- **View → Output** → канал **BSL Language Server**
- В диспетчере задач есть процесс `bsl-language-server.exe`

Если открыто несколько окон с включённым сервером, процессов будет несколько: у каждого окна свой экземпляр.

## 6. Диагностика

Сначала ответьте на три вопроса: открыт ли `.bsl`, включён ли сервер в этом проекте, какой процесс реально запущен.

Журнал окна Cursor:

```text
%APPDATA%\Cursor\logs\<сессия>\windowN\exthost\1c-syntax.language-1c-bsl\BSL Language Server.log
```

и файл `exthost.log` того же окна. Текст ошибки часто дублируется в `renderer.log`.

Подробный обмен с сервером:

```json
"bsl.trace.server": "verbose"
```

После разбора верните `"off"`.

### Сервер не стартует, в журнале `Can't find "java" executable`

Включён `languageServerExternalJar: true`, а Java нет в PATH. Для Windows `.exe` этот режим не подходит. Поставьте `languageServerExternalJar: false` и задайте `languageServerBaseInstallDir`. Затем Reload Window.

### Сервер сразу падает, в журнале нет `tzdb.dat` / `tzmappings`

Автосборка в `globalStorage` неполная. Перейдите на ручную установку из раздела 3.2 и выключите автозагрузку.

### Ошибка `Could not update/download BSL Language Server` / TLS / rate limit

Сеть не даёт скачать релиз. Ручная установка + `downloadLanguageServer: false`.

При лимите GitHub API можно задать токен без дополнительных прав: https://github.com/settings/tokens

```json
"language-1c-bsl.githubToken": "ghp_xxxxxxxx"
```

или переменную окружения `LANGUAGE_1C_BSL_GITHUB_TOKEN`.

Корпоративный прокси задаётся обычными ключами Cursor `http.proxy` / `http.proxyStrictSSL`.

### В одном проекте работает, в другом нет

Сверьте три файла:

1. User settings — общий запуск сервера.
2. `.vscode/settings.json` проекта — включён или выключен сервер.
3. `.bsl-language-server.json` — корень конфигурации и исключения.

Типичная путаница: в тяжёлом проекте лежит json анализа, поэтому кажется, что сервер «настроен». Если `languageServerEnabled` нигде не выключен, сервер всё равно стартует и обходит выгрузку.

### Счётчик наполнения контекста долго не останавливается

Сервер уже стартовал и читает модули. Для большой выгрузки это ожидаемо. Что проверить:

- не смотрит ли `configurationRoot` мимо `Configuration.xml`;
- не попадают ли в обход эталонные выгрузки и второй контур;
- не исключены ли тяжёлые каталоги только в `.cursorignore`;
- хватает ли памяти: по умолчанию сервер получает `-Xmx4g` через `languageServerJavaOpts`.

Если обход в этом проекте не нужен — выключите сервер настройкой workspace, не json-файлом анализа.

### Есть подсветка, нет замечаний и подсказок сервера

Подсветка живёт в расширении и без сервера. Проверьте Output **BSL Language Server**, процесс `bsl-language-server.exe` и что в этом окне сервер не выключен.

### Нужна только подсветка

```json
"language-1c-bsl.languageServerEnabled": false
```

В User settings это выключит сервер везде. Для одного проекта пишите тот же ключ в `.vscode/settings.json`.

## 7. Обновить ручную сборку

1. Скачайте новый `bsl-language-server_win.zip`.
2. Положите его в новую папку версии рядом со старой, например `...\bsl-language-server\0.30.0\bsl-language-server\`.
3. В `SERVER-INFO` смените `version` на новую.
4. Reload Window или команда перезапуска сервера.
5. Проверьте `--version` у нового `.exe`.

Старую папку версии можно удалить после успешного старта.

## 8. Справочник ключей расширения

| Ключ | Назначение |
|------|------------|
| `language-1c-bsl.languageServerEnabled` | Включить или выключить сервер |
| `language-1c-bsl.downloadLanguageServer` | Автоскачивание с GitHub |
| `language-1c-bsl.languageServerBaseInstallDir` | Свой базовый каталог ручной Windows/Unix-сборки |
| `language-1c-bsl.languageServerExternalJar` | Запуск через `java -jar` |
| `language-1c-bsl.languageServerExternalJarPath` | Путь к `.jar`, не к `.exe` |
| `language-1c-bsl.languageServerExternalJarJavaPath` | Путь к `java.exe` для режима jar |
| `language-1c-bsl.languageServerJavaOpts` | Параметры JVM, по умолчанию `-Xmx4g` |
| `language-1c-bsl.languageServerConfiguration` | Имя json анализа, по умолчанию `.bsl-language-server.json` |
| `language-1c-bsl.languageAutocomplete` | Язык подсказок |
| `language-1c-bsl.githubToken` | Токен GitHub для автозагрузки |
| `bsl.trace.server` | Трассировка: `off` / `messages` / `verbose` |

## 9. Короткий маршрут

1. Поставить расширение Language 1C (BSL).
2. Положить Windows-сборку в схему с `SERVER-INFO` и папкой версии.
3. В User settings выключить автозагрузку и External Jar, указать свой `BaseInstallDir`.
4. Reload Window, открыть `.bsl`, дождаться остановки счётчика.
5. В тяжёлом проекте выключить сервер через `.vscode/settings.json`.
6. Если сервер в проекте нужен — задать `.bsl-language-server.json` с корнем на папку `Configuration.xml`.
