# Практична робота 4 · Основи Dart

**Виконавець** — Назарук Роман Леонідович, АЛК-44.

П’ять консольних застосунків демонструють базові типи, функції, ООП, обробку колекцій та асинхронність.

## Середовище

Встановіть Dart SDK або Flutter, який уже містить Dart. Після додавання SDK до PATH відкрийте PowerShell або термінал VS Code в каталозі `dart_basics_nazaruk`. Проєкт використовує синтаксис Dart 3 та перевірений під Dart 3.14.2. На старіших SDK виконайте `dart pub downgrade`, якщо зафіксовані версії залежностей потребують новішого SDK.

```powershell
dart --version
dart pub get
dart run bin/task1_variables.dart
dart run bin/task2_functions.dart
dart run bin/task3_classes.dart
dart run bin/task4_collections.dart
dart run bin/task5_async.dart
```

| Програма | Результат |
|---|---|
| Змінні та типи | Числа, рядки, логіка, колекції, null safety, калькулятор |
| Функції | Параметри, замикання, рекурсія, аналізатор тексту |
| Класи | Університет, CRUD студентів, оцінки, реєстрація з перевіркою передумов |
| Колекції | Імпорт CSV, рейтинг, групи за курсами навчання, середні оцінки та графік |
| Асинхронність | Читання і запис JSON, Future.wait, тайм-аут, Stream |

### Власні дані

```powershell
dart run bin/task1_variables.dart 18 '/' 4
dart run bin/task2_functions.dart "Dart, Flutter і Dart"
dart run bin/task4_collections.dart data/students.csv
dart run bin/task5_async.dart data/students.json
```

Калькулятор приймає числа з комою або крапкою. Текстовий аналізатор рахує кодові точки Unicode, включно з пробілами та розділовими знаками. Слова з апострофом рахуються як одне слово. У CSV поле `year` означає курс навчання, а в стовпцях оцінок порожнє значення означає відсутність оцінки. Поле `skills` використовує роздільник `|`. GPA тут — середня оцінка за шкалою від 0 до 100. Для університетської статистики враховуються студенти з оцінками.

### Використання моделі

```dart
final student = Student(
  id: 'S01',
  firstName: 'Олена',
  lastName: 'Лис',
  birthDate: DateTime(2006, 8, 12),
);
student.enrollInCourse('DART');
student.addGrade('DART', 90);
print(student.gpa); // 90.0
```

Для запису з перевіркою передумов використовуйте `university.enroll(studentId, courseId)`. Див. [UML](docs/architecture.md).

## Перевірки

```powershell
dart format bin lib test tool
dart analyze
dart test
dart test --coverage=coverage/raw
dart run coverage:format_coverage --lcov --in coverage/raw --out coverage/lcov.info --packages .dart_tool/package_config.json --report-on lib
dart run tool/benchmark.dart
```

Звіти після запуску створюються в `output/`. Збережені демонстраційні результати доступні в [docs](docs/). Порівняння Future.wait стосується симульованих I/O-запитів, а не прискорення CPU-обчислень. Бенчмарк агрегації та сортування наводить медіану 11 запусків. Абсолютні значення залежать від комп’ютера.

### Фактичні результати

- [Тести](docs/results/tests.txt) — 9 пройдено. [Аналізатор](docs/results/analyze.txt) — без зауважень.
- Усі п’ять програм виконано і скомпільовано в Dart Kernel за допомогою `dart compile kernel`.
- [Покриття рядків](docs/results/coverage.md) та [LCOV](docs/results/lcov.info).
- [Консольні знімки](docs/results/screens/) — зображення реального збереженого виводу. Повні текстові журнали доступні в [docs/results](docs/results/).
- [JSON-звіт](docs/results/analysis.json) · [Графік оцінок SVG](docs/results/course-averages.svg) · [Асинхронне зведення](docs/results/async-summary.json) · [Бенчмарк](docs/results/benchmark.txt).

