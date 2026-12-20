---
name: 1c-forms-decompile
description: "Draft JSON from an existing Form.xml. Read-only. The draft is not a lossless round-trip and does not replace a spot edit."
---

# 1c-forms/decompile

Читает существующий `Form.xml` и пишет черновой JSON. `Form.xml` не пишет.

Черновик не заменяет точечную правку живой формы. Конструкции вне DSL помечаются `_todo`. Разбор → сборка для точечной правки живой формы не применяется: для неё `1c-forms/edit`.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-forms/decompile/scripts/form-decompile.ps1 -FormPath "<path>/Ext/Form.xml" -OutputPath "<draft>.form.json"
```

| Parameter | Required | Default | Description |
|-----------|:--------:|---------|-------------|
| FormPath | yes | — | Путь к Form.xml. Алиас: `Path` |
| OutputPath | no | `<stem>.form.json` или stdout | Куда писать черновик |

Вывод черновой. Перед сборкой каждый `_todo` разбирает человек.
