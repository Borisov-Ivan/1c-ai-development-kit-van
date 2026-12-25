# Exploration: живые расхождения маршрута и стыков проверки

Дата: 2026-12-24. Режим: только чтение правил и команд kit; навыки — точечно, чтобы зафиксировать расхождение с правилом. `src/**` и `.bsl` не читались.

## Вводные

- **Вопрос исследования:** какие расхождения маршрута и проверки ещё живы в правилах?
- **Исходный запрос:** опереться на сегодняшний разбор и проверить живые расхождения.
- **Симптом:** запрошена проверка согласованности комплекта.
- **Объекты/пути:** `.cursor/rules/sdd-workflow.mdc`, `session-discipline.mdc`, `gate-dispatcher.mdc`, `architect-gate.mdc`, `command-skill-gate.mdc`, `command-session-persistence.mdc`, `AGENTS.md`, команды `opsx-explore.md`, `opsx-new.md`, `opsx-verify.md`, `opsx-apply.md`, `opsx-archive.md`. Точечно: навыки new / apply / archive / verify / status / extend; always-apply `1c-agent-delegation.mdc`; on-demand `1c-halt-triggers.mdc`, `task-triage.mdc`, `code-truth-gate.mdc`, `precedent-regression-gate.mdc`, `chat-output-budget-full.mdc`, `model-selection.mdc`.
- **База знаний:** таксономия kit есть. Списка `_index.yaml` нет, фактов нет. Discovery выполнен, совпадений нет. `openspec/project.md` отсутствует.
- **Опора на сегодняшний разбор:** `reports/exploration-2026-12-24-kit-process.md` и `reports/exploration-2026-12-24-kit-always-context.md`. Ниже — повторная сверка по живым файлам, не пересказ тех отчётов.
- **Вне охвата:** поставка, паспорт, индекс знаний, свёртка навыков.

## Свод

Каркас цикла **explore → new → verify → apply → verify → archive** задаёт `.cursor/rules/sdd-workflow.mdc`. Файл **не** входит в always-apply (`alwaysApply: false`). В постоянном контексте цикл только назван одной строкой `AGENTS.md:9` со ссылкой на этот файл. Четыре always-apply правила (`session-discipline`, `gate-dispatcher`, `chat-output-budget`, `1c-agent-delegation`) каркас не держат.

Пять пунктов брифа узла 1 по живым файлам **подтверждаются**. Создание заявки в навыке ведёт только в проверку. Старт разработки без отчёта предлагает проверить или продолжить. Архив при совпавших узлах проверку не вызывает, в том числе когда снимок был до разработки. Падение разбора решения: соседние абзацы навыка создания то запрещают, то разрешают самодельный отчёт.

Целое маршрута ломают не формулировки схемы, а стыки, которые агент видит раньше выключенного каркаса:

1. Always-apply apply-gate после готовых артефактов шлёт в `/opsx:apply`, минуя проверку.
2. Навык apply без отчёта проверки разрешает начать задачи.
3. Архив при совпавших узлах закрывает заявку без post-apply проверки, хотя принцип каркаса обещает, что пропуск закрывает archive (auto-verify).
4. Падение разбора решения на new может закрыться самодельным `architecture-new-selfreview-*.md`, после чего создание доходит до сводки и шага проверки уже с подменённым разбором.

Исключения, которые схема сама называет (замена значения без повторной проверки постановки; Light Mode), целое не ломают, пока первая полная проверка уже была. Обход первой проверки и обход проверки после кода — ломают.

## 1. Кто задаёт каркас цикла

