## Verify decision ledger

```yaml
closed_decisions:
  - id: map_membership_explicit
    summary: "В карту заявка попадает только после явного согласия. Пометка «вне серии» не требуется. Заявка вне карты узлом не становится и отдельной группой на просмотре серии не показывается."
    closed_at: "2026-12-22T17:44:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Без имени просмотр состояния сейчас спрашивает, какую открытую заявку показать. Заявки вне карты остаются в этом прежнем виде, когда карты нет."
      anchor: ".cursor/skills/openspec-status/SKILL.md:16"
  - id: status_map_or_open
    summary: "Если карта есть, просмотр без имени показывает серию и не спрашивает, какую заявку открыть. Если карты нет, остаётся прежний вопрос по открытым заявкам. С именем показывается снимок одной заявки."
    closed_at: "2026-12-22T17:44:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Без имени просмотр состояния сейчас спрашивает, какую открытую заявку показать."
      anchor: ".cursor/skills/openspec-status/SKILL.md:16"
  - id: create_asks_stage
    summary: "Если карта есть, создание новой заявки спрашивает, относится ли доработка к карте, и предлагает этап. Узел записывается только после явного согласия."
    closed_at: "2026-12-22T17:44:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Финал создания ведёт на проверку постановки и карту серии сейчас не спрашивает."
      anchor: ".cursor/skills/openspec-new-change/SKILL.md:439"
  - id: no_map_stays_old
    summary: "Проект без карты живёт как сейчас: пустой каталог не создаётся сам и не предлагается при просмотре состояния. Пустой каталог появляется при первой настройке нового проекта. Серия появляется по явной просьбе после подтверждения."
    closed_at: "2026-12-22T17:44:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Первичная настройка при отсутствии openspec/ создаёт каркас без каталога серий."
      anchor: ".cursor/docs/init-project-protocol.md:65"
  - id: archive_shows_ready_nodes
    summary: "После закрытия заявки показывают узлы, которые стали доступны. Хвост, который человек не называл, записывать не предлагают. Статус в карте руками не ставят."
    closed_at: "2026-12-22T17:44:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Закрытие переносит каталог в архив с префиксом даты и затем показывает короткую сводку."
      anchor: ".cursor/skills/openspec-archive-change/SKILL.md:310"
  - id: roadmaps_catalog
    summary: "Серии живут в каталоге openspec/roadmaps/, не в папке заявки и не в openspec/docs/. У серии своя папка с общими решениями, очередью и брифами. Отдельный файл-реестр не нужен."
    closed_at: "2026-12-22T18:29:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Закрытие переносит папку заявки в архив. Каталог openspec/docs/ уже создаётся первичной настройкой для других документов проекта."
      anchor: ".cursor/skills/openspec-archive-change/SKILL.md:310"
  - id: node_keeps_explore_brief
    summary: "У узла хранится бриф для следующего исследования. Планирование серии записывает узлы и брифы без создания каталога заявки. Исследование по ссылке на серию и номер узла читает этот бриф."
    closed_at: "2026-12-22T18:29:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Разбор сейчас не создаёт каталог заявки и для фичи часто ведёт на создание заявки. Замысел следующего шага иначе остаётся только в чате."
      anchor: ".cursor/skills/openspec-explore/SKILL.md:17"
  - id: several_series_ask_which
    summary: "Если в каталоге одна серия, просмотр без имени показывает её. Если серий несколько, сначала уточняют, какую карту открыть."
    closed_at: "2026-12-22T18:29:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Каталог серий допускает больше одной папки серии. Без уточнения просмотр не знает, какую очередь показать."
      anchor: ".cursor/skills/openspec-status/SKILL.md:16"
  - id: empty_catalog_not_a_map
    summary: "Пустой каталог после первой настройки ещё не карта. Пока нет ни одной папки серии, просмотр без имени спрашивает, какую открытую заявку показать. Показ серии начинается, когда есть хотя бы одна папка серии. Пустая выбранная серия не обещает, что шаг можно начинать."
    closed_at: "2026-12-22T21:34:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Без имени просмотр состояния сейчас спрашивает, какую открытую заявку показать. После первой настройки каталог серий уже есть и пуст, серий ещё нет."
      anchor: ".cursor/skills/openspec-status/SKILL.md:16"
  - id: create_search_name_across_series
    summary: "При нескольких сериях создание сначала ищет имя папки во всех сериях. Ровно одно совпадение вопрос о привязке и вопрос карты не задаёт. Имени нет — спрашивают членство, серию выбирают только после согласия войти, затем этап выбранной серии. Несколько совпадений называют серии и пару не угадывают. Пустой каталог без папок серий создание картой не считает. Обновить имя предлагают только после согласия на конкретный узел с другим именем."
    closed_at: "2026-12-22T22:06:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Финал создания ведёт на проверку постановки и карту серии сейчас не спрашивает. Каталог серий допускает больше одной папки."
      anchor: ".cursor/skills/openspec-new-change/SKILL.md:439"
  - id: create_stage_writes_new_node
    summary: "Если имени новой папки нет на карте и человек выбрал этап, у узла которого уже записано другое будущее имя, создание пишет новый узел под новым именем. Старый узел этапа имя меняет только если человек отдельно указал этот узел. Выбор этапа сам по себе согласием на этот узел не является."
    closed_at: "2026-12-22T22:45:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Финал создания ведёт на проверку постановки и карту серии сейчас не спрашивает."
      anchor: ".cursor/skills/openspec-new-change/SKILL.md:439"
  - id: archive_same_name_ask_which_series
    summary: "Если при закрытии то же имя папки записано у узлов нескольких серий, сначала называют эти серии и показывают узлы, которые стали доступны, только после выбора одной. Карту закрытие не пишет. Выбор серии на создании закрытие сам не подставляет."
    closed_at: "2026-12-22T22:45:00+09:00"
    source: verify-user-answer
    confirmed_by: user
    premise:
      claim: "Закрытие переносит каталог в архив с префиксом даты и затем показывает короткую сводку. Узлов серии закрытие сейчас не показывает."
      anchor: ".cursor/skills/openspec-archive-change/SKILL.md:310"
open_decision_id: null
decision_round: 5
verify_depth: full
assumptions_accepted: []
```

