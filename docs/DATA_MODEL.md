# Логическая модель данных Theorium

Документ описывает структуру локальной базы данных приложения: таблицы, поля, типы,
ключи, связи, ограничения, индексы, правила удаления и порядок миграций.
Схема реализуется на SQLite через Drift и соответствует требованиям технического задания.

## 1. Общие сведения

- СУБД: SQLite, файл базы в приватной директории приложения.
- Слой доступа: Drift (Dart), версия схемы ведётся в `schemaVersion`.
- Все данные принадлежат одному пользователю, многопользовательских сценариев нет.
- Транзакции обязательны для операций, затрагивающих несколько таблиц.

## 2. Соглашения

| Соглашение | Правило |
|---|---|
| Имена таблиц | множественное число, нижний регистр, `snake_case` |
| Первичные ключи | `id INTEGER PRIMARY KEY AUTOINCREMENT` |
| Внешние ключи | `<сущность>_id`, включён режим `PRAGMA foreign_keys = ON` |
| Даты | `TEXT`, формат `YYYY-MM-DD` |
| Моменты времени | `TEXT`, ISO-8601 с часовым поясом устройства |
| Перечисления | `TEXT`, коды латиницей, допустимые значения заданы через `CHECK` |
| Отсутствие значения | `NULL`; ноль как замена отсутствия запрещён |
| Денежные и измеряемые величины | `REAL` |
| Проценты в базе | 0–100, округление только при отображении |

Отсутствие значения и ноль — разные вещи. Теория без проверки имеет `NULL` в расчётных
полях проверки, а не `0`. Это правило действует во всей схеме и во всех расчётах.

## 3. Состав таблиц

| Таблица | Назначение |
|---|---|
| `theories` | теории: суждение, вероятность, срок, критерии, параметры числового сравнения |
| `theory_criteria` | отдельные проверяемые условия качественной теории |
| `theory_revisions` | история изменений теории, включая первоначальную версию |
| `theory_checks` | проверки исполнения теории |
| `check_evidence` | источники и доказательства конкретной проверки |
| `bias_assessments` | самостоятельная оценка ретроспективной подгонки по проверке |
| `tags` | справочник ключевых слов |
| `theory_tags` | связь теорий и ключевых слов |
| `app_settings` | настройки приложения |

Связи:

- одна теория — много проверок (`1:N`);
- одна теория — много ревизий (`1:N`);
- одна теория — много отдельных условий (`1:N`, только качественные теории);
- одна проверка — много доказательств (`1:N`);
- одна проверка — не более одной оценки подгонки (`1:1`);
- одна теория — много тегов и один тег — много теорий (`M:N` через `theory_tags`).

Актуальная проверка теории не хранится отдельным флагом: это проверка с максимальным
`checked_at`, при равенстве — с максимальным `id`. Такое правило не допускает двух
«актуальных» записей и не требует ручного сопровождения.

## 4. Таблица `theories`

Теория в том виде, в котором она существует сейчас. Первоначальные значения хранятся
в ревизиях.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `title` | TEXT | да | название, 1–200 символов после обрезки пробелов |
| `description` | TEXT | да | подробное описание, по умолчанию пустая строка |
| `theory_type` | TEXT | да | `event`, `numeric`, `qualitative` |
| `idea_date` | TEXT | да | дата возникновения идеи, `YYYY-MM-DD` |
| `created_at` | TEXT | да | момент создания записи, устанавливается приложением и не меняется |
| `updated_at` | TEXT | да | момент последнего изменения |
| `probability` | INTEGER | да | субъективная вероятность исполнения, 0–100 |
| `expected_year` | INTEGER | да | ожидаемый год, 1900–2200 |
| `expected_month` | INTEGER | нет | ожидаемый месяц 1–12; `NULL`, если указан только год |
| `deadline_precision` | TEXT | да | `month` или `year` — что именно выбрал пользователь |
| `deadline_date` | TEXT | да | крайний срок: последний день месяца или 31 декабря |
| `confirmation_criteria` | TEXT | да | критерии подтверждения, по умолчанию пустая строка |
| `predicted_value` | REAL | нет | прогнозируемое значение, только для числовых теорий |
| `measurement_unit` | TEXT | нет | единица измерения, только для числовых теорий |
| `comparison_type` | TEXT | нет | `exact`, `relative`, `absolute`, `range`, `gte`, `lte` |
| `relative_accuracy_threshold` | INTEGER | нет | минимальная точность 80–100, только для `relative` |
| `absolute_tolerance` | REAL | нет | допустимая абсолютная погрешность, только для `absolute` |
| `range_min` | REAL | нет | нижняя граница, только для `range` |
| `range_max` | REAL | нет | верхняя граница, только для `range` |

