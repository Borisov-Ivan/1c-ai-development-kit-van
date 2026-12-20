---
name: 1c-skd-info
description: "Read a DCS Template.xml and print a compact summary. Read-only."
---

# 1c-skd/info

Читает схему компоновки и печатает сводку. Файл схемы не пишет.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-skd/info/scripts/skd-info.ps1 -TemplatePath "<path>"
```

| Parameter | Description |
|-----------|-------------|
| TemplatePath | Путь к Template.xml или каталогу макета. Алиас: `Path` |
| Mode | Режим, по умолчанию `overview`. Подробности — `modes-reference.md` |
| Name | Имя набора, поля или варианта |
| Limit / Offset | Постраничный вывод |

Без `-Name` — карта, с `-Name` — подробности элемента.