## Extend — 2026-12-22

- Источник: `--from-verify` `reports/verification-2026-12-22.md`, ответ человека A.
- Что изменено: `proposal.md` (What Changes п.4 и п.6, критерий 3); `design.md` (решения 1–3, Behavior Contract, зеркало решений verify, покрытие срезов); `specs/change-series-roadmap/spec.md`; `tasks.md` (S1.3, S1.4, S1.8, S1.9, S1.11–S1.13, S1.15, S1.16, S1.18, S1.accept, S2.1, S2.5, S2.8, S2.accept); `debug.md` § Verify decision ledger.
- Disposition: G1 accepted (ответ A); G2 accepted; G3 accepted; G4 accepted; G5 accepted; G6 accepted; G7 accepted; G8 accepted; G9 accepted; G10 accepted.
- Темы: G1, G2, G3, G4, G5, G6, G7, G8, G9, G10.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-22.md`
- Узлы: `proposal.md` What Changes п.4 и п.6, критерий 3; `design.md` § Decisions 1–3, § Behavior Contract, § Решения verify (зафиксировано), § Slices; spec сценарии «Пустой каталог оставляет вопрос о заявке», «Несколько доступных узлов называют один следующий», «Ручное исключение перекрывает расчёт по папкам», «Узел с тем же именем привязку не спрашивает», «Закрытие заявки вне карты серию не открывает» и правки существующих требований просмотра, создания и закрытия; задачи S1.3, S1.4, S1.8, S1.9, S1.11, S1.12, S1.13, S1.15, S1.16, S1.18, S1.accept, S2.1, S2.5, S2.8, S2.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend — 2026-12-22 создание

- Источник: `--from-verify` `reports/verification-2026-12-22-2.md`, ответ человека B.
- Что изменено: `proposal.md` (What Changes п.6, критерий 5); `design.md` (§2 Актуализация, Behavior Contract, зеркало решений verify, покрытие срезов); `specs/change-series-roadmap/spec.md`; `tasks.md` (S2.1, S2.2, S2.8, S2.accept); `debug.md` § Verify decision ledger.
- Disposition: G12 accepted (ответ B); G11 accepted; G13 accepted.
- Темы: G11, G12, G13.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-22-2.md`
- Узлы: `proposal.md` What Changes п.6, критерий 5; `design.md` § Decisions 2, § Behavior Contract, § Решения verify (зафиксировано), § Slices; spec сценарии «Пустой каталог создание про карту не спрашивает», «Несколько серий ищут имя до вопроса о карте», «Одинаковое имя в нескольких сериях пару не угадывает», «После согласия имя узла предлагают обновить» и правка требования создания; задачи S2.1, S2.2, S2.8, S2.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend — 2026-12-22 этап и закрытие

