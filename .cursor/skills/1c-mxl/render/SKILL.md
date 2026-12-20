---
name: 1c-mxl-render
description: "Draw Template.xml as a PNG sketch and estimate A4 width. Windows only. Write the PNG outside src."
---

# 1c-mxl/render

Рисует макет как PNG и говорит, как ширина печатается на A4. Это эскиз, не отрисовка платформы. Только Windows.

Картинка пишется вне `src/`. По умолчанию — `%TEMP%\mxl-render\...`.

## Command

```powershell
powershell.exe -NoProfile -File .cursor/skills/1c-mxl/render/scripts/mxl-render.ps1 -TemplatePath "<path>/Ext/Template.xml"
```

| Parameter | Required | Default | Description |
|-----------|:--------:|---------|-------------|
| TemplatePath | no | — | Template.xml, каталог макета или дескриптор. Алиас: `Path` |
| ProcessorName / TemplateName / SrcDir | no | `src` | Путь по имени |
| OutputPath | no | временный каталог | Куда писать PNG. Вне `src/` |
| Area | no | — | Только строки названной области |
| Zoom | no | 1.0 | Масштаб |
| MaxHeight | no | 16000 | Потолок высоты картинки |

Рисунок, который круг не воспроизвёл, уходит человеку.
