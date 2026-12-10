import 'package:dart_basics_nazaruk/utils/calculator.dart';
import 'package:dart_basics_nazaruk/utils/text_analyzer.dart';

void main(List<String> args) {
  print('Функції та аналіз тексту');
  print('Сума: ${calculateSum(12, 9)}');
  print('Середнє: ${calculateAverage([80, 95, 88]).toStringAsFixed(2)}');
  print('Ім’я: ${formatName('Роман', 'Назарук', middleName: 'Леонідович')}');
  print('Звіт: ${formatName('Роман', 'Назарук', uppercase: true)}');
  print('Факторіал 6 = ${factorial(6)}; Фібоначчі 10 = ${fibonacci(10)}');

  final twice = makeMultiplier();
  final triple = makeMultiplier(3);
  final transformed = applyToAll([1, 2, 3, 4], (value) => twice(value))
      .where((value) => value > 4);
  print(
      'map + where + fold: ${transformed.fold(0, (sum, value) => sum + value)}');
  print('Незалежні замикання: ${twice(5)} і ${triple(5)}');

  final input =
      args.isEmpty ? 'Dart, Flutter і Dart. П’ять завдань!' : args.join(' ');
  final result = TextAnalyzer.analyze(input);
  print('Текст: $input');
  print('Символів (Unicode): ${result.characters}, слів: ${result.words}');
  print('Частоти: ${result.frequencies}');
}

int Function(int) makeMultiplier([int factor = 2]) => (value) => value * factor;

List<int> applyToAll(List<int> values, int Function(int) operation) =>
    values.map(operation).toList();
