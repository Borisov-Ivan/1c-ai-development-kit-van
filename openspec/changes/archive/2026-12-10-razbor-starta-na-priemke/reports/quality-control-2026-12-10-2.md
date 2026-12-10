# Quality Control — razbor-starta-na-priemke

Дата: 2026-12-10. Прогон: первый (cache miss). Источник: текущие `tasks.md`, `design.md`, `proposal.md`, `specs/acceptance-holds-opening-analysis/spec.md`. Файл `reports/quality-control-2026-12-10.md` не использовался и не перезаписывался.

## Scope

- changed_slices: S1 (единственный срез; `changed_slices: all`).
- linked_scenarios: Промежуточная сдача; Финальный тест; Разбора в заявке нет; Замечание, которое разбор уже решил; Замечания в разборе не было; Замечание не про цифры; Принято без нового замечания; Повтор без нового текста.
- deterministic_results: кэша нет; покрытие и граф пересчитаны по текущему тексту.
- affected_contract_ids: none.
- reused_checks: none. Новый разбор всего текущего плана. Повторных вердиктов нет.

Режим: slice (`# Срез S1`). Маркера `<!-- phase-gate` нет.

Состояние репозитория: задачи правят инструкции комплекта. Объектов метаданных в срезе нет. Файлы не пустые (чтение начала + объём):

| Файл | Строк |
|---|---|
| `.cursor/skills/openspec-apply-change/SKILL.md` | 663 |
| `.cursor/docs/opsx-output-style.md` | 806 |
| `.cursor/skills/openspec-explore/SKILL.md` | 369 |
| `.cursor/rules/vertical-slices.mdc` | 423 |
| `.cursor/rules/chat-output-budget-full.mdc` | 216 |

Ручная конфигурация: маркеров нет. Механические дыры чекбоксов, маркера конца среза, пустых буллетов и незакрытых ограждений: нет. Строки `S1.1`–`S1.18` не содержат тестовой ИБ, стенда, runtime-verify, спайка, консоли, отладчика, эмуляции вызова, вызова API и цепочек «после verify / после стенда». Семантика тех же строк проверена отдельно (критерий 11).

### Verdict

`OK`

### Slice Summary

| Slice | Scenario | Tasks | Acceptance | Dependencies | Gate |
|---|---|---|---|---|---|
| S1 Сверка на приёмке | На сдаче замечание из записанного разбора получает ответ до карты; замечание вне разбора называют новым | S1.1–S1.18 | S1.accept (1 Primary + 5 optional; сценарии 8/8) | нет | `<!-- slice-gate -->` есть, сразу после приёмки |

Один срез при 18 рабочих задачах согласован с порогом полного плана: второго самостоятельного исхода, который можно принять отдельно, нет. Восемь сценариев — грани одной сдачи; блокирует приёмку один Primary.

### Scenario Coverage

| Scenario | Covered by | Status |
|---|---|---|
| Промежуточная сдача | S1.accept optional; S1.2, S1.3 | covered |
| Финальный тест | S1.accept optional; S1.2 | covered |
| Разбора в заявке нет | S1.accept optional; S1.1 | covered |
| Замечание, которое разбор уже решил | Primary (замечание из записанного разбора разобрано до карты); S1.7 | covered |
| Замечания в разборе не было | Primary (второе названо новым, не «не этот срез»); S1.7, S1.12 | covered |
| Замечание не про цифры | Primary («предмет любой, не только цифры»); S1.7 | covered |
| Принято без нового замечания | S1.accept optional; S1.7 | covered |
| Повтор без нового текста | S1.accept optional; S1.17 | covered |

Имена в ёлочках у пяти optional-буллетов совпадают с `#### Scenario:` буквально. Чужих сценариев в приёмке нет. Отдельной задачи «верифицировать по коду» нет: все восемь сценариев наблюдаемы в тексте сдачи и закрыты Primary или optional-буллетом; упоминание в `S1.<M>` дополнительно фиксирует, куда писать правило.

### Dependency Graph

Срез: `S1` → нет. Соседнего среза нет. Циклов и приёмки, которая ждёт более поздний срез, нет.

Задачи (рёбра только назад):

