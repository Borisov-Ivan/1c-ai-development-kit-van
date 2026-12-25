---
name: /opsx:verify
id: opsx-verify
category: Workflow
description: "Quality gate для ЗНИ: объём и режим по контексту; находки объясняются прозой; мелочи правятся сама развилки — обсуждение без кодов Na/Nc."
---

Проверка постановки и плана изменения перед реализацией, между срезами и перед архивацией. Режим — только `pre-apply` / `post-apply` по `.cursor/skills/openspec-verify-change/SKILL.md`. Глубину прогона выбирает навык проверки (без ключей в палитре).

Ключ `-noapi` / `-api` пишется в любом сообщении чата и не является флагом этой команды.

**Контракт для пользователя:** на вход только имя ЗНИ `<change-name>`. **Одна команда → одно финальное сообщение** с карточкой вердикта и **`**Следующий шаг:**`** (последнее видимое сообщение запуска, в т.ч. если синтез на ходе уведомления о фоне). Verify **сам** чинит repair-класс (internal Repair Loop, max 2 attempts) без «Подтвердить?» и без ping-pong extend↔verify в чате. Ответ: «можно apply» + **Следующий шаг** (`/opsx:apply` \| `/opsx:archive` по `verify_mode`) \| decision + ответ в чате \| terminal fail + чат/extend \| тихий статус (1a) + next step. **Запрещено** закрывать verify «отчёт учтён» / «дополнительных действий нет» без **`**Следующий шаг:**`**. Chat Surface Contract — §2.6 `opsx-output-style.md`.

**Первое действие:** прочитать `.cursor/skills/openspec-verify-change/SKILL.md` и идти по шагам. До прочтения скилла — не читать артефакты ЗНИ, трассы, модули.

**Input:**
- `/opsx:verify [<change-name>]` — пример: `/opsx:verify add-auth`; опционально в том же сообщении фразы вроде «проверь срез S2», «после приёмки S3».

**Подробности:** шаги, фильтр новизны со снимком `snapshot` в YAML отчёта, условный вызов агентов — в скилле; шаблон чата — `.cursor/skills/openspec-verify-change/templates/chat-summary.md`; коммуникация — `.cursor/rules/verify-user-communication.mdc`.