Разделение `deadline_precision`, `expected_month` и `deadline_date` обязательно:
пользователь выбирает месяц или год, а сравнение с фактической датой требует конкретного
дня. Хранить вместо этого произвольную дату месяца нельзя — иначе в интерфейсе появится
дата, которую пользователь не выбирал.

### Ограничения таблицы `theories`

```
CHECK (length(trim(title)) BETWEEN 1 AND 200)
CHECK (probability BETWEEN 0 AND 100)
CHECK (theory_type IN ('event', 'numeric', 'qualitative'))
CHECK (deadline_precision IN ('month', 'year'))
CHECK (expected_year BETWEEN 1900 AND 2200)
CHECK (expected_month IS NULL OR expected_month BETWEEN 1 AND 12)
CHECK (deadline_precision = 'month' OR expected_month IS NULL)
CHECK (comparison_type IS NULL OR comparison_type IN ('exact','relative','absolute','range','gte','lte'))
CHECK (relative_accuracy_threshold IS NULL
       OR relative_accuracy_threshold BETWEEN 80 AND 100)
CHECK (absolute_tolerance IS NULL OR absolute_tolerance >= 0)
CHECK (range_min IS NULL OR range_max IS NULL OR range_min <= range_max)
```

Дополнительно проверяется согласованность типа теории и параметров сравнения:

```
CHECK (
  (theory_type <> 'numeric'
     AND comparison_type IS NULL AND predicted_value IS NULL
     AND measurement_unit IS NULL AND relative_accuracy_threshold IS NULL
     AND absolute_tolerance IS NULL AND range_min IS NULL AND range_max IS NULL)
  OR
  (theory_type = 'numeric'
     AND comparison_type IS NOT NULL AND predicted_value IS NOT NULL
     AND (
       (comparison_type = 'relative'
          AND relative_accuracy_threshold IS NOT NULL
          AND predicted_value <> 0)
       OR (comparison_type = 'absolute' AND absolute_tolerance IS NOT NULL)
       OR (comparison_type = 'range'
          AND range_min IS NOT NULL AND range_max IS NOT NULL)
       OR (comparison_type IN ('exact', 'gte', 'lte'))
     ))
)
```

Относительная погрешность при прогнозе 0 запрещена на уровне схемы: для нулевого прогноза
пользователь выбирает точное совпадение или абсолютную погрешность.

## 5. Таблица `theory_criteria`

Отдельные проверяемые условия. Нужна для качественных теорий, где критериев несколько
и каждый оценивается отдельно.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `theory_id` | INTEGER | да | ссылка на `theories(id)`, `ON DELETE CASCADE` |
| `position` | INTEGER | да | порядковый номер условия, начиная с 1 |
| `text` | TEXT | да | формулировка условия, 1–500 символов |

Ограничения: `UNIQUE (theory_id, position)`, `CHECK (position >= 1)`,
`CHECK (length(trim(text)) BETWEEN 1 AND 500)`.

Для событийных и числовых теорий используется общее поле `theories.confirmation_criteria`,
таблица не заполняется.

