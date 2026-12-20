---
name: 1c-skd-compile
description: "Compile a DCS Template.xml from JSON. Do not compile over a live schema for a spot edit."
---

# 1c-skd/compile

Собирает `Template.xml` схемы компоновки из JSON. Для точечной правки живой схемы не применяется — для неё `1c-skd/edit`.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-skd/compile/scripts/skd-compile.ps1 -DefinitionFile "<json>" -OutputPath "<Template.xml>"
```

| Parameter | Description |
|-----------|-------------|
| DefinitionFile | JSON схемы |
| Value | JSON строкой, вместо файла |
| OutputPath | Путь к Template.xml |

Справочник DSL: `skd-dsl-spec.md`. После сборки — `1c-skd/validate`.

Сырой записи `Template.xml` нет. Отказ защиты поддержки называется человеку.
