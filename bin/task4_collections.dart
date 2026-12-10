import 'dart:convert';
import 'dart:io';

import 'package:dart_basics_nazaruk/models/university.dart';
import 'package:dart_basics_nazaruk/utils/data_processor.dart';
import 'package:dart_basics_nazaruk/utils/student_csv.dart';

void main(List<String> args) {
  try {
    final path = args.isEmpty ? 'data/students.csv' : args.first;
    final students = parseStudentCsv(File(path).readAsStringSync());
    final university = University(name: 'Аналіз CSV');
    students.forEach(university.addStudent);
    final timer = Stopwatch()..start();
    final averages = DataProcessor.calculateAverageGradesByCourse(students);
    final report = {
      'statistics': university.generateStatistics(),
      'skills': DataProcessor.getUniqueSkills(students).toList()..sort(),
      'commonCourses': DataProcessor.findCommonCourses(students).toList()
        ..sort(),
      'averageGradesByCourse': averages,
      'groupsByYear': DataProcessor.generateReport(university),
    };
    timer.stop();
    final values = [3, 8, 1, 4]..sort();
    print('List → парні: ${DataProcessor.filterEvenNumbers(values)}');
    print('map / fold / reduce: ${values.map((n) => n * n).toList()} / '
        '${values.fold(0, (a, b) => a + b)} / ${values.reduce((a, b) => a > b ? a : b)}');
    print('Set union: ${{
      ...{'Git', 'Dart'},
      ...{'Git', 'SQL'}
    }}');
    print('Set intersection: ${{'Git', 'Dart'}.intersection({'Git', 'SQL'})}');
    print(
        'Групи: ${DataProcessor.groupStudentsByYear(students).keys.join(', ')}');
    print('Час формування звіту: ${timer.elapsedMicroseconds} мкс');
    final dir = Directory('output')..createSync();
    final json = const JsonEncoder.withIndent('  ').convert(report);
    File('${dir.path}/analysis.json').writeAsStringSync(json);
    File('${dir.path}/course-averages.svg').writeAsStringSync(chart(averages));
    print(json);
  } on Object catch (error) {
    stderr.writeln('Не вдалося проаналізувати CSV: $error');
    exitCode = 65;
  }
}

String chart(Map<String, double> averages) {
  final height = 90 + averages.length * 54;
  final svg = StringBuffer(
      '<svg xmlns="http://www.w3.org/2000/svg" width="720" height="$height" viewBox="0 0 720 $height">')
    ..write(
        '<rect width="100%" height="100%" fill="#eff6f6"/><g font-family="Arial" fill="#142c3b">')
    ..write(
        '<text x="26" y="33" font-size="23">Середні оцінки за курсами</text>')
    ..write(
        '<text x="26" y="55" font-size="13">Шкала від 0 до 100 балів</text>');
  var y = 73;
  for (final entry in averages.entries) {
    final label = const HtmlEscape().convert(entry.key);
    svg.write('<text x="26" y="${y + 18}">$label</text>');
    svg.write(
        '<rect x="140" y="$y" width="490" height="23" rx="4" fill="#d3e0e1"/>');
    svg.write(
        '<rect x="140" y="$y" width="${entry.value * 4.9}" height="23" rx="4" fill="#248583"/>');
    svg.write(
        '<text x="650" y="${y + 18}">${entry.value.toStringAsFixed(1)}</text>');
    y += 54;
  }
  return (svg..write('</g></svg>')).toString();
}
