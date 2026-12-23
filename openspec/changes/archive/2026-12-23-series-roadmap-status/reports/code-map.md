# Срез S1 — Карта серии, план узлов и просмотр серии (2026-12-23)

- **S1.1** · протокол настройки · Phase 0 — при первом подъёме каркаса в целевом проекте создаётся пустой каталог серий. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):65
- **S1.2** · протокол настройки · каталог серий — уже настроенный проект без каталога живёт как сейчас, пустой каталог сам не создаётся. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):87
- **S1.3** · протокол настройки · каталог серий — папка серии пишется только по явной просьбе после подтверждения. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):87
- **S1.4** · протокол настройки · шаблон паспорта — короткая секция со ссылкой на каталог или текущую серию, без узлов и статусов. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):302-304
- **S1.5** · протокол настройки · Phase 4.5 — синхронизация маркеров продуктовую ссылку на карту не трогает. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):397
- **S1.6** · протокол настройки · повторный запуск — если каталог не заводили, паспорт ради ссылки не переписывают. [`.cursor/docs/init-project-protocol.md`](.cursor/docs/init-project-protocol.md):149
- **S1.7** · фиксация договорённости · каркас OpenSpec — при отсутствии `openspec/` создаётся тот же пустой каталог, в черновик паспорта только ссылка. [`.cursor/rules/capture-to-project.mdc`](.cursor/rules/capture-to-project.mdc):19
- **S1.8** · разбор · карта серии — пустой каталог и папка серии пишутся по явной просьбе только после подтверждения. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):19
- **S1.9** · разбор · состав узла — постоянный номер, этап, цель, имя папки, зависимости по номерам и бриф. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):323-332
- **S1.10** · разбор · правка узлов — подтверждённая запись узлов и брифов без создания каталога заявки. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):325
- **S1.19** · разбор · бриф узла — исследование по серии и номеру читает бриф и общие решения. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):58-60
- **S1.11** · просмотр состояния · без имени — одна серия показывается целиком, несколько сначала уточняют карту, без папок серий остаётся вопрос о заявке. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):20-28
- **S1.12** · просмотр состояния · статус узла — считается по списку заявок на диске, не по ручной галочке. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):30-38
- **S1.13** · просмотр состояния · расхождения — карта показывает расхождения и сама их не чинит. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):40
- **S1.14** · просмотр состояния · с именем заявки — снимок одной заявки, карта серии не открывается. [`.cursor/skills/openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):44
- **S1.15** · команда просмотра · вход — без имени команда отсылает к скиллу и карту не пишет. [`.cursor/commands/opsx-status.md`](.cursor/commands/opsx-status.md):8
- **S1.16** · краткий маршрут · строка просмотра — без имени видна серия или вопрос о заявке, с именем снимок одной заявки. [`.cursor/docs/quick-start.md`](.cursor/docs/quick-start.md):63
- **S1.17** · реализация заявки · граница — читаются артефакты заявки и паспорт, каталог серий не открывается. [`.cursor/skills/openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):74
- **S1.18** · сверка по тексту · навыки среза — статус карту не пишет, реализация каталог не читает, в ките нет каталога серий и паспорта, отдельной команды карты нет.
- **S1.20** · разбор · паспорт — после подтверждения записи каталога или серии в уже настроенном проекте дописывается только ссылка. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):19
- **S1.21** · разбор · этап узла — при планировании этап обязателен и не пустой. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):327
- **S1.22** · разбор · брифы и решения — ссылки держат имя заявки, не путь живой папки. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):327
- **S1.23** · разбор · исследование узла — сохранённый бриф сам не переписывается, постановка сначала в чате. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):60
- **S1.24** · сверка по тексту · навык разбора — ссылка в паспорте, непустой этап, имя заявки и запрет переписывать бриф на месте.

# Срез S2 — Создание и закрытие карту молча не меняют (2026-12-23)

- **S2.1** · создание заявки · новая заявка — членство и этап спрашивают только при папке серии, без согласия карта прежняя. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):177-185
- **S2.2** · создание заявки · имя узла — обновить имя предлагают только после согласия на конкретный узел с другим именем. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):186
- **S2.3** · создание заявки · следующий шаг — подтверждение карты не смешивают с вопросом маркера и не подменяют проверку постановки. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):177
- **S2.4** · создание заявки · продолжение — если каталог заявки уже есть, привязку имени снова не спрашивают. [`.cursor/skills/openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):169
- **S2.5** · закрытие заявки · после переноса — статус руками не ставят, показывают ставшие доступными узлы. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):315-320
- **S2.6** · закрытие заявки · одиночное закрытие — пакетное закрытие карту не ведёт. [`.cursor/skills/openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):315
- **S2.7** · разбор · смена имени — после расхождения имя в узле правят после подтверждения, зависимости на номерах не меняют. [`.cursor/skills/openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):335
- **S2.8** · сверка по тексту · навыки создания, закрытия и разбора — без подтверждения карта не пишется, продолжение привязку снова не спрашивает, закрытие статус руками не ставит, пакетное закрытие карту не ведёт.
