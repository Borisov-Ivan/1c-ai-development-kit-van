---
name: 1c-skd-validate
description: "Validate a DCS Template.xml. Missing XSD directory is named to the person."
---

# 1c-skd/validate

Проверяет схему компоновки. Только чтение.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-skd/validate/scripts/skd-validate.ps1 -TemplatePath "<path>"
```

| Parameter | Description |
|-----------|-------------|
| TemplatePath | Template.xml, каталог макета или дескриптор. Алиас: `Path` |
| Detailed | Печатать и успешные проверки |
| MaxErrors | Потолок ошибок, по умолчанию 20 |

Код 0 — ошибок нет. Код 1 — есть ошибки.

Если каталога XSD нет, сводка заканчивается `XSD not checked`. Это называется человеку в том же ответе. Навыка загрузки схем в kit нет.
