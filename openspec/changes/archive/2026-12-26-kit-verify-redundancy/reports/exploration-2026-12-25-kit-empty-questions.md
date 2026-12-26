# Exploration: пустые вопросы после проверки плана

## Вводные

- Вопрос исследования: где правила кита заставляют спрашивать человека, хотя план нужно только дописать текстом.
- Исходный запрос: после проверки `kit-skill-collapse` кит задал вопросы, на которые нечего отвечать; если план надо скорректировать, корректировать самому.
- Симптом: проверка остановилась после двух автодописок и попросила человека описать, как поступить, хотя остались текстовые уточнения внутри уже выбранного подхода.
- Объекты: `.cursor/skills/openspec-verify-change/SKILL.md`, `.cursor/rules/verify-user-communication.mdc`, шаблон чата проверки, навык дописки.

## Свод

Правила kit после двух автопочинок требуют спросить человека «опишите в чате или extend», даже если остались только текстовые пробелы внутри уже выбранного подхода. Repair-класс в первых двух попытках чинится сам; третью автопочинку останавливает жёсткий лимит max 2 attempts.

## 1. Правила, которые заставляют спрашивать после ремонта

1. `verify-user-communication.mdc:22` — «не удалось автоматически дописать за 2 итерации» (terminal fail repair).
2. `verify-user-communication.mdc:37` — «опишите в чате, как поступить» **или** `/opsx:extend <name>`.
3. `openspec-verify-change/SKILL.md:582` — «Repair всё ещё нужен после attempt 2 → terminal… **Не** молчать и **не** ping-pong extend→verify в чате.»
4. `chat-summary.md:122-131` — вариант 4: «не удалось автоматически дописать постановку за 2 итерации» + «опишите в чате, как поступить, или `/opsx:extend`».
5. `verdict-card.md:41-47` — «Только когда Repair Loop исчерпан (2 attempts) и repair-блокеры остались» + «чат или `/opsx:extend`».
6. `openspec-verify-change/SKILL.md:543` — «при terminal fail — чат или `/opsx:extend <name>`».
7. Классификатор decision vs repair: `verify-user-communication.mdc:16-17`; `opsx-output-style.md:179-182`; `SKILL.md:568-570`. Decision → 3a-decision, **END TURN**, «Repair не запускать без ответа пользователя».
8. После decision: `extend/SKILL.md:19,24,71` — user-extend `--from-verify` снова «Подтвердить?».
9. `verify-user-communication.mdc:78` — тест понятности: «без открытия файла (**кроме terminal fail**)».

## 2. Repair-класс чинится без вопроса

1. `SKILL.md:19` — «Verify чинит repair-класс сам… без user-facing extend и без «Подтвердить?»».
2. `verify-user-communication.mdc:17` — «Verify **чинит сам**… **без** user-facing extend, **без** «Подтвердить?», **0** промежуточных сообщений».
3. `opsx-output-style.md:52,179` — «оркестратор **сам** делает repair»; перечень: orphan/drift/metadata, `implementation_invariant`, slice-acceptance, `user-task-contract-violation`.
4. `extend/SKILL.md:20-22` — repair-from-verify: «без «Подтвердить?»; **0** строк в чат».
5. `SKILL.md:429,577-580` — gap без смены closed axis → Repair Loop; `repair_attempt < 2` → `apply_repairs_from_report()`, re-verify, без чата.
6. `SKILL.md:248` — Layer 1: «Никаких вопросов пользователю.»
7. `sdd-workflow.mdc:13,39` — «internal Repair Loop (max 2) для repair-класса без чата».

## 3. Спрашивают, даже если ответ почти не меняет исход

