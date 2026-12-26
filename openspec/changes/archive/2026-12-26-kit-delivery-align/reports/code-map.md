# Карта правок — kit-delivery-align

# Срез S1 — Состав ветки шаблона совпадает с живым деревом (2026-12-26)

- **S1.1** · спецификация поставки · требование «Ветка main — чистая поставка» (modified) — закон состава ветки шаблона совпадает с живым деревом: правила кита, индекс, описание репозитория, утилиты и `.gitignore`, без каталога разработки; утилиты в проект не копируются. [`openspec/specs/kit-distribution/spec.md`](openspec/specs/kit-distribution/spec.md):20-29
- **S1.2** · спецификация поставки · требование публикации и сценарии обновления (modified) — публикация снимает каталог разработки и оставляет утилиты. [`openspec/specs/kit-distribution/spec.md`](openspec/specs/kit-distribution/spec.md):23-35
- **S1.3** · описание репозитория · карта состава (modified) — карта называет тот же состав, что закон, и читается без спецификаций. [`README.md`](README.md):20-38
- **S1.4** · рецепт публикации · пункт ветки шаблона (modified) — на ветке разработки ссылка на закон; на ветке шаблона согласованная фраза состава без требования открыть спецификацию; утилиты остаются. [`kit-template-workflow.md`](.cursor/docs/kit-template-workflow.md):32-37
- **S1.5** · чеклист целостности · пункт состава `main` (modified) — на ветке разработки сверка с хозяином; на ветке шаблона своего полного списка нет, утилиты остаются. [`delivery-integrity.md`](.cursor/docs/delivery-integrity.md):20
- **S1.6** · частые вопросы · раздел поставки — указатель уже короткий, текст не переписывался. [`faq-kit.md`](.cursor/docs/faq-kit.md):53-55
- **S1.7** · краткий старт · указатели поставки — указатель уже короткий, текст не переписывался. [`quick-start.md`](.cursor/docs/quick-start.md):5-14
- **S1.8** · индекс поставки · указатели устройства репозитория — второго перечня состава нет, указатель словаря не менялся. [`AGENTS.md`](AGENTS.md):5-13
- **S1.9** · дельта поставки · сверка с хозяином — состав, публикация и роль карты совпадают. [`specs/kit-distribution/spec.md`](openspec/changes/kit-delivery-align/specs/kit-distribution/spec.md):5-21
- **S1.10** · закон и рецепт · сценарии публикации — оба текста снимают каталог разработки и оставляют утилиты. [`openspec/specs/kit-distribution/spec.md`](openspec/specs/kit-distribution/spec.md):23-35
- **S1.11** · рецепт, чеклист и указатели · сверка состава — второго полного перечня нет; `.gitignore` назван у хозяина.

# Срез S2 — Кит без карточки проекта и без списка знаний (2026-12-26)

