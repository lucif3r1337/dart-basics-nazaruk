int calculateSum(int a, int b) => a + b;

double calculateAverage(List<double> values) {
  if (values.isEmpty) {
    throw ArgumentError('Для середнього потрібно хоча б одне число.');
  }
  return values.fold<double>(0, (sum, value) => sum + value) / values.length;
}

String formatName(
  String firstName,
  String lastName, {
  String? middleName,
  bool uppercase = false,
}) {
  final name = [firstName, middleName ?? '', lastName]
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty)
      .join(' ');
  return uppercase ? name.toUpperCase() : name;
}

int factorial(int n) {
  RangeError.checkValueInInterval(n, 0, 20, 'n');
  return n < 2 ? 1 : n * factorial(n - 1);
}

int fibonacci(int n) {
  RangeError.checkValueInInterval(n, 0, 92, 'n');
  final memo = <int, int>{0: 0, 1: 1};
  int fib(int k) => memo[k] ?? (memo[k] = fib(k - 1) + fib(k - 2));
  return fib(n);
}

class Calculator {
  const Calculator();

  double calculate(double left, String operation, double right) {
    if (!left.isFinite || !right.isFinite) {
      throw ArgumentError('Потрібні скінченні числа.');
    }
    if ((operation == '/' || operation == '%') && right == 0) {
      throw ArgumentError('Ділення на нуль неможливе.');
    }
    final result = switch (operation) {
      '+' => left + right,
      '-' => left - right,
      '*' => left * right,
      '/' => left / right,
      '%' => left % right,
      _ => throw ArgumentError('Підтримуються +, -, *, / та %.'),
    };
    if (!result.isFinite) throw StateError('Результат поза діапазоном.');
    return result;
  }
}
