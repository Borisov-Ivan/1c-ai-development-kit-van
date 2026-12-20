---
name: 1c-forms-compile
description: "Compile Form.xml from JSON DSL. Only when form_mode for this form is assisted. No -FromObject, no form-add/ChildObjects. Do not compile over a live form for a spot edit."
---

# 1c-forms/compile

Сборка `Form.xml` из JSON. Только при `form_mode: assisted` этой формы.

## Hard rules

- Разрешено: `-JsonPath` и `-OutputPath` для уже существующей формы.
- Запрещено: `-FromObject`, form-add, ChildObjects, заимствование, создание объекта метаданных.
- Сборка поверх живой формы для точечной правки не применяется — для неё `1c-forms/edit`.
- Сырой записи `Form.xml` оркестратором нет.
- После сборки — `1c-forms/validate`.
- PowerShell 5.1.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-forms/compile/scripts/form-compile.ps1 -JsonPath "<dsl>.json" -OutputPath "<path>/Ext/Form.xml"
```

| Parameter | Required | Description |
|-----------|:--------:|-------------|
| JsonPath | для JSON | Путь к определению формы |
| OutputPath | yes | Путь к `Form.xml` |
| Preset | no | Имя пресета, по умолчанию `erp-standard` (`presets/erp-standard.json`) |

Ключ `-FromObject` в скрипте эталона есть. В kit его не вызывать.

После записи `Form.xml` скрипт дописывает в модуль формы пустые процедуры для новых обработчиков. Существующую процедуру не меняет. Эти заготовки входят в шаг модуля под ревью.

Пресет по умолчанию — `erp-standard`. Локальные отличия копии v1.244 — в шапке скрипта и в `NOTICE.md`.