```mermaid
flowchart TD
  S1.1 --> S1.3
  S1.2 --> S1.3
  S1.2 --> S1.4
  S1.2 --> S1.6
  S1.5 --> S1.6
  S1.5 --> S1.14
  S1.3 --> S1.7
  S1.7 --> S1.8
  S1.8 --> S1.9
  S1.9 --> S1.10
  S1.10 --> S1.17
  S1.17 --> S1.18
  S1.4 --> S1.11
  S1.7 --> S1.11
  S1.11 --> S1.12
  S1.12 --> S1.13
  S1.7 --> S1.16
  S1.6 --> S1.15
  S1.14 --> S1.15
```

Правки одного файла выстроены в цепочку: скилл сдачи `S1.1 → S1.3 → S1.7 → S1.8 → S1.9 → S1.10 → S1.17 → S1.18`; стиль `S1.2 → S1.6 → S1.15`; правило срезов `S1.4 → S1.11 → S1.12 → S1.13`; бюджет `S1.5 → S1.14`. Необъявленной пары на одном файле нет.

Входы из design «Где стоит одна и та же фраза» закрыты задачами этого среза: состав карточки (S1.2–S1.4), ветка замечания (S1.7), дописка (S1.8), «почему так» / «чинить нечего» (S1.9), размещение заплатки (S1.10–S1.11), чужой срез и «это не меняем» (S1.12), потолок строк (S1.5–S1.6), граница «что не меняется» (S1.14–S1.15), слот «Дальше» (S1.16), карточка пакета (S1.13), приглашение разбора кода (S1.18). Источник сверки — S1.1. Повтор карточки — S1.17.

### Criteria

| # | Критерий | Результат |
|---|---|---|
| 1 | Scenario Coverage | pass — 8/8 |
| 2 | Slice Independence | pass — один срез, зависимостей вперёд нет |
| 3 | Slice Completeness | pass — пять файлов scope из proposal есть в задачах; слои метаданных, формы и BSL этому срезу не нужны |
| 4 | Slice Dependency Graph | pass — `Зависимости: нет` совпадает с планом; циклов нет |
| 5 | Slice Gate Integrity | pass — ровно один `S1.accept` и один `<!-- slice-gate -->` |
| 5b | Acceptance Checklist | pass — `**Primary acceptance:**` и `**Primary (обязательно):**` есть и совпадают; чеклист не пуст |
| 6 | Rework Risk | pass — предыдущего непринятого среза нет, сценарий не повторён во втором срезе |
| 7 | Task Readability | pass — у S1.1–S1.18 глагол «Дописать», путь файла и зачем; короче 8 слов и голых идентификаторов нет. `S1.accept` называет результат сдачи. Строка «Сделано, когда» у S1.1 — якорь в буллете скилла сдачи и случай «разбора нет», не заголовок задачи |
| 8 | Slice Verticality | pass — единственный mandatory Primary: на открытой сдаче два замечания, в ответе видны разбор до карты и слово «новое» |
| 8b | Self-Achievable Acceptance | pass — этот ответ собирают S1.1–S1.18; второго среза с тем же путём нет |
| 9 | Foundation slice with gate | pass — условия не собраны: нет S2 |
| 10 | Acceptance Simplicity | pass — обязательный black-box путь один. Два замечания и оговорка «предмет любой» — один прогон Primary, не второй обязательный буллет. Остальные пять путей помечены «опционально» |
| 11 | User Task Contract | pass — рабочие задачи пишет агент в файлы инструкций. «Сделано, когда» проверяется чтением этих файлов. Обязанность пользователя на сдаче стоит в `S1.accept`, не в `S1.<M>` |

### Alerts

Алертов нет. `CRITICAL` / `WARNING` / `SUGGESTION` не эмитируются.

Не эмитировались снятые алерты (`missing-phase-gate`, `phase-violation`, `phase-gate-blocked`, `acceptance-scenario-duplication`, `acceptance-overload`) и не эмитировались `primary-acceptance-missing`, `accept-checklist-empty`, `accept-bullets-missing-scenario`, `accept-bullet-foreign-scenario`, `slice-not-vertical`, `slice-accept-not-self-achievable`, `slice-foundation-with-gate`, `acceptance-simplicity-overload`, `user-task-contract-violation`, `legacy-acceptance-format`, `deprecated-phase-gate`, `no-slices`, `task-opaque-title`, `task-too-short`, `task-opaque-acceptance`.

### Recommendations

Автоисправление не требуется. Развилка не требуется. Блок Remediation не нужен.