| Вопрос | Ответ | file:line |
|---|---|---|
| Какой файл задаёт каркас | `.cursor/rules/sdd-workflow.mdc`, блок FLOW и таблица этапов | `sdd-workflow.mdc:10-15`, `:21-28` |
| Always-apply? | нет | `sdd-workflow.mdc:3` |
| Кто always-apply | четыре правила | `session-discipline.mdc:3`, `gate-dispatcher.mdc:3`, `chat-output-budget.mdc:3`, `1c-agent-delegation.mdc:3` |
| Что видит каждый ход про цикл | одна строка-указатель | `AGENTS.md:9` |
| Команды цикла сами каркас не держат | первое действие — Read своего SKILL | `opsx-explore.md:8`, `opsx-new.md:12`, `opsx-verify.md:14`, `opsx-apply.md:12`, `opsx-archive.md:12` |
| Диспетчер гейтов | перечисляет этапы, не порядок цикла | `gate-dispatcher.mdc:33` |

`sdd-workflow.mdc:6` называет себя «единственный рабочий процесс», но из постоянного контекста выключен. Агент на обычном ходе видит указатель в `AGENTS.md` и apply-gate, а не FLOW.

## 2. Контекст брифа узла 1 — сверка

| Пункт брифа | Вердикт | file:line | Комментарий по живому тексту |
|---|---|---|---|
| Каркас цикла сейчас выключен из постоянного контекста | **подтверждён** | `sdd-workflow.mdc:3`; always-apply список выше; `AGENTS.md:9` | Каркас жив, но on-demand. Сегодняшний always-context отчёт это уже фиксировал; живой frontmatter совпадает. |
| Создание заявки ведёт только в проверку | **подтверждён** для навыка; команда молчит | навык: `openspec-new-change/SKILL.md:17`, `:466`; команда: `opsx-new.md:1-19` следующего шага не называет | Навык: один next step `/opsx:verify <name>`, без «verify или apply», без auto-chain. Команда только велит читать навык. Always-apply после артефактов говорит иначе — см. §4. |
| Старт разработки при отсутствии отчёта предлагает проверить или продолжить | **подтверждён** | `openspec-apply-change/SKILL.md:89-91`; повтор в `openspec-status/SKILL.md:103`, `:109` | Вне карточки сдачи выбор: `/opsx:verify` или продолжить задачи. «Продолжить → задачи можно начать.» |
| Архив при совпавших узлах проверку не вызывает | **подтверждён** | `openspec-archive-change/SKILL.md:53` | «Узлы совпали — новый отчёт не писать и проверку не вызывать, даже если сырые суммы разошлись.» Строка срабатывает и когда в снимке режим был до разработки, а закрытие идёт после неё. Та же норма в таблице глубины: `openspec-verify-change/SKILL.md:120`. |
| Если разбор решения на создании заявки падает, соседние абзацы то запрещают, то разрешают самодельный отчёт | **подтверждён** | запрет: `openspec-new-change/SKILL.md:238`; разрешение: `:385` | `:238` — после исчерпания цепочки СТОП, не подменять отчёт текстом оркестратора. `:385` — если архитектор упал после 1 retry, оркестратор пишет `architecture-new-selfreview-*.md`. Соседний `:289` снова запрещает писать tasks.md текстом оркестратора; `:434` разрешает самому собрать один контейнерный срез. |

## 3. Где правила и навыки говорят разное

### 3.1 Старт apply

| Источник | Что говорит | file:line |
|---|---|---|
| Каркас | new → verify → apply | `sdd-workflow.mdc:11` |
| Принцип каркаса | основная точка проверки — `/opsx:verify` pre-apply; обзор маршрута «не обещает, что проверка до разработки никогда не останавливает старт» | `sdd-workflow.mdc:72`, `:78` |
| Навык создания | единственный следующий шаг — проверка | `openspec-new-change/SKILL.md:17`, `:466` |
| Команда new | следующего шага нет | `opsx-new.md:12` |
| Команда apply | своей копии шага нет, идти по навыку; ссылка на «Принципы» sdd-workflow | `opsx-apply.md:12` |
| Навык apply | нет отчёта → проверить **или** продолжить | `openspec-apply-change/SKILL.md:89-91` |
| Гейт архитектора на apply | soft redirect; нет `verification-*.md` — предупреждение; не дублирует new/verify | `architect-gate.mdc:118` |
| Always-apply apply-gate | артефакты готовы → `/opsx:apply` | `1c-agent-delegation.mdc:13` |
| Halt apply-gate | change есть, apply не вызван → предложить `/opsx:apply` | `1c-halt-triggers.mdc:54` |
| Explore без change | writer запрещён → `/opsx:new` (проверка не названа) | `1c-agent-delegation.mdc:17` |
| Triage full-cycle | explore → new → verify → apply (второй verify и archive не названы) | `task-triage.mdc:23` |
| Прецедент на apply | стоп только если CRITICAL уже записан в артефактах; без отчёта проверки сигнала нет | `precedent-regression-gate.mdc:52` |
| Хвост навыка apply | «Can be invoked anytime», fluid, не phase-locked | `openspec-apply-change/SKILL.md:669-674` |

