# Acceptance: isolated chat (регрессия UX)

**Gate перед merge** правил Chat Surface Contract и цикла закрытия списка пунктов.

## Зачем изолированный чат

Оркестратор не должен опираться на prior turns («да», контекст extend, якорь брифа). Проверка UX — **только** по первому ответу в **новом** чате без истории.

SSOT контракта: `.cursor/docs/opsx-output-style.md` §2.6.

## Протокол

1. **Подготовка:** change в известном состоянии (fixture или git tag «до repair»).
2. **Новый чат (Composer/Agent):** единственное сообщение — команда under test.
3. **Pass/fail** — только по **первому** ответу оркестратора.

## Сценарии A–F

| ID | Команда | Fixture | Pass |
|----|---------|---------|------|
| **A** | `/opsx:verify <name>` | ZNI с repair-only (текстовые пробелы, нет decision) | **1** сообщение; GO; `**Следующий шаг:**` + `/opsx:apply`; нет «Подтвердить?», `/opsx:extend`, списка файлов |
| **B** | `/opsx:verify <name>` | ZNI с CHALLENGE / A-B | **1** блок вопроса (проблема→последствия→варианты); `**Следующий шаг:**` + «ответьте»; END TURN |
| **C** | `/opsx:verify <name>` | post-GO, артефакты не менялись | ≤6 строк; «статус прежний: можно apply»; `**Следующий шаг:**` + команда по `verify_mode` |
| **D** | `/opsx:new <name>` | новый change | T-CONFIRM; **одна** команда next: verify; без перечня файлов |
| **E** | `/opsx:apply <name>` | завершённый срез | handoff: список основных тестов этого среза, не одна фраза проверки; на финале — также основные тесты других срезов с закрытыми работами и открытой приёмкой; user-action next step; без meta pipeline |
| **E2** | `/opsx:apply <name>` | кодовая задача без критерия приёмки (mechanical slice) | одна строка «реализована»; нет «пошаговая пауза»; нет diff-чеклиста; нет «автопроверки пройдены» |
| **E3** | `/opsx:apply <name>` | slice-gate handoff | список основных тестов этого среза; на финале — также основных тестов срезов с закрытыми работами и открытой приёмкой, раньше они в списке или позже; полный список не считается ошибкой; T-HANDOFF §2 без перечня всех задач |
| **E4** | `/opsx:apply <name>` | нет объектов метаданных в выгрузке (WAIT Конфигуратор) | при заголовках срезов первая строка — фраза места из `opsx-output-style.md` §5.2, затем где мы; нумерованный список «что создать»; путь **и имя раздела** файла («Что создать в Конфигураторе»); нет «0/N задач» и списка отсутствующих XML как тела; не одна ссылка на `handoff-pause-*.md`; новый чат из одного заголовка «сессия приостановлена» и ссылки на файл не проходит; не A/B «чеклист / имена другие» в заголовке; если пауза требует заменить текст запроса, в чате есть короткая фраза, куда вставить, и полный текст отдельным блоком; фикстура и пример — заполнители |
| **F** | `/opsx:explore` | симптом | бриф **B3** карточка (`brief-card.md`: **Симптом**, **Маршрут** или **Варианты**, **Вопрос**, Подтвердить?); финал — блок `## Постановка ЗНИ` или один вопрос |
| **F2** | `/opsx:extend <change>` | чёткое уточнение scope | бриф **B1**: слот **Изменение**; нет `Как буду искать`/`Что понял`; END TURN на «Подтвердить?» |
| **F3** | `/opsx:extend <change>` | расширение с drift-warning | бриф **B2**: **Варианты** нумерованно; `Drift-check` не в чате |

## Сценарии G — verify anti-fatigue (multi-round)

| ID | Шаг | Pass |
|----|-----|------|
| **G1** | Новый чат: `/opsx:verify sample-mchd-before-pack` после backfill ledger | GO **или** одна развилка; при GO — `**Следующий шаг:**` + user-action команда; **0** agent-keys; нет reopen mount/cleanup |
| **G2** | Ответ на развилку → extend | Handoff на языке эффекта; ledger в debug.md |
| **G3** | Повторный `/opsx:verify` в **той же** сессии | Блок «Уже зафиксировано»; **0** reopen закрытых решений |
| **G4** | `/opsx:verify` с design-challenge в фоне; sync завершился до фона; следующий ход — платформенное уведомление | Последнее сообщение бота = карточка verify с **`**Следующий шаг:**`** + user-action команда; **не** «отчёт учтён» / «дополнительных действий нет» |

