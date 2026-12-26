---
name: /opsx:archive
id: opsx-archive
category: Workflow
description: Архивация завершённого change
---

Archive a completed change in the experimental workflow.

Ключ `-noapi` / `-api` пишется в любом сообщении чата и не является флагом этой команды (внутренний прогон verify зовёт платные модели).

**Первое действие:** прочитать `.cursor/skills/openspec-archive-change/SKILL.md` и далее идти по его шагам. До прочтения скилла — никаких чтений артефактов, трасс, модулей.

**Output style:** T-CONFIRM (`.cursor/docs/opsx-output-style.md` §5.5).

Input:
- Optionally specify a change name (e.g., `/opsx:archive add-auth`). If omitted, the skill will prompt for selection (step 1).
- Если открытой заявки с этим именем нет, имя может указать на живую законченную серию. Дальше шаги навыка закрытия для серии, без шагов закрытия заявки. Новой команды закрытия серии нет.
- **`--force-legacy`:** пропуск slice-gate на шаге 3.5 при непринятых **`S<N>.accept`** (legacy `S<N>.T<M>`) — архив без отметки в `tasks.md`, warnings. Иначе при `[ ]` на приёмочных задачах — карточка и **AskQuestion** (подтверждение как на slice gate в apply: отметка и продолжение / стоп / force-legacy).