Правило каркаса и навык создания требуют проверку до кода. Навык apply, status, architect-gate на apply и always-apply apply-gate допускают старт без неё. Фраза `sdd-workflow.mdc:78` уже снимает обещание, что проверка всегда останавливает старт — это согласование с обходом, не закрытие обхода.

Отдельно: `opsx-apply.md:12` и `command-skill-gate.mdc:13`, `:22` отсылают норму «на продолжении скилл не перечитывать» в раздел «Принципы» `sdd-workflow.mdc`. В `:71-79` такой нормы нет. Норма живёт в `session-discipline.mdc:20`.

### 3.2 Архив

| Источник | Что говорит | file:line |
|---|---|---|
| Каркас FLOW | apply → verify → archive | `sdd-workflow.mdc:11` |
| Принцип каркаса | пропуск post-apply verify закрывает archive (auto-verify) или явный `/opsx:verify` | `sdd-workflow.mdc:78` |
| Строка этапа archive в каркасе | slice-gate / sync / facts; auto-verify не назван | `sdd-workflow.mdc:28` |
| Команда archive | читает навык; про внутренний verify сказано только в ключе `-noapi` | `opsx-archive.md:10-12` |
| Навык archive, ветка 1 | свежий финальный отчёт и совпавшие входы → проверку не вызывать | `openspec-archive-change/SKILL.md:50` |
| Навык archive, ветка 2 | свежего финала нет, нормативные ключи совпали → проверку не вызывать | `:51` |
| Навык archive, узлы совпали | проверку не вызывать, даже если сырые суммы разошлись; в том числе pre-apply снимок при закрытии после разработки | `:53` |
| Навык archive, узел изменился | тихий прогон на глубину узла | `:56` |
| Навык archive | не писать «рекомендуется запустить verify перед архивом» | `:58` |
| Таблица глубины verify | «узлы совпали» действует и для архива, в том числе смена режима до/после | `openspec-verify-change/SKILL.md:120` |
| Verify после кода | при post-apply предлагает archive | `openspec-verify-change/SKILL.md:539` |
| Verify Layer 2.4 | пропускается, когда все задачи `[x]` | `openspec-verify-change/SKILL.md:326` |
| Status | все приёмки `[x]` → archive, «возможно verify если нет final verify» | `openspec-status/SKILL.md:108` |
| Code-truth | на archive сверяет имена с кодом, не заменяет проверку постановки | `code-truth-gate.mdc:14`, `:41-43` |

Каркас обещает, что пропуск второй проверки закрывает auto-verify архива. Живой навык архива auto-verify запускает только когда узел изменился. При совпавших узлах проверка не вызывается, даже если последний отчёт был до разработки. Status ещё допускает «возможно verify»; archive этот намёк запрещает класть в warnings.

Пустой Glob `verification-*.md` в шаге 2a не назван отдельной веткой (`openspec-archive-change/SKILL.md:46-56`). Ветка 3 описана как расхождение сумм или отсутствие сумм узлов в снимке, то есть предполагает, что последний отчёт уже взят.

### 3.3 Глубина verify

