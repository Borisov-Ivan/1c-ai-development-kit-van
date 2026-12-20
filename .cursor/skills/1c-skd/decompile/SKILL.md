---
name: 1c-skd-decompile
description: "Draft JSON from a DCS Template.xml. Read-only. Does not replace a spot edit."
---

# 1c-skd/decompile

Читает схему компоновки и пишет черновой JSON. `Template.xml` не пишет.

Черновик не заменяет точечную правку. Разбор → сборка переписывает весь макет; для живой схемы — `1c-skd/edit`.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-skd/decompile/scripts/skd-decompile.ps1 -TemplatePath "<Template.xml>" -OutputPath "<schema.json>"
```

| Parameter | Description |
|-----------|-------------|
| TemplatePath | Путь к Template.xml. Алиас: `Path` |
| OutputPath | Куда писать JSON; без него — stdout |

Вывод черновой.