## 6. Таблица `theory_revisions`

История изменений теории. Первая ревизия — первоначальная версия, она создаётся вместе
с теорией и не изменяется.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `theory_id` | INTEGER | да | ссылка на `theories(id)`, `ON DELETE CASCADE` |
| `revision_number` | INTEGER | да | номер версии, начиная с 1 |
| `created_at` | TEXT | да | момент создания ревизии |
| `snapshot` | TEXT | да | JSON с полным набором значимых полей теории |
| `change_description` | TEXT | да | перечень изменённых полей, по умолчанию пустая строка |

Ограничения: `UNIQUE (theory_id, revision_number)`, `UNIQUE (theory_id, id)`,
`CHECK (revision_number >= 1)`.

Второй уникальный ключ нужен не для данных, а для составного внешнего ключа из
`theory_checks`: он гарантирует, что проверка ссылается на ревизию той же теории.

Состав снимка `snapshot`: название, описание, тип теории, вероятность, срок
(`expected_year`, `expected_month`, `deadline_precision`, `deadline_date`), критерии
подтверждения, список отдельных условий, параметры числового сравнения, набор тегов.
Снимок полный, а не разностный: первоначальную версию нужно показывать без восстановления
цепочки изменений.

Ревизия неизменяема. Исправление истории задним числом запрещено на уровне логики
приложения: именно на ней строится оценка ретроспективной подгонки.

## 7. Таблица `theory_checks`

Проверки исполнения. Одна теория может иметь несколько проверок, аналитика использует
актуальную.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `theory_id` | INTEGER | да | ссылка на `theories(id)`, `ON DELETE CASCADE` |
| `checked_at` | TEXT | да | момент проверки, устанавливается приложением |
| `actual_event_date` | TEXT | нет | фактическая дата события, если известна |
| `actual_description` | TEXT | да | фактический результат словами, по умолчанию пустая строка |
| `actual_value` | REAL | нет | фактическое числовое значение для числовых теорий |
| `deviation_value` | REAL | нет | отклонение факта от прогноза в единицах измерения |
| `accuracy` | REAL | нет | фактическая точность 0–100; `NULL` — оценки нет |
| `status` | TEXT | да | `fulfilled`, `failed`, `needs_clarification` |
| `deadline_compliance` | TEXT | да | `on_time`, `late`, `early`, `unknown` |
| `user_comment` | TEXT | да | комментарий пользователя, по умолчанию пустая строка |
| `evaluated_revision_id` | INTEGER | да | ревизия, по критериям которой оценивалась теория |

Ограничения:

```
CHECK (accuracy IS NULL OR accuracy BETWEEN 0 AND 100)
CHECK (status IN ('fulfilled', 'failed', 'needs_clarification'))
CHECK (deadline_compliance IN ('on_time', 'late', 'early', 'unknown'))
FOREIGN KEY (theory_id) REFERENCES theories(id) ON DELETE CASCADE
FOREIGN KEY (theory_id, evaluated_revision_id)
  REFERENCES theory_revisions(theory_id, id) ON DELETE CASCADE
```

Разделение `status` и `deadline_compliance` принципиально. Статус отвечает на вопрос
«содержание совпало с критериями», а `deadline_compliance` — на вопрос «уложилось ли
в первоначальный срок». Оба признака независимы, поэтому возможна запись
«Исполнилось, срок нарушен», и аналитика может считать метрики по любому из оснований.

Четвёртый статус из требований — «Не проверялось» — в таблице отсутствует: это состояние
теории без проверок, оно вычисляется. Значения статуса проверки и статуса теории
соотносятся так: `fulfilled` → «Исполнилось», `failed` → «Не исполнилось»,
`needs_clarification` → «Необходимо уточнить», отсутствие проверок → «Не проверялось».

`evaluated_revision_id` по умолчанию указывает на первую ревизию: оценка выполняется
по первоначальным критериям, а не по последней отредактированной версии. Поле хранится
явно, чтобы в будущем можно было оценивать по другой версии, не меняя схему.

