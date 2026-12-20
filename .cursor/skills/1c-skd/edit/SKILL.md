---
name: 1c-skd-edit
description: "Spot-edit an existing DCS Template.xml. Then validate. Unhandled operations and support-guard refusal go to the person in the same reply."
---

# 1c-skd/edit

Точечная правка существующей схемы компоновки. После правки — `1c-skd/validate`. Полная сборка поверх живой схемы не применяется.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-skd/edit/scripts/skd-edit.ps1 -TemplatePath "<path>" -Operation <op> -Value "<value>"
```

| Parameter | Description |
|-----------|-------------|
| TemplatePath | Путь к Template.xml или каталогу макета. Алиас: `Path` |
| Operation | Операция: `add-field`, `modify-field`, `remove-field`, `set-query`, `patch-query` и другие из списка скрипта |
| Value | Значение операции |
| DataSet | Имя набора, по умолчанию первый |
| Variant | Имя варианта настроек |

Заголовок поля набора: `-Operation modify-field -Value "Имя [НовыйЗаголовок]"`.

Неумеемая операция и отказ защиты поддержки уходят человеку в том же ответе. Режим формы не откатывается. Сырой записи `Template.xml` нет.
