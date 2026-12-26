# Срез S1 — Карточка конца серии и перенос после согласия (2026-12-26)

- **S1.1** · навык закрытия · блок модуля — конец серии считается по папкам, не по очереди. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):348-357
- **S1.2** · навык закрытия · блок модуля — закрытие заявки папку серии не переносит. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):346-346
- **S1.3** · навык закрытия · блок модуля — на настоящем конце карточка предлагает убрать папку и команды разбора нет. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):14-14
- **S1.4** · навык закрытия · блок модуля — согласие на следующем ходе переносит папку, другой ответ оставляет её. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):390-396
- **S1.5** · навык закрытия · блок модуля — после согласия папка лежит в архиве серий, занятую цель не затирают. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):398-402
- **S1.6** · навык закрытия · блок модуля — после того же согласия ссылка паспорта на убранную серию становится ссылкой на каталог. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):404-404
- **S1.7** · навык пакетного закрытия · блок модуля — пакет очередь обновляет, серию не предлагает и папку не переносит. [`.cursor/skills/openspec-bulk-archive-change/SKILL.md`](.cursor/skills/openspec-bulk-archive-change/SKILL.md):145-151
- **S1.8** · навык исследования · блок модуля — бриф читается только из живой папки, архив серий не читается. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):54-60
- **S1.9** · навык закрытия · блок модуля — очередь, ручные исключения и прежняя карточка разбора остаются, пока серия не закончена. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):359-379
- **S1.10** · навык пакетного закрытия · блок модуля — повтор имени очередь не пишет, блок серии не печатается. [`.cursor/skills/openspec-bulk-archive-change/SKILL.md`](.cursor/skills/openspec-bulk-archive-change/SKILL.md):145-151
- **S1.11** · навык исследования · блок модуля — запись серии и ссылка в паспорт этим срезом не менялись. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):343-357
- **S1.12** · дельта требований · блок модуля — дельта среза не переписывалась. [`openspec/changes/kit-series-end/specs/change-series-roadmap/spec.md`](openspec/changes/kit-series-end/specs/change-series-roadmap/spec.md):34-413

# Срез S2 — Просмотр законченной серии и поздняя архивация (2026-12-26)

- **S2.1** · навык просмотра · блок модуля — законченная серия названа законченной, названа архивация с именем серии, согласия нет, папка не двигается. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):26-30
- **S2.2** · навык просмотра · блок модуля — после переноса единственной серии снова спрашивают открытую заявку, архив серий серией не считается. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):24-27
- **S2.3** · навык закрытия · блок модуля — имя серии принимается, если открытой заявки нет; после согласия вызывается тот же перенос. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):23-39
- **S2.4** · команда архивации · блок модуля — имя может быть серией при отсутствии открытой заявки, новой команды нет. [`.cursor/commands/opsx-archive.md`](.cursor/commands/opsx-archive.md):18-18
- **S2.5** · навык создания заявки · блок модуля — поиск очередей остаётся в каталоге живых серий, архив серий в поиск не входит. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):177-177
- **S2.6** · навык исследования · блок модуля — имя, уже лежащее в архиве серий после даты, новой серии не записывается. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):343-343
- **S2.7** · краткий старт · блок модуля — хвост называет конец серии, согласие и ту же архивацию. [`.cursor/docs/quick-start.md`](.cursor/docs/quick-start.md):132-132
- **S2.8** · частые вопросы · блок модуля — конец серии отсылает к краткому старту, пакет серию не уносит. [`.cursor/docs/faq-kit.md`](.cursor/docs/faq-kit.md):15-17
- **S2.9** · словарь · блок модуля — есть законченная серия и архив серий вместе с прежними терминами. [`.cursor/docs/glossary.md`](.cursor/docs/glossary.md):25-26
- **S2.10** · ADR-0033 · блок модуля — карта переживает закрытие заявки, реестр живых серий — папки каталога. [`openspec/adrs/ADR-0033-series-map-lives-outside-changes.md`](openspec/adrs/ADR-0033-series-map-lives-outside-changes.md):11-22
- **S2.11** · ADR-0037 · блок модуля — перенос серии назван отдельным согласием, закрытие заявки папку не уносит. [`openspec/adrs/ADR-0037-series-map-changes-only-after-confirm.md`](openspec/adrs/ADR-0037-series-map-changes-only-after-confirm.md):25-25
- **S2.12** · навык просмотра · блок модуля — прежние статусы, снимок одной заявки и команда разбора сохранены. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):32-46
- **S2.13** · тексты поставки · блок модуля — прежний порядок серии сохранён, индекс и файл поставки не менялись. [`.cursor/docs/quick-start.md`](.cursor/docs/quick-start.md):98-132
- **S2.14** · дельта требований · блок модуля — дельта среза не переписывалась, главная спека не изменена. [`openspec/changes/kit-series-end/specs/change-series-roadmap/spec.md`](openspec/changes/kit-series-end/specs/change-series-roadmap/spec.md):49-456