| Источник | Что говорит | file:line |
|---|---|---|
| Каркас, Lite | ≤5 задач на глубину verify не влияет; глубину выбирает оркестратор внутри SKILL verify | `sdd-workflow.mdc:67` |
| Команда verify | глубину выбирает оркестратор внутри skill, без ключей в палитре | `opsx-verify.md:8` |
| Навык verify | хозяин таблицы — §1c; без скидок по объёму, кроме `verify_depth` | `openspec-verify-change/SKILL.md:18`, `:113-129` |
| Навык apply | глубину не назначать, брать из §1c | `openspec-apply-change/SKILL.md:392` |
| Навык archive | на ветке совпавших ключей «отдельное значение глубины не вводится»; при смене узла — глубина узла по §1c | `openspec-archive-change/SKILL.md:51`, `:56` |
| Навык extend | исход выбирает таблица §1c, «второго классификатора нет», но две причины «проверка не требуется» пересказаны | `openspec-extend-change/SKILL.md:463-464` |
| Навык status | смена узла → verify на глубину этого узла | `openspec-status/SKILL.md:99` |
| Каркас, замена значения | дополнение → применение без проверки постановки | `sdd-workflow.mdc:17` |
| Triage | та же замена значения не уводится в полный цикл | `task-triage.mdc:11` |

Правила каркаса и команда verify глубину не пересказывают: отсылают к навыку. Расхождение живёт между навыками: хозяин таблицы — verify §1c, но apply/archive/status/extend держат свои копии исходов «не вызывать / глубина узла / проверка не требуется». Для маршрута опасно не само наличие lite/incremental, а копии, которые могут разъехаться с таблицей. Каркас и triage согласованно разрешают замену значения без повторной проверки постановки — это названное исключение после уже пройденной первой полной проверки (`openspec-verify-change/SKILL.md:146`).

Шапка `architect-gate.mdc:2` и `:9` велит грузить гейт в explore/verify/apply/extend. **New в шапке нет**, хотя таблица `:114` делает Design Gate на new блокирующим. Создание заявки — место разбора решения, а правило включения гейта new не называет.

### 3.4 Падение разбора решения

| Источник | Что говорит | file:line |
|---|---|---|
| Навык new, общее падение Task | цепочка, затем СТОП; не подменять отчёт; не делать упрощённый вариант самому | `openspec-new-change/SKILL.md:238` |
| Навык new, падение архитектора Design Gate | после 1 retry — self-review и файл `architecture-new-selfreview-*.md` | `:385` |
| Навык new, падение архитектора задач | СТОП, tasks.md текстом оркестратора не писать | `:289` |
| Навык new, падение архитектора срезов | самому создать минимальный черновик из одного среза | `:434` |
| Architect-gate | цепочку довести прежде, чем закрывать Gate самодельным отчётом | `architect-gate.mdc:101` |
| Architect-gate, закрытие | самописный Rationale Gate не закрывает; закрывает `architecture-*.md` | `:155` |
| model-selection | после исчерпания — СТОП; самодельный отчёт не выдавать как равноценную замену без пометки и согласия | `model-selection.mdc:228` |
| chat-output-budget-full §5 | failed: цепочка; не подменять отчёт без явного согласия | `chat-output-budget-full.mdc:176` |
| session-discipline | new без проверки решения — остановиться | `session-discipline.mdc:68` |
| command-session-persistence | пропуск Design Gate — СТОП | `command-session-persistence.mdc:43` |
| Команда new | рекламирует `--skip-architect` | `opsx-new.md:19` |

Соседние абзацы одного навыка: `:238` запрещает самодельный отчёт, `:385` его предписывает. Правила цепочки (`architect-gate.mdc:101`, `model-selection.mdc:228`, `chat-output-budget-full.mdc:176`) ближе к запрету: сначала довести вызов, самодельный текст не считать равной заменой. Навык на Design Gate короче: «1 retry», затем свой файл. Дисциплина сессии требует выполнить проверку решения, но не говорит, чей отчёт её закрывает.