- Источник: `--from-verify` `reports/verification-2026-12-22-3.md`, ответы человека 1A и 2B.
- Что изменено: `proposal.md` (What Changes п.6, критерий 5); `design.md` (§2 Актуализация, Behavior Contract, зеркало решений verify, покрытие срезов); `specs/change-series-roadmap/spec.md`; `tasks.md` (S2.1, S2.2, S2.5, S2.8, S2.accept); `debug.md` § Verify decision ledger.
- Disposition: G15 accepted (ответ 1A); G16 accepted (ответ 2B); G14 accepted.
- Темы: G14, G15, G16.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-22-3.md`
- Узлы: `proposal.md` What Changes п.6, критерий 5; `design.md` § Decisions 2, § Behavior Contract, § Решения verify (зафиксировано), § Slices; spec сценарии «После выбора серии при совпадении имени карту не меняют», «Выбор этапа с другим именем пишет новый узел», «Закрытие при том же имени в нескольких сериях сначала называет серии» и правка требований создания и закрытия; задачи S2.1, S2.2, S2.5, S2.8, S2.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend Coherence Audit — 2026-12-22

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-22.md`
- Решение пользователя: accepted recommendations — записать ответ A и уточнения той же оси, срезы не делить, в новую заявку не выносить.

## Extend Coherence Audit — 2026-12-22 создание

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-22-2.md`
- Решение пользователя: accepted recommendations — записать ответ B и уточнения той же оси, срезы не делить, в новую заявку не выносить.

## Extend Coherence Audit — 2026-12-22 этап и закрытие

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-22-3.md`
- Решение пользователя: accepted recommendations — записать ответы 1A и 2B и уточнение той же оси, срезы не делить, в новую заявку не выносить.

## Extend — 2026-12-22 состав узла

- Источник: `--from-verify` `reports/verification-2026-12-22-4.md`, уточнение той же оси после просьбы выбрать рабочий не избыточный порядок. Журнал закрытых ответов не менялся.
- Что изменено: `proposal.md` (What Changes п.3 и п.6, критерии 2 и 5); `design.md` (§1 состав узла, §2 Актуализация, Behavior Contract, зеркало решений verify, покрытие срезов); `specs/change-series-roadmap/spec.md`; `tasks.md` (S1.9, S1.10, S1.18, S1.accept, S2.1, S2.2, S2.7, S2.8, S2.accept).
- Disposition: G17 accepted (новый узел со своим составом, без копии старого шага); G18 accepted (одно текущее имя — один узел серии).
- Темы: G17, G18.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-22-4.md`
- Узлы: `proposal.md` What Changes п.3 и п.6, критерии 2 и 5; `design.md` § Decisions 1–2, § Behavior Contract, § Решения verify (зафиксировано), § Slices; spec сценарии «В одной серии одно текущее имя принадлежит одному узлу», «Новый узел после этапа получает свой состав», «Занятое имя старому узлу не записывают» и правка требований узлов и создания; задачи S1.9, S1.10, S1.18, S1.accept, S2.1, S2.2, S2.7, S2.8, S2.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend — 2026-12-22 этап номером

- Источник: уточнение той же оси после `reports/design-challenge-2026-12-22-5.md`. Журнал закрытых ответов не менялся.
- Что изменено: `proposal.md` (What Changes п.3 и п.6, критерий 5); `design.md` (§2 Актуализация, Behavior Contract, покрытие срезов); `specs/change-series-roadmap/spec.md`; `tasks.md` (S2.1, S2.8, S2.accept).
- Disposition: G19 accepted (этап предлагают номером узла); G20 accepted (пустая серия после согласия пишет первый узел); G21 accepted (узел хранит этап).
- Темы: G19, G20, G21.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-22-5.md`
- Узлы: `proposal.md` What Changes п.3 и п.6, критерий 5; `design.md` § Decisions 2, § Behavior Contract, § Slices; spec сценарии «Этап предлагают номером узла», «Пустая серия после согласия пишет первый узел» и правка требования узлов и создания; задачи S2.1, S2.8, S2.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend Coherence Audit — 2026-12-22 состав узла

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-22-4.md`
- Решение пользователя: accepted recommendations — записать состав нового узла и одно имя в серии, срезы не делить, в новую заявку не выносить.

## Extend Coherence Audit — 2026-12-22 этап номером

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-22-5.md`
- Решение пользователя: accepted recommendations — записать этап у узла, предложение этапа номером и первый узел пустой серии, срезы не делить, в новую заявку не выносить.

## Slice Gate Decisions

### Slice S1 — Карта серии, план узлов и просмотр серии (2026-12-23)
Срез: S1 — Карта серии, план узлов и просмотр серии
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-23.md

### Slice S1 — Карта серии, план узлов и просмотр серии (2026-12-23)
Срез: S1 — Карта серии, план узлов и просмотр серии
Решение: отложено до финального теста
Обоснование: ответ 3 на сдаче среза; приёмка не отмечена.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-23.md

### Slice S2 — Создание и закрытие карту молча не меняют (2026-12-23)
Срез: S2 — Создание и закрытие карту молча не меняют
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S2.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-23.md

### Slice S1 — Карта серии, план узлов и просмотр серии (2026-12-23)
Срез: S1 — Карта серии, план узлов и просмотр серии
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-23-2.md