1. `SKILL.md:302` — «Прямое указание и принятая ось без парной записи заказчика остаются вопросом, даже если те же слова уже стоят в плане.»
2. `SKILL.md:239` — «Сам вопрос остаётся» («оставить текст или переписать срез»), даже после переписывания слов.
3. `chat-summary.md:93` и `decision-block.md:48` — «Вопрос не пропускается» (переписывают формулировку, вопрос оставляют).
4. `SKILL.md:633` — «Вопрос не пропускается»; открытое опровержение повторяется, пока нет ответа.
5. `SKILL.md:226` — шаг 4c: вопрос «меняет ли правка обещание», даже если граница только не легла на узел.
6. `extend/SKILL.md:19,24` — после уже данного A/B снова бриф + «Подтвердить?».
7. `opsx-output-style.md:180` — Decision включает широкий «FAIL, требующий продуктового выбора A/B» без порога «меняет ли исход».

Контрправило (не всегда действует): `decision-block.md:140` — «Если оба ответа оставляют тот же видимый результат, отдельный вопрос не задаётся».

## 4. Что останавливает третью автопочинку

1. `SKILL.md:555` — заголовок «Repair Loop (internal, max 2 attempts)».
2. `SKILL.md:577` — ремонт только при `repair_attempt < 2`.
3. `SKILL.md:582` + `chat-summary.md:122` + `verdict-card.md:41` — после attempt 2 остаток repair → terminal, не attempt 3.
4. `extend/SKILL.md:20` — тихий repair-from-verify только из внутреннего Repair Loop; после terminal fail путь — user-extend с брифом.
5. `SKILL.md:670` — verify «Не правит scope… только Layer 1… и internal Repair Loop»; после исчерпания лимита оркестратор не дописывает план сам.

## 5. Конфликты «исправь сам» vs «спроси»

1. `SKILL.md:19` / `verify-user-communication.mdc:17` vs `:37` / `SKILL.md:582`: repair чинится молча, но после 2 попыток тот же класс становится вопросом человеку.
2. `decision-block.md:140` (не спрашивать, если результат тот же) vs `chat-summary.md:93` / `SKILL.md:633` («Вопрос не пропускается»).
3. `SKILL.md:102` «Verify не правит scope» vs Repair Loop, который как раз правит design/tasks.
4. `SKILL.md:353` (петля: карточка + `/opsx:extend --from-architecture`) vs шаг 4b `:239` (единственный вопрос «оставить текст или переписать срез») vs Chat Surface `:112` (флаги `--from-*` в чат нельзя).
5. `opsx-output-style.md:681` — «автозапуском extend без вопроса» vs terminal fail, который как раз спрашивает.
6. `chat-output-budget-full.mdc:114-118` (человек должен понять задачу без файла) vs `verify-user-communication.mdc:78` (terminal fail освобождён от этого теста).
7. `extend/SKILL.md:24` «Подтвердить?» после decision vs `opsx-output-style.md:125` «повтор уже отвеченного выбора» — anti-pattern.

## 6. Продуктовый выбор vs учёт процесса

**Продукт (выбор подхода):** A/B после classifier (`SKILL.md:570`); Why ↔ plan; `scope-violation`; `supersedes`; внешний контракт заказчика (`SKILL.md:276,294-298`); срез с разным результатом/моментом приёмки (`SKILL.md:574`); 4c «меняет ли правка обещание» (`SKILL.md:226`).

**Процесс (учёт, не смена подхода):** terminal fail «опишите / extend» (`chat-summary.md:131`); «оставить текст или переписать срез» (`SKILL.md:239`); «Подтвердить?» после уже данного ответа (`extend/SKILL.md:19,24`); `external-contract-unregistered` / `unclassified-axis` (`SKILL.md:295-296`); уточнение «какой срез» (`verify-user-communication.mdc:33`); Layer 5 «повторить или продолжить без отчёта» (`SKILL.md:471`).

## Сверка оркестратора

- `SKILL.md:577-582` совпадает: ремонт только при `repair_attempt < 2`; после attempt 2 — terminal.
- `verify-user-communication.mdc:37` совпадает: terminal fail → чат или extend.
- `decision-block.md:140` совпадает: вопрос не задаётся, если оба ответа оставляют тот же видимый результат.