Закрытие Gate по `architect-gate.mdc:149` смотрит на любой `architecture-*.md` с пересечением scope. Файл self-review с этой маской может закрыть гейт так же, как отчёт агента.

## 4. Что ломает целое маршрута

Критерий: агент может уйти в разработку или в архив без проверки, которую схема ставит обязательной.

| # | Обход | Почему это ломает целое | file:line |
|---|---|---|---|
| A | Старт разработки без отчёта проверки | Схема: verify до apply. Навык apply даёт «продолжить». Always-apply после артефактов сразу зовёт apply. Первая независимая проверка постановки может не состояться. | `sdd-workflow.mdc:11`; `openspec-apply-change/SKILL.md:89-91`; `1c-agent-delegation.mdc:13`; `1c-halt-triggers.mdc:54` |
| B | Архив без post-apply проверки при совпавших узлах | Схема: verify после apply. Принцип обещает auto-verify. Навык архива при совпавших узлах проверку не вызывает, в том числе если снимок был pre-apply. Если разработка шла без первого отчёта, внутреннего отчёта границы среза тоже может не быть — шаг 2a пустой Glob не описывает. | `sdd-workflow.mdc:11`, `:78`; `openspec-archive-change/SKILL.md:51-53`; `openspec-verify-change/SKILL.md:120`, `:326` |
| C | Цепочка A→B | Apply без отчёта → задачи и приёмки → archive по совпавшим узлам или без ясной ветки «отчёта нет». Ни независимый разбор постановки, ни сверка с архивом на post-apply (`:326` пропускает Layer 2.4 при всех `[x]`) могут не выполниться. Code-truth на archive сверяет имена, не постановку. | `openspec-apply-change/SKILL.md:91`; `openspec-archive-change/SKILL.md:53`; `code-truth-gate.mdc:14` |
| D | Самодельный разбор решения на new | Проверка решения формально «пройдена» файлом оркестратора. Дальше навык создания всё равно ведёт только в `/opsx:verify`, но вход в apply без отчёта проверки этот барьер снимает (обход A). | `openspec-new-change/SKILL.md:385`, `:149` через `architect-gate.mdc:149`; затем обход A |
| E | Always-apply не держит каркас | На ходе без Read `sdd-workflow.mdc` агент видит apply-gate «дальше apply» и не видит обязательный verify. Команды цикла каркас не повторяют. | `sdd-workflow.mdc:3`; `AGENTS.md:9`; `opsx-new.md:12`; `opsx-apply.md:12` |

Не ломает целое само по себе:

- Создание ведёт только в проверку — это как раз стык схемы, он жив в навыке new.
- Совпадение узлов на **входе apply при уже разрешающем итоге** — продолжение уже сделанной проверки, не обход первой.
- Замена значения без повторной проверки постановки — названное исключение после первой полной проверки.
- Предупреждение architect-gate на apply без отчёта — слабо, но само по себе не стартует код; старт даёт навык apply.

## Таблица file:line (сводка расхождений)