### Slice S1 — Карта серии, план узлов и просмотр серии (2026-12-23)
Срез: S1 — Карта серии, план узлов и просмотр серии
Решение: принят
Обоснование: ответ 1 на финальном тесте; замечаний нет.
Изменения tasks: S1.accept отмечен [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-23.md

### Slice S2 — Создание и закрытие карту молча не меняют (2026-12-23)
Срез: S2 — Создание и закрытие карту молча не меняют
Решение: принят
Обоснование: основной тест среза был на карточке финального теста; ответ 1 принимает его вместе со срезом S1.
Изменения tasks: S2.accept отмечен [x]
Связанный отчёт: reports/slice-acceptance-S2-2026-12-23.md

## Loop Detection — 2026-12-23

- Триггер: extend §5a Триггер 3
- Срез: S2
- AcceptLoop / PatchRounds: 1 / 5 (запасной порог acceptance_loop_max=3)
- TopicReopen: темы без номера G<N> и без EC-* ; тематический стоп не считался
- Отчёт редизайна: `reports/architecture-loop-redesign-2026-12-23.md`
- Рекомендация архитектора: продолжить патчи (дыры планирования S1, не пересборка S2)
- Решение пользователя: accepted — номер брифа 2 уже выбрал тот же результат: закрыть ссылку в паспорте, непустой этап и имя заявки вместо живого пути; бриф после исследования не переписывать; карту в целевом проекте этой допиской не чинить

## Extend Coherence Audit — 2026-12-23

- Триггер: semantic
- Drift-check из брифа: drift-warning
- Вердикт архитектора: drift-warning
- Отчёт: `reports/architecture-extend-coherence-2026-12-23.md`
- Решение пользователя: accepted recommendations — записать вариант 2 в ту же заявку и в открытый срез планирования серии, срезы не делить, в новую заявку не выносить, бриф после исследования не переписывать.

## Extend — 2026-12-23

- Источник: итог разбора в чате после живого прогона тестовой серии; файла `--from-report` нет. Ответ человека: вариант 2 брифа.
- Что изменено: `proposal.md` (What Changes п.1, п.3, п.5, Impact, критерии 1, 2 и 4); `design.md` (решения 1–2, Behavior Contract, Slices, покрытие сценариев, Risks); `specs/change-series-roadmap/spec.md`; `tasks.md` (новые S1.20–S1.24, шапка среза S1, S1.accept); `debug.md` § Loop Detection и § Extend Coherence Audit.
- Disposition: ссылка в паспорте при записи серии в уже настроенном проекте accepted; непустой этап у запланированного узла accepted; имя заявки в брифах и решениях серии accepted; обновление брифа после постановки rejected — бриф после исследования сам не переписывается.
- Темы: без номера G<N> и без EC-*; запасной счёт правок.
- Architect Gate: `reports/architecture-extend-coherence-2026-12-23.md`; петля: `reports/architecture-loop-redesign-2026-12-23.md`
- Узлы: `proposal.md` What Changes п.1, п.3, п.5, Impact, критерии 1, 2 и 4; `design.md` § Decisions 1–2, § Behavior Contract, § Slices, § Покрытие Scenarios, § Risks; spec требования «Карта серии хранится отдельно от заявок и паспорта», «Узлы карты меняются только после подтверждения», «Исследование узла читает сохранённый бриф» и сценарии «Запись серии в уже настроенном проекте дописывает ссылку в паспорт», «Без подтверждения ссылка в паспорте не появляется», «Повторный запуск без каталога паспорт ради ссылки не переписывает», «У запланированного узла этап не пустой», «Брифы и решения серии держат имя заявки», «Исследование узла бриф не переписывает»; задачи S1.20, S1.21, S1.22, S1.23, S1.24, шапка среза S1, S1.accept.
- Следующий шаг: полный `/opsx:verify series-roadmap-status`.

## Extend — 2026-12-23 место постановки

- Источник: internal repair-from-verify по `reports/design-challenge-2026-12-23.md`.
- Что изменено: уточнено место живой постановки после исследования узла. Бриф по-прежнему сам не переписывается. Разбор каталог заявки не создаёт. Живая постановка сначала появляется в чате. Папка заявки появляется только после команды создания заявки.
- Disposition: G22 accepted — уточнение текста без смены выбранного пути и без смены закрытых решений.
- Темы: G22
- Architect Gate: не требовался
- Узлы: `proposal.md` What Changes п.5, критерий 4; `design.md` § Decisions 2 «Исследование узла», § Behavior Contract; spec требование «Исследование узла читает сохранённый бриф» и сценарий «Исследование узла бриф не переписывает»; задачи S1.23, S1.24, опциональный буллет S1.accept.
- Следующий шаг: полный повтор `/opsx:verify series-roadmap-status`.
