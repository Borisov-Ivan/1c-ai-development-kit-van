# Шаблоны BSL Language Server

Копируйте файлы как есть и подставьте свои пути. Полный мануал в поставке: [`.cursor/docs/bsl-language-server.md`](../../docs/bsl-language-server.md). В репозитории kit: [`doc/bsl-language-server-setup.md`](../../../doc/bsl-language-server-setup.md).

| Файл | Куда |
|------|------|
| `user-settings.windows-manual.json` | Фрагмент User settings Cursor для Windows `.exe` в `C:\Tools` |
| `user-settings.external-jar.json` | Фрагмент User settings для `.jar` и своей Java |
| `workspace-enable.json` | `.vscode/settings.json` проекта: сервер включён |
| `workspace-disable.json` | `.vscode/settings.json` проекта: сервер выключен |
| `project-small.json` | `.bsl-language-server.json` небольшой конфигурации |
| `project-large.json` | `.bsl-language-server.json` большого репозитория с исключениями |
| `SERVER-INFO.example` | Файл версии рядом с папкой сборки |

`languageServerEnabled` включает и выключает сервер. `.bsl-language-server.json` задаёт обход и диагностику, сервер этим файлом не выключается.