| Тема | Утверждение | file:line |
|---|---|---|
| Хозяин цикла | FLOW explore → new → verify → apply → verify → archive | `.cursor/rules/sdd-workflow.mdc:10-15` |
| Хозяин выключен | `alwaysApply: false` | `.cursor/rules/sdd-workflow.mdc:3` |
| Always-apply без каркаса | четыре правила | `session-discipline.mdc:3`, `gate-dispatcher.mdc:3`, `chat-output-budget.mdc:3`, `1c-agent-delegation.mdc:3` |
| Указатель в каждом ходе | цикл назван, тело не инжектится | `AGENTS.md:9` |
| New → только verify | один next step | `.cursor/skills/openspec-new-change/SKILL.md:17`, `:466` |
| Команда new молчит о следующем шаге | только Read навыка | `.cursor/commands/opsx-new.md:12` |
| Apply без отчёта | проверить или продолжить | `.cursor/skills/openspec-apply-change/SKILL.md:89-91` |
| Status без отчёта | тот же выбор | `.cursor/skills/openspec-status/SKILL.md:103`, `:109` |
| Architect на apply | предупреждение, не стоп | `.cursor/rules/architect-gate.mdc:118` |
| Always-apply apply-gate | артефакты готовы → apply | `.cursor/rules/1c-agent-delegation.mdc:13` |
| Halt apply-gate | предложить apply | `.cursor/rules/1c-halt-triggers.mdc:54` |
| Принцип «проверка не всегда стоп» | обзор не обещает остановку старта | `.cursor/rules/sdd-workflow.mdc:78` |
| Archive узлы совпали | проверку не вызывать | `.cursor/skills/openspec-archive-change/SKILL.md:53` |
| Archive без свежего финала | ключи совпали → не вызывать | `.cursor/skills/openspec-archive-change/SKILL.md:51` |
| Каркас про auto-verify | пропуск post-apply закрывает archive | `.cursor/rules/sdd-workflow.mdc:78` |
| Глубина, хозяин | таблица §1c | `.cursor/skills/openspec-verify-change/SKILL.md:113-129` |
| Глубина, каркас | Lite не влияет, выбор внутри SKILL | `.cursor/rules/sdd-workflow.mdc:67` |
| Глубина, команда verify | внутри skill | `.cursor/commands/opsx-verify.md:8` |
| Apply не назначает глубину | брать §1c | `.cursor/skills/openspec-apply-change/SKILL.md:392` |
| Extend пересказывает исход | две причины «проверка не требуется» | `.cursor/skills/openspec-extend-change/SKILL.md:463-464` |
| Замена значения | apply без проверки постановки | `.cursor/rules/sdd-workflow.mdc:17` |
| Падение Task на new | не подменять отчёт | `.cursor/skills/openspec-new-change/SKILL.md:238` |
| Падение архитектора на new | self-review файл | `.cursor/skills/openspec-new-change/SKILL.md:385` |
| Падение нарезки | свой контейнерный срез | `.cursor/skills/openspec-new-change/SKILL.md:434` |
| Падение задач | не писать tasks.md самому | `.cursor/skills/openspec-new-change/SKILL.md:289` |
| Цепочка до самодельного отчёта | довести Task | `.cursor/rules/architect-gate.mdc:101` |
| Самодельный ≠ равная замена | пометка и согласие | `.cursor/rules/model-selection.mdc:228` |
| Шапка architect-gate без new | грузить explore/verify/apply/extend | `.cursor/rules/architect-gate.mdc:2`, `:9` |
| Design Gate new в таблице | blocking | `.cursor/rules/architect-gate.mdc:114` |
| Ссылка apply на Принципы | нормы «не перечитывать скилл» там нет | `.cursor/commands/opsx-apply.md:12`; `.cursor/rules/sdd-workflow.mdc:71-79`; норма в `session-discipline.mdc:20` |
| Команда archive | auto-verify в тексте команды не описан | `.cursor/commands/opsx-archive.md:10-18` |
| Fluid apply | можно вызвать anytime | `.cursor/skills/openspec-apply-change/SKILL.md:673` |
| Post-apply без Layer 2.4 | все `[x]` — пропуск сверки с архивом | `.cursor/skills/openspec-verify-change/SKILL.md:326` |

## Что осталось согласованным

- Команды explore / new / verify / apply / archive единообразно требуют первым действием читать свой SKILL (`session-discipline.mdc:17-19` совпадает с текстами команд).
- Навык создания и FLOW каркаса совпадают: после new — verify, не apply.
- Команда verify и каркас совпадают: глубину выбирает навык, ключей в палитре нет.
- Строка «узлы совпали» в verify §1c, apply и archive говорит одно: новую проверку не писать. Расхождение не в этой фразе, а в том, что архив из-за неё закрывает заявку без второй проверки, которую обещает каркас.
- Дисциплина сессии и persistence требуют не пропускать проверку решения на new. Дыра не в пропуске шага, а в том, чей текст этот шаг закрывает.