- **S2.1** · якорь делегирования · обход карточки проекта (modified) — файла нет, команда не останавливается и карточку не создаёт; для работы только по киту вопрос имени не задаётся. [`1c-agent-delegation.mdc`](.cursor/rules/1c-agent-delegation.mdc):35
- **S2.2** · правило путей · ссылка на обход (modified) — когда карточка есть, пути из неё; когда нет, своей копии алгоритма нет. [`project-paths.mdc`](.cursor/rules/project-paths.mdc):11-15
- **S2.3** · вход исследования · обход карточки (modified) — исследование в ките без карточки не останавливается. [`openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):54
- **S2.4** · создание заявки · обход карточки (modified) — kit-only заявка не спрашивает имя и карточку не создаёт. [`openspec-new-change/SKILL.md`](.cursor/skills/openspec-new-change/SKILL.md):68
- **S2.5** · проверка заявки · обход карточки (modified) — отсутствие файла не останавливает проверку. [`openspec-verify-change/SKILL.md`](.cursor/skills/openspec-verify-change/SKILL.md):187
- **S2.6** · реализация · обход карточки (modified) — отсутствие файла не останавливает реализацию. [`openspec-apply-change/SKILL.md`](.cursor/skills/openspec-apply-change/SKILL.md):78
- **S2.7** · закрытие · обход карточки (modified) — отсутствие файла не останавливает закрытие. [`openspec-archive-change/SKILL.md`](.cursor/skills/openspec-archive-change/SKILL.md):91
- **S2.8** · дописывание · обход карточки (modified) — отсутствие файла не останавливает дописывание. [`openspec-extend-change/SKILL.md`](.cursor/skills/openspec-extend-change/SKILL.md):67
- **S2.9** · снимок · обход карточки (modified) — отсутствие файла не останавливает снимок. [`openspec-status/SKILL.md`](.cursor/skills/openspec-status/SKILL.md):58
- **S2.10** · проверка символов · обход карточки (modified) — пути не выдумываются, карточка не создаётся. [`code-truth-gate.mdc`](.cursor/rules/code-truth-gate.mdc):26
- **S2.11** · ревью · обход карточки (modified) — отсутствие файла не останавливает ревью. [`review/SKILL.md`](.cursor/skills/review/SKILL.md):82
- **S2.12** · формат знаний · § DISCOVERY — три состояния пустой базы уже записаны, текст не переписывался. [`knowledge-format.mdc`](.cursor/rules/knowledge-format.mdc):371-374
- **S2.13** · вход исследования · вызов пустой базы (modified) — нет списка и нет фактов, поиск даёт пустой список, список не создаётся. [`openspec-explore/SKILL.md`](.cursor/skills/openspec-explore/SKILL.md):54
- **S2.14** · проверка знаний · вызов пустой базы (modified) — пустая база не лечится пересборкой. [`openspec-knowledge-audit/SKILL.md`](.cursor/skills/openspec-knowledge-audit/SKILL.md):42
- **S2.15** · архитектурная проверка · вызов пустой базы (modified) — отсутствующий список не останавливает проверку. [`architect-gate.mdc`](.cursor/rules/architect-gate.mdc):71-73
- **S2.16** · проверка прецедента · вызов пустой базы (modified) — отсутствующий список не останавливает проверку. [`precedent-regression-gate.mdc`](.cursor/rules/precedent-regression-gate.mdc):71
- **S2.17** · дописывание · вызов пустой базы (modified) — отсутствующий список не останавливает дописывание. [`openspec-extend-change/SKILL.md`](.cursor/skills/openspec-extend-change/SKILL.md):69
- **S2.18** · навыки цикла и карточки обследования · сверка обхода — один обход у якоря, карточка в ките не создаётся.
- **S2.19** · формат знаний и вызывающие · сверка пустой базы — факты без списка не считаются пустой базой, список в ките не создаётся.
- **S2.20** · постоянный контекст · сверка размера — always-apply правила плюс индекс ниже порога чеклиста.
- **S2.21** · карточка обследования · ветка отсутствия (modified) — обследование не останавливается. [`onec-code-explorer.md`](.cursor/agents/onec-code-explorer.md):21
- **S2.22** · карточка архитектора · ветка отсутствия (modified) — разбор не останавливается. [`onec-code-architect.md`](.cursor/agents/onec-code-architect.md):17
- **S2.23** · карточка трассы · ветка отсутствия (modified) — разбор трассы не останавливается. [`onec-trace-analyst.md`](.cursor/agents/onec-trace-analyst.md):21

# Срез S3 — Один словарь поставки (2026-12-26)

- **S3.1** · словарь поставки · раздел серии — шесть терминов серии уже на месте, файл не переписывался. [`glossary.md`](.cursor/docs/glossary.md):18-25
- **S3.2** · второй файл словаря · короткая ссылка (modified) — своего списка терминов нет, единым словарём файл не называется. [`glossary.md`](openspec/glossary.md):1-4
- **S3.3** · индекс поставки · указатель словаря — уже ведёт на словарь поставки, строка не менялась. [`AGENTS.md`](AGENTS.md):13
- **S3.4** · словарь жаргона чата · сверка — остаётся отдельным и с общим словарём не сливается. [`chat-lexicon.md`](.cursor/docs/chat-lexicon.md):1-3
- **S3.5** · частые вопросы, индекс и рецепт · сверка краткого старта — поведение уже действует, тексты не переписывались.
- **S3.6** · живые указатели поставки · сверка — ведут на словарь поставки, второго списка терминов нет.
