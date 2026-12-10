import 'package:dart_basics_nazaruk/models/student.dart';
import 'package:dart_basics_nazaruk/utils/data_processor.dart';

void main() {
  print('Медіана 11 вимірювань після 3 прогрівів, мкс');
  print('Записи | Середні оцінки | Рейтинг GPA');
  for (final size in [100, 1000, 10000]) {
    final students = List.generate(
        size,
        (i) => Student(
              id: 'S$i',
              firstName: 'Student',
              lastName: '$i',
              birthDate: DateTime(2006),
              enrolledCourses: const ['DART'],
              grades: {'DART': 60.0 + (i * 37 % 41)},
            ));
    final aggregation = medianMicros(
        () => DataProcessor.calculateAverageGradesByCourse(students));
    final ranking =
        medianMicros(() => DataProcessor.sortStudentsByGPA(students));
    print('$size | $aggregation | $ranking');
  }
}

int medianMicros(void Function() operation) {
  for (var i = 0; i < 3; i++) {
    operation();
  }
  final samples = <int>[];
  for (var i = 0; i < 11; i++) {
    final watch = Stopwatch()..start();
    operation();
    samples.add(watch.elapsedMicroseconds);
  }
  samples.sort();
  return samples[samples.length ~/ 2];
}