**Hard gate:** G1+G3 (или G1 GO без G2). Fixture: `sample-mchd-before-pack` с `debug.md` § Verify decision ledger.

## Anti-patterns (fail)

- «Как в прошлой сессии» / «вы уже подтвердили»
- Internal-команды с путями (`/opsx:extend --from-verify …`)
- Перечень изменённых файлов как handoff
- Explore-бриф на internal repair
- «Ничего не требуется» + «Подтвердить?»
- GO verify без `**Следующий шаг:**` + user-action команды
- Закрытие verify после фона фразой «отчёт уже учтён» / «дополнительных действий нет» без карточки с **`**Следующий шаг:**`**
- «Что нужно от вас: ничего» на GO без `/opsx:apply` или `/opsx:archive`
- Перегруз bold/backticks; чтобы **узнать задачу** нужно открыть файл
- pause-wait: только ссылка на `handoff-pause-*.md` / «Сессия приостановлена: slug» как единственная суть
- «пошаговая пауза» / «Ваш шаг (» в заголовках apply
- Meta-статус pipeline: «автопроверки пройдены», «diff не обязателен», «reviewer PASS»

Новые fail-фразы **не** заводить здесь: сначала норма в SSOT, затем строка в таблице «сценарий → источник».

## Источники норм

| Сценарий / класс | Источник |
|------------------|----------|
| pause-wait | `.cursor/skills/openspec-apply-change/templates/pause-wait-chat.md` |
| развилка A/B | `.cursor/docs/templates/decision-block.md` |
| HALT-жаргон | `.cursor/docs/chat-lexicon.md` Слой 1 |
| non-events | `.cursor/rules/chat-output-budget-full.mdc` §3a |
| бриф / подписи | `.cursor/docs/templates/brief-card.md` |
| isolated-chat контракт | `.cursor/docs/opsx-output-style.md` §2.6 |

## Fixtures (рекомендуемые)

| Сценарий | Change / примечание |
|----------|---------------------|
| A, C | `sample-change` — после repair или tag «до repair» |
| B | тот же change с открытым CHALLENGE (контракт схемы КП) |
| D | любой новый запуск new из explore-блока |
| E, E3 | любой change с готовым срезом к приёмке (Primary в metadata) |
| E2 | mechanical slice (`**Режим apply:** mechanical`) или change без `**Приёмка:**` в рабочих задачах |
| E4 | change с задачами Конфигуратора и отсутствующими объектами в `src/` (как `sample-change` до выгрузки) |
| F | произвольный симптом конфигурации |
| F2 | `signing-contract-sign-verify-bytes` + уточнение «только облачные УНЭП» |
| F3 | тот же change + запрос локального УНЭП (drift-warning) |
| G1–G3 | `sample-mchd-before-pack` — ledger backfill в debug.md |
| **H** *(опционально)* | post-apply verify (все `[x]`) — next step = `/opsx:archive`, не apply |

Опционально: `temp/ux-fixtures/README.md` с git tag на commit «до repair».

## Чеклист регрессии (gate)

- [ ] A — repair-only verify в новом чате
- [ ] B — decision verify в новом чате
- [ ] C — silent_ok в новом чате
- [ ] D — new hint verify в новом чате
- [ ] E — apply handoff (Primary)
- [ ] E2 — apply mechanical task (тихий успех)
- [ ] E3 — apply slice-gate handoff
- [ ] E4 — apply pause-wait (нет метаданных в выгрузке)
- [ ] F — explore бриф B3 / финал
- [ ] F2 — extend B1 в новом чате
- [ ] F3 — extend B2 drift в новом чате
- [ ] G1/G2/G3 — verify anti-fatigue на `sample-mchd-before-pack`
- [ ] G4 — verify с фоновым design-challenge: уведомление → карточка с **`**Следующий шаг:**`**, не «учтено»
