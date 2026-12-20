---
name: 1c-mxl-validate
description: "Validate Template.xml structure. Default success is one line. Detailed list only with -Detailed."
---

# 1c-mxl/validate

Проверяет `Template.xml` на ошибки структуры. Только чтение.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-mxl/validate/scripts/mxl-validate.ps1 -TemplatePath "<path>"
```

| Parameter | Required | Default | Description |
|-----------|:--------:|---------|-------------|
| TemplatePath | no | — | `Template.xml`, каталог макета или дескриптор `Templates/<Name>.xml`. Алиас: `Path` |
| ProcessorName / TemplateName | no | — | Вместо пути |
| SrcDir | no | `src` | Каталог выгрузки |
| Detailed | no | off | Печатать и успешные проверки |
| MaxErrors | no | 20 | Остановка после N ошибок |

## Output

Без замечаний — одна строка:

```
=== Validation OK: Template.Invoice (12 checks) ===
```

С замечаниями или с `-Detailed`:

```
[ERROR] Row 15: cell format index 38 > format palette size (37)

=== Result: 1 errors, 0 warnings (12 checks) ===
```

Код 0 — ошибок нет, предупреждения допустимы. Код 1 — есть ошибки.

Старого вывода `All checks passed.` по умолчанию нет.
