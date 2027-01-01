# Architecture Decision Records

| ADR | Название | Статус | Дата | Область |
|-----|----------|--------|------|---------|
| [ADR-0001](ADR-0001-chat-facing-vs-agent-facing.md) | Граница chat-facing vs agent-facing и язык Mode Gate | Load-Bearing | 2026-08-01 | kit / chat surface |
| [ADR-0002](ADR-0002-explain-scope-handoff-from-review-apply.md) | Handoff охвата в `/opsx:explain` после review/apply | Accepted | 2026-08-09 | kit / explain · review · apply |
| [ADR-0003](ADR-0003-review-quality-disposition.md) | Ортогональный QualityFlag / Disposition в code-review | Accepted | 2026-08-10 | kit / code-review |
| [ADR-0004](ADR-0004-session-api-mode.md) | Сессионный режим с API / без API по ключу в чате | Load-Bearing | 2026-08-18 | kit / выбор моделей субагентов |
| [ADR-0005](ADR-0005-noapi-visibility-canon-same-turn.md) | Видимость режима без API — канон в том же ходе | Accepted | 2026-08-20 | kit / chat surface · выбор моделей |
| [ADR-0006](ADR-0006-opsx-progress-russian.md) | Язык команд /opsx:* — русский, профиль не сильнее бюджета | Accepted | 2026-08-20 | kit / chat surface |
| [ADR-0007](ADR-0007-author-marker-only-if-bsl.md) | Вопрос маркера автора только если будет BSL | Accepted | 2026-08-20 | kit / metadata gate |
| [ADR-0008](ADR-0008-scenario-map-native-parent-registration.md) | Карта сценария — нативная регистрация панели родителем | Superseded by ADR-0010 | 2026-08-28 | kit / scenario map canvas |
| [ADR-0009](ADR-0009-scenario-map-main-view-answers-header.md) | Главный вид карты сценария отвечает на вопрос шапки | Superseded by ADR-0010 | 2026-08-30 | kit / scenario map canvas |
| [ADR-0010](ADR-0010-visual-explanation-panel.md) | Визуальное объяснение текущего ответа на панели рядом с чатом | Load-Bearing | 2026-08-31 | kit / visual explanation |
| [ADR-0011](ADR-0011-architect-step-model-table.md) | Исключения модели архитектора живут в одной таблице шагов | Accepted | 2026-09-23 | kit / выбор моделей субагентов |
| [ADR-0012](ADR-0012-verify-by-delta-and-external-contract.md) | Проверка по дельте и внешний контракт | Accepted | 2026-09-30 | kit / проверка постановки |
| [ADR-0013](ADR-0013-verify-does-not-restart-closed-topics.md) | Повторная проверка не переоткрывает закрытое | Accepted | 2026-09-30 | kit / проверка постановки |
| [ADR-0014](ADR-0014-light-route-value-and-archive.md) | Лёгкий маршрут замены значения и архива | Accepted | 2026-09-30 | kit / проверка постановки |
| [ADR-0015](ADR-0015-proposal-result-paragraph.md) | Абзац «Результат» пишется при создании и сверяется при закрытии | Accepted | 2026-10-05 | kit / описание задачи |
| [ADR-0016](ADR-0016-named-confirm-counts-as-postanovka.md) | Подтверждение на создании с именем считается постановкой | Load-Bearing | 2026-11-10 | kit / создание заявки |
| [ADR-0017](ADR-0017-create-command-only-beside-block.md) | Команда новой заявки из исследования только рядом с блоком | Load-Bearing | 2026-11-10 | kit / финал разбора |
| [ADR-0018](ADR-0018-module-only-sign-not-own-decision.md) | Признак «только модуль» не берётся из решения того же хода | Load-Bearing | 2026-11-10 | kit / режим формы |
| [ADR-0019](ADR-0019-one-line-change-mark-is-a-tail.md) | Одна оставшаяся строка помечается одним хвостом | Load-Bearing | 2026-11-10 | kit / пометка изменения |
| [ADR-0020](ADR-0020-recheck-only-on-commitment-node-change.md) | Повторная проверка только при смене узла обязательства | Load-Bearing | 2026-12-05 | kit / проверка постановки |
| [ADR-0021](ADR-0021-transfer-summary-from-map-at-handoff.md) | Сводка переноса собирается из карты и показывается только когда заявку переносят | Load-Bearing | 2026-12-07 | kit / сдача заявки |
| [ADR-0022](ADR-0022-rerun-prints-the-same-handoff-card.md) | Повторный запуск приёмки показывает ту же карточку | Load-Bearing | 2026-12-07 | kit / сдача заявки |
| [ADR-0023](ADR-0023-slice-plan-accepted-without-a-question.md) | При создании заявки нарезка принимается без вопроса | Load-Bearing | 2026-12-07 | kit / создание заявки |
| [ADR-0024](ADR-0024-repair-same-result-is-a-depth-row.md) | Починка прежнего результата идёт строкой той же таблицы | Load-Bearing | 2026-12-07 | kit / проверка постановки |
| [ADR-0025](ADR-0025-multi-slice-check-on-opus.md) | Проверка нескольких срезов идёт средним хвостом Opus 5 | Load-Bearing | 2026-12-07 | kit / выбор моделей субагентов |
| [ADR-0026](ADR-0026-handoff-holds-opening-analysis.md) | На приёмке ответ держит разбор со старта | Load-Bearing | 2026-12-10 | kit / сдача заявки |
| [ADR-0027](ADR-0027-compared-method-end-carries-no-tail.md) | Строка конца сравниваемого метода не несёт хвост | Load-Bearing | 2026-12-17 | kit / пометка изменения |
| [ADR-0028](ADR-0028-bare-intercept-does-not-raise-effort.md) | Голый перехват не включает старшее усилие | Load-Bearing | 2026-12-17 | kit / выбор моделей субагентов |
| [ADR-0029](ADR-0029-recorded-equality-is-not-judged-twice.md) | Записанное равенство сравниваемого текста не судится второй раз | Load-Bearing | 2026-12-17 | kit / сверка расширения |
| [ADR-0030](ADR-0030-user-words-change-recorded-delivery.md) | Записанную поставку формы меняют только слова пользователя на выполнении | Load-Bearing | 2026-12-20 | kit / режим формы |
| [ADR-0031](ADR-0031-live-ui-file-edited-no-wider-than-request.md) | Живой файл формы, макета и схемы компоновки правится не шире просьбы | Load-Bearing | 2026-12-20 | kit / режим формы |
| [ADR-0032](ADR-0032-layout-steps-on-chat-close-checks-medium.md) | Раскладка срезов и задач идёт на модели чата, проверки дописки и закрытия — на среднем усилии | Load-Bearing | 2026-12-20 | kit / выбор моделей субагентов |
| [ADR-0033](ADR-0033-series-map-lives-outside-changes.md) | Карта серии хранится отдельно от заявок и паспорта | Accepted | 2026-12-23 | kit / карта серии заявок |
| [ADR-0034](ADR-0034-node-status-derived-from-folders.md) | Статус узла выводится из папок, а не из галочек карты | Accepted | 2026-12-23 | kit / карта серии заявок |
| [ADR-0035](ADR-0035-dependencies-keep-node-number.md) | Зависимости серии держатся на номере узла, а не на имени папки | Accepted | 2026-12-23 | kit / карта серии заявок |
| [ADR-0036](ADR-0036-next-step-reads-saved-brief.md) | Следующее исследование шага читает сохранённый бриф узла | Accepted | 2026-12-23 | kit / карта серии заявок |
| [ADR-0037](ADR-0037-series-map-changes-only-after-confirm.md) | Карта серии меняется только после явного подтверждения | Accepted | 2026-12-23 | kit / карта серии заявок |
| [ADR-0038](ADR-0038-series-node-check-blocks-early-start.md) | Проверка шага серии запрещает старт, пока шаг нельзя начинать | Accepted | 2026-12-23 | kit / проверка постановки, карта серии заявок |
| [ADR-0039](ADR-0039-series-fingerprint-only-on-direct-check.md) | Смену серии видит только прямая проверка, карта не входит в обязательство заявки | Accepted | 2026-12-23 | kit / проверка постановки, карта серии заявок |
| [ADR-0040](ADR-0040-close-writes-folder-status-snapshot.md) | Закрытие записывает в очередь снимок состояния шагов по папкам | Load-Bearing | 2026-12-24 | kit / карта серии заявок |
| [ADR-0041](ADR-0041-close-saves-undisputed-facts-without-question.md) | Закрытие сохраняет бесспорные факты без вопроса, спорные не пишет | Load-Bearing | 2026-12-24 | kit / база знаний |
| [ADR-0042](ADR-0042-no-report-reminds-once-per-dialog.md) | Без отчёта проверку сами не запускают, а напоминают один раз за диалог | Load-Bearing | 2026-12-25 | kit / проверка постановки, старт разработки |
| [ADR-0043](ADR-0043-archive-without-check-asks-and-records-refusal.md) | Закрытие без единой проверки спрашивает подтверждение и записывает отказ | Load-Bearing | 2026-12-25 | kit / закрытие заявки |
| [ADR-0044](ADR-0044-same-topic-clarification-stays-short.md) | Уточнение названной темы при прежнем правиле проверяется коротко | Load-Bearing | 2026-12-25 | kit / проверка постановки |
| [ADR-0045](ADR-0045-auto-repair-rechecks-changed-nodes.md) | Автоматическая дописка смотрит изменённые узлы | Load-Bearing | 2026-12-25 | kit / проверка постановки |
| [ADR-0046](ADR-0046-verify-closes-its-own-list.md) | Проверка сама закрывает список пунктов | Load-Bearing | 2026-12-26 | kit / проверка постановки |
| [ADR-0047](ADR-0047-ask-only-when-the-result-changes.md) | Вопрос человеку только если меняется результат | Load-Bearing | 2026-12-26 | kit / проверка постановки |
| [ADR-0048](ADR-0048-one-script-counts-plan-sums.md) | Суммы плана считает один скрипт | Load-Bearing | 2026-12-26 | kit / проверка постановки |
| [ADR-0049](ADR-0049-template-branch-law-is-distribution-spec.md) | Закон состава ветки шаблона — спецификация поставки | Load-Bearing | 2026-12-26 | kit / поставка |
| [ADR-0050](ADR-0050-missing-project-card-one-bypass.md) | Кит без карточки проекта читается одним обходом | Load-Bearing | 2026-12-26 | kit / карточка проекта |
| [ADR-0051](ADR-0051-empty-knowledge-base-is-empty-list.md) | Пустая база знаний читается как пустой список | Load-Bearing | 2026-12-26 | kit / база знаний |
| [ADR-0052](ADR-0052-one-delivery-glossary.md) | Словарь терминов поставки один | Load-Bearing | 2026-12-26 | kit / словарь поставки |
| [ADR-0053](ADR-0053-series-finished-only-when-every-step-is-terminal.md) | Серия закончена только когда каждый шаг в конечном состоянии | Accepted | 2026-12-26 | kit / карта серии заявок |
| [ADR-0054](ADR-0054-explicit-request-opens-only-named-narrow-gates.md) | Явная просьба открывает только названные узкие калитки | Accepted | 2026-12-28 | kit / запись выгрузки |
| [ADR-0055](ADR-0055-quality-gate-before-final-slice.md) | Ворота качества перед карточкой финального теста | Load-Bearing | 2027-01-01 | kit / реализация · ревью · сдача среза |
| [ADR-0056](ADR-0056-shrink-protocol-in-place.md) | Протокол команды ужимается на месте | Load-Bearing | 2027-01-01 | kit / чтение протокола команды |