## 8. Таблица `check_evidence`

Источники и доказательства, приложенные к проверке.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `check_id` | INTEGER | да | ссылка на `theory_checks(id)`, `ON DELETE CASCADE` |
| `evidence_type` | TEXT | да | `text` — описание, `link` — внешняя ссылка |
| `content` | TEXT | да | текст доказательства или адрес ссылки, 1–2000 символов |
| `created_at` | TEXT | да | момент добавления |

Ограничения: `CHECK (evidence_type IN ('text', 'link'))`,
`CHECK (length(trim(content)) BETWEEN 1 AND 2000)`.
Содержимое внешних ссылок приложение не загружает.

## 9. Таблица `bias_assessments`

Самостоятельная оценка ретроспективной подгонки. Создаётся при проверке теории,
не более одной на проверку.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `id` | INTEGER | да | первичный ключ |
| `check_id` | INTEGER | да | ссылка на `theory_checks(id)`, `ON DELETE CASCADE`, `UNIQUE` |
| `meaning_change_score` | REAL | нет | изменение смысла предположения: 0 / 0,5 / 1 |
| `ignored_conditions_score` | REAL | нет | игнорирование неисполненных условий: 0 / 0,5 / 1 |
| `deadline_expansion_score` | REAL | нет | расширение сроков после результата: 0 / 0,5 / 1 |
| `interpretation_score` | REAL | нет | субъективность интерпретации: 0 / 0,5 / 1 |
| `insufficient_evidence_score` | REAL | нет | недостаточность доказательств: 0 / 0,5 / 1 |
| `calculated_score` | REAL | нет | взвешенный индекс 0–100; `NULL` — рассчитать нельзя |
| `methodology_version` | TEXT | да | версия методики, для первой версии `v1` |
| `created_at` | TEXT | да | момент создания оценки |

Ограничения для каждого поля оценки:

```
CHECK (meaning_change_score IS NULL
       OR meaning_change_score IN (0, 0.5, 1))
```

и аналогично для остальных пяти полей. `NULL` означает, что вопрос не оценён или выбран
ответ «Не могу оценить»; такие вопросы исключаются из расчёта.
`CHECK (calculated_score IS NULL OR calculated_score BETWEEN 0 AND 100)`.

Оценка подгонки хранит уже посчитанные значения оценок, а индекс пересчитывается
при изменении ответов. Веса и пороги в базе не хранятся: они заданы методикой
в коде и помечены `methodology_version`, чтобы при смене методики можно было отличить
старые расчёты от новых.

## 10. Таблицы `tags` и `theory_tags`

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `tags.id` | INTEGER | да | первичный ключ |
| `tags.name` | TEXT | да | написание тега, как его ввёл пользователь |
| `tags.normalized_name` | TEXT | да | нормализованная форма, `UNIQUE` |
| `tags.created_at` | TEXT | да | момент создания |

Нормализация: обрезка пробелов по краям, сведение повторных пробелов к одному,
приведение к нижнему регистру. По `normalized_name` определяется, существует ли тег уже;
пользователю показывается `name` первого написания. Ограничение:
`CHECK (length(trim(normalized_name)) BETWEEN 1 AND 50)`.

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `theory_tags.theory_id` | INTEGER | да | ссылка на `theories(id)`, `ON DELETE CASCADE` |
| `theory_tags.tag_id` | INTEGER | да | ссылка на `tags(id)`, `ON DELETE CASCADE` |

Первичный ключ — составной: `PRIMARY KEY (theory_id, tag_id)`. Дубль связи невозможен
на уровне схемы. Одна теория может иметь несколько тегов, поэтому сумма теорий по тегам
может превышать общее количество теорий — это учитывается в аналитике.

## 11. Таблица `app_settings`

