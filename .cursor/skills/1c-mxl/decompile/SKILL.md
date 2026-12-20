---
name: 1c-mxl-decompile
description: "Decompile Template.xml to JSON. Always pass OutputPath. Round-trip JSON is written outside src."
---

# 1c-mxl/decompile

Читает `Template.xml` и пишет JSON. Обратная операция к сборке.

Всегда передавать `-OutputPath`: без него в stdout попадает JSON. JSON круга пишется вне `src/`.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-mxl/decompile/scripts/mxl-decompile.ps1 -TemplatePath "<path>/Template.xml" -OutputPath "<temp>.json"
```

| Parameter | Required | Description |
|-----------|:--------:|-------------|
| TemplatePath | yes | Путь к Template.xml. Алиас: `Path` |
| OutputPath | для круга | Куда писать JSON. Каталог должен существовать |

Ключи, которые есть только в разобранном JSON, оставлять на месте: они нужны обратной сборке.
