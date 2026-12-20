---
name: 1c-form-info
description: "Read an exported managed form and print a compact summary of elements, attributes, commands and events. Read-only."
---

# 1C Form Info

Читает выгруженный `Form.xml` управляемой формы и печатает сводку: дерево элементов, реквизиты, команды, события. Файл формы не пишет.

Страницы по умолчанию свёрнуты в `(N items)`. Командная панель формы печатается отдельным разделом, вне дерева разметки.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-forms/info/scripts/form-info.ps1 -FormPath "<path>"
```

| Parameter | Required | Default | Description |
|-----------|:--------:|---------|-------------|
| FormPath | yes | — | Путь к Form.xml. Алиас: `Path`. Каталог формы раскрывается в `Ext/Form.xml` |
| Expand | no | — | Имена страниц или `*` |
| Limit | no | 150 | Потолок строк |
| Offset | no | 0 | Пропуск строк |
| Handlers | no | off | Обработчики со строками в `Module.bsl`; отсутствующий в модуле помечается |

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-forms/info/scripts/form-info.ps1 -FormPath "<path>" -Expand "*"
powershell.exe -NoProfile -File .cursor/skills/1c-forms/info/scripts/form-info.ps1 -FormPath "<path>" -Handlers
```

## Output

Заголовок: имя формы, заголовок и объект из пути и XML.

Свойства: только отличия от значений по умолчанию.

События формы: `OnCreateAtServer -> ИмяОбработчика`.

Элементы: дерево с типом, путём данных, флагами и событиями.

| Abbreviation | Element |
|---|---|
| `[Group:V]` / `[Group:H]` / `[Group:AH]` / `[Group:AV]` | UsualGroup |
| `[Input]` | InputField |
| `[Check]` | CheckBoxField |
| `[Label]` | LabelDecoration |
| `[Table]` | Table |
| `[Button]` | Button |
| `[Pages]` / `[Page]` | Pages / Page |
| `[AutoCmdBar]` | Командная панель формы, отдельный раздел |

Флаги только при отличии: `[visible:false]`, `[enabled:false]`, `[ro]`. Путь данных: `-> Object.Field`. События: `{OnChange}`.

Реквизиты: `*` и `(main)` — основной реквизит. DynamicList показывает основную таблицу через `->`.

Навык только читает файл формы.