| Поле | Тип | Обязательное | Описание |
|---|---|---|---|
| `key` | TEXT | да | первичный ключ, код настройки латиницей |
| `value` | TEXT | да | значение в текстовом виде |
| `updated_at` | TEXT | да | момент последнего изменения |

Пары «ключ — значение» выбраны потому, что набор настроек будет расти (уведомления,
тема, параметры отображения). Новая настройка не должна требовать миграции схемы.
Типизация выполняется в коде: слой настроек читает строку и преобразует её
в нужный тип с значением по умолчанию, если ключ отсутствует.

## 12. Представление актуального состояния `v_theory_current`

Статус теории, её актуальная проверка и признак просроченности вычисляются,
а не хранятся: денормализация потребовала бы синхронизации при каждом сохранении
и допускала бы расхождение данных.

```sql
CREATE VIEW v_theory_current AS
SELECT
  t.*,
  c.id                 AS current_check_id,
  c.checked_at         AS last_checked_at,
  c.status             AS current_status,
  c.accuracy           AS current_accuracy,
  c.deadline_compliance,
  COALESCE(c.status, 'not_checked') AS theory_status,
  CASE
    WHEN t.deadline_date < date('now')
     AND (c.status IS NULL OR c.status = 'needs_clarification')
    THEN 1 ELSE 0
  END                  AS is_overdue
FROM theories t
LEFT JOIN theory_checks c
  ON c.id = (SELECT id FROM theory_checks
             WHERE theory_id = t.id
             ORDER BY checked_at DESC, id DESC
             LIMIT 1);
```

Условие `deadline_date < date('now')` означает, что последний день срока ещё не просрочен:
теория со сроком «сегодня» считается ожидающей, а не просроченной.

## 13. Индексы

| Индекс | Поля | Назначение |
|---|---|---|
| `idx_theories_created_at` | `theories(created_at)` | сортировка и фильтр по дате создания |
| `idx_theories_idea_date` | `theories(idea_date)` | фильтр по дате возникновения идеи |
| `idx_theories_deadline_date` | `theories(deadline_date)` | фильтр по сроку, поиск просроченных |
| `idx_theories_probability` | `theories(probability)` | фильтр по диапазону вероятности |
| `idx_theories_type` | `theories(theory_type)` | фильтр по типу теории |
| `idx_checks_theory_checked` | `theory_checks(theory_id, checked_at DESC, id DESC)` | поиск актуальной проверки |
| `idx_revisions_theory_number` | `theory_revisions(theory_id, revision_number)` уникальный | история и проверка номера ревизии |
| `idx_criteria_theory_position` | `theory_criteria(theory_id, position)` уникальный | порядок условий |
| `idx_evidence_check` | `check_evidence(check_id)` | доказательства проверки |
| `idx_tags_normalized` | `tags(normalized_name)` уникальный | поиск тега без учёта регистра |
| `idx_theory_tags_tag` | `theory_tags(tag_id)` | теории по тегу, барчарт |

Ограничения `UNIQUE` создают индексы автоматически: `bias_assessments(check_id)`,
`theory_tags(theory_id, tag_id)`.

## 14. Правила удаления

| Действие | Поведение |
|---|---|
| Удаление теории | каскадно удаляются её проверки, ревизии, условия, связи с тегами; вместе с проверками удаляются доказательства и оценки подгонки |
| Удаление проверки | каскадно удаляются доказательства и оценка подгонки этой проверки |
| Удаление тега | каскадно удаляются связи `theory_tags`, теории остаются |
| Удаление ревизии, условия, доказательства по отдельности | не предусмотрено интерфейсом; ревизия неизменяема |
| Удаление всех данных пользователя | удаление всех строк из всех таблиц, кроме схемы, в одной транзакции |
| Настройки при удалении теорий | не изменяются |

Удаление теории выполняется в транзакции вместе с проверкой существования записи,
чтобы не оставить «половину» связанных данных при ошибке.

