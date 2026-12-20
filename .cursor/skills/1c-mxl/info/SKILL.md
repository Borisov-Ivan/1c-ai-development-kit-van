---
name: 1c-mxl-info
description: "Read Template.xml and print named areas, parameters and column sets. Read-only."
---

# 1c-mxl/info

Читает `Template.xml` и печатает сводку: именованные области, параметры, наборы колонок. Файл макета не пишет.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-mxl/info/scripts/mxl-info.ps1 -TemplatePath "<path>/Ext/Template.xml"
```

| Parameter | Required | Default | Description |
|-----------|:--------:|---------|-------------|
| TemplatePath | no | — | Путь к Template.xml. Алиас: `Path`. Каталог макета не раскрывается |
| ProcessorName / TemplateName | no | — | Вместо пути |
| SrcDir | no | `src` | Каталог выгрузки |
| Format | no | `text` | `text` или `json` |
| WithText | no | off | Статический текст и шаблоны |
| MaxParams | no | 10 | Параметров на область |
| Limit | no | 150 | Потолок строк |
| Offset | no | 0 | Пропуск строк |

Области идут сверху вниз. Номера строк и колонок в сводке — с нуля, как в XML.
