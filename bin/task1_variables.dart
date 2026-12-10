import 'dart:io';
import 'package:dart_basics_nazaruk/utils/calculator.dart';

void main(List<String> args) {
  if (args.isNotEmpty) {
    try {
      if (args.length != 3)
        throw FormatException('Формат: число оператор число');
      final result = const Calculator().calculate(
        double.parse(args[0].replaceAll(',', '.')),
        args[1],
        double.parse(args[2].replaceAll(',', '.')),
      );
      print('Результат = $result');
    } on Object catch (error) {
      stderr.writeln('Помилка введення: $error');
      exitCode = 64;
    }
    return;
  }
  demonstrateNumbers();
  demonstrateStrings();
  demonstrateBooleans();
  demonstrateCollections();
  demonstrateNullSafety();

  print('\nКалькулятор');
  const calculator = Calculator();
  for (final operation in ['+', '-', '*', '/', '%']) {
    print('12 $operation 5 = ${calculator.calculate(12, operation, 5)}');
  }
}

void demonstrateNumbers() {
  const int count = 12;
  const double price = 4.75;
  final num total = count * price;
  print('Числа: $count × $price = $total');
  print(
      'Перетворення: ${int.parse('42')}, ${price.toInt()}, ${count.toDouble()}');
}

void demonstrateStrings() {
  const language = '  Dart  ';
  print('Текст: ${language.trim().toUpperCase()} / ${language.contains('ar')}');
  print("""Перший рядок
Другий рядок""");
  print('Екранування:\tодин\nдва. Лапки: \'Dart\'.');
}

void demonstrateBooleans() {
  const score = 74;
  final bool passed = score >= 60 && score <= 100;
  print('Логіка: $passed. ${passed ? 'Зараховано' : 'Не зараховано'}');
  print('Порівняння: ${score == 100}, ${!passed || score > 70}');
}

void demonstrateCollections() {
  final list = [3, 1, 2]..sort();
  final set = {...list, 2};
  final map = {'Dart': 93, 'Flutter': 92};
  print('Колекції: $list; $set; ${map.keys.join(', ')}');
}

void demonstrateNullSafety([String? note]) {
  final length = note?.length ?? 0;
  note ??= 'Без примітки';
  late final String title;
  title = label(name: note);
  print('Null safety: $length; $title');
}

String label({required String name}) => 'Примітка: $name';