Теги, оставшиеся без связей, удаляются при следующем сохранении теории:
это дешёвая операция и не требует фоновой задачи.

## 15. Миграции

1. Версия схемы ведётся в Drift (`schemaVersion`), первая версия — `1`.
2. Каждое изменение схемы оформляется отдельным шагом перехода «версия N → N+1»
   и выполняется в транзакции.
3. Перед обновлением схемы приложение копирует файл базы в резервный файл
   в приватной директории и хранит одну последнюю копию. Если миграция завершилась
   ошибкой, приложение сообщает об этом и не запускает работу с повреждённой схемой.
4. Запрещено удалять таблицы и столбцы с пользовательскими данными. Устаревшие столбцы
   сначала перестают использоваться, затем переносятся в новые, и только после этого
   удаляются отдельной миграцией.
5. Новые обязательные столбцы добавляются со значением по умолчанию либо допускают `NULL`.
6. После миграции выполняются проверки `PRAGMA foreign_key_check` и `PRAGMA integrity_check`.
7. Резервная копия JSON содержит версию схемы; восстановление отказывается работать
   с более новой версией и предупреждает о переносе из более старой.

## 16. Проверочные запросы

Эти запросы удобно использовать для проверки данных после реализации слоя хранения.
Их же можно выполнять вручную через SQL-клиент на копии файла базы.

Распределение по статусам:

```sql
SELECT theory_status, COUNT(*) AS cnt
FROM v_theory_current
GROUP BY theory_status;
```

Процент исполнения:

```sql
SELECT ROUND(100.0 * SUM(theory_status = 'fulfilled')
       / NULLIF(SUM(theory_status IN ('fulfilled', 'failed')), 0), 1) AS fulfillment_rate
FROM v_theory_current;
```

Средняя фактическая точность:

```sql
SELECT ROUND(AVG(current_accuracy), 1) AS mean_accuracy, COUNT(*) AS sample
FROM v_theory_current
WHERE theory_status IN ('fulfilled', 'failed')
  AND current_accuracy IS NOT NULL;
```

Brier Score:

```sql
SELECT ROUND(AVG((probability / 100.0
             - CASE theory_status WHEN 'fulfilled' THEN 1.0 ELSE 0.0 END)
           * (probability / 100.0
             - CASE theory_status WHEN 'fulfilled' THEN 1.0 ELSE 0.0 END)), 3) AS brier,
       COUNT(*) AS sample
FROM v_theory_current
WHERE theory_status IN ('fulfilled', 'failed');
```

Просроченные теории:

```sql
SELECT id, title, deadline_date, theory_status
FROM v_theory_current
WHERE is_overdue = 1
ORDER BY deadline_date;
```

Средний индекс подгонки и охват оценкой:

```sql
SELECT ROUND(AVG(calculated_score), 1) AS avg_bias,
       COUNT(calculated_score) AS assessed,
       COUNT(*) AS total_assessments
FROM bias_assessments;
```

Контроль целостности:

```sql
PRAGMA foreign_key_check;
PRAGMA integrity_check;
```

Поиск теорий с несколькими проверками (убедиться, что в аналитике берётся одна):

```sql
SELECT theory_id, COUNT(*) AS checks_cnt
FROM theory_checks
GROUP BY theory_id
HAVING COUNT(*) > 1;
```

## 17. Что уточняется на этапе реализации

Эти пункты не меняют структуру таблиц, но требуют решения при написании кода:

1. Точный перечень ключей JSON в `theory_revisions.snapshot` фиксируется в коде
   и покрывается тестом, чтобы состав снимка не менялся незаметно.
2. Перечень кодов настроек в `app_settings` и их значения по умолчанию.
3. Значение `minSdk` выбрано: Android 12, API 31. От него зависят версия SQLite-библиотеки
   и поведение уведомлений.
4. Сортировка списка теорий по умолчанию и набор вариантов сортировки в интерфейсе.
