---
name: 1c-mxl-compile
description: "Compile a spreadsheet Template.xml from JSON. Only with a recorded apply permission, including an explicit user request. Byte round-trip must match before editing an existing layout."
---

# 1c-mxl/compile

Собирает `Template.xml` табличного макета из JSON. Без записанного разрешения макет остаётся ручным. Сырой записи `Template.xml` нет.

Правка существующего макета — полная пересборка. Перед ней макет разбирается и собирается обратно без изменений. JSON разбора и файл обратной сборки пишутся вне `src/`. Совпадение — побайтно равный файл. Не совпал — файл не менять, в том же ответе сказать, что правку делает человек.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-mxl/compile/scripts/mxl-compile.ps1 -JsonPath "<path>.json" -OutputPath "<path>/Template.xml"
```

| Parameter | Required | Description |
|-----------|:--------:|-------------|
| JsonPath | yes | JSON макета, UTF-8 |
| OutputPath | yes | Путь `Template.xml`, относительный или абсолютный |

После сборки — `1c-mxl/validate`. Создание объекта макета в конфигурации этот навык не делает.

Защита поддержки может отказать. Отказ уходит человеку в том же ответе.
