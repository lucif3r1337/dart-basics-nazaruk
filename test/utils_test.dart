import 'dart:io';
import 'package:dart_basics_nazaruk/utils/calculator.dart';
import 'package:dart_basics_nazaruk/utils/data_processor.dart';
import 'package:dart_basics_nazaruk/utils/student_csv.dart';
import 'package:dart_basics_nazaruk/utils/student_files.dart';
import 'package:dart_basics_nazaruk/utils/text_analyzer.dart';
import 'package:test/test.dart';

void main() {
  test('functions and calculator', () {
    expect(calculateSum(2, 3), 5);
    expect(calculateAverage([2, 3, 4]), 3);
    expect(() => calculateAverage([]), throwsArgumentError);
    expect(formatName('Роман', 'Назарук', uppercase: true), 'РОМАН НАЗАРУК');
    expect(factorial(0), 1);
    expect(factorial(6), 720);
    expect(fibonacci(10), 55);
    expect(() => fibonacci(-1), throwsRangeError);
    const c = Calculator();
    expect(c.calculate(8, '/', 2), 4);
    expect(c.calculate(8, '%', 3), 2);
    expect(() => c.calculate(8, '/', 0), throwsArgumentError);
    expect(() => c.calculate(8, '?', 2), throwsArgumentError);
  });
  test('Unicode words, apostrophe and emoji', () {
    final result = TextAnalyzer.analyze('Dart dart п’ять 😊');
    expect(result.frequencies, {'dart': 2, 'п’ять': 1});
    expect(result.words, 3);
    expect(result.characters, 17);
    expect(TextAnalyzer.analyze('').words, 0);
  });
  test('CSV handles quoted names, CRLF, missing grades and duplicate ids', () {
    const line = '001,"Олена, тест",Лис,2006-08-12,2,Dart|Git,90,';
    final parsed = parseStudentCsv('$studentHeader\r\n$line');
    expect(parsed.single.id, '001');
    expect(parsed.single.firstName, 'Олена, тест');
    expect(parsed.single.grades, {'DART': 90});
    expect(() => parseStudentCsv('$studentHeader\n$line\n$line'),
        throwsFormatException);
    expect(() => parseStudentCsv('bad,data'), throwsFormatException);
  });
  test('grouping, averages and deterministic ranking', () {
    final students =
        parseStudentCsv(File('data/students.csv').readAsStringSync());
    expect(students, hasLength(6));
    expect(DataProcessor.findCommonCourses(students), {'DART'});
    expect(DataProcessor.findCommonCourses([]), isEmpty);
    expect(DataProcessor.groupStudentsByYear(students)['2'], hasLength(2));
    expect(DataProcessor.getUniqueSkills(students),
        containsAll(['Git', 'SQL', 'Dart']));
    expect(DataProcessor.sortStudentsByGPA(students).first['id'], 'S03');
    expect(DataProcessor.calculateAverageGradesByCourse(students)['DART'],
        closeTo(77.3333, .001));
    expect(DataProcessor.filterEvenNumbers([1, 2, 4, 5]), [2, 4]);
  });
  test('async I/O round-trip and malformed JSON', () async {
    final original = await loadStudentsFromFile('data/students.json');
    final temp = await Directory.systemTemp.createTemp('dart-students-');
    addTearDown(() => temp.delete(recursive: true));
    final path = '${temp.path}/nested/result.json';
    await saveStudentsToFile(original, path);
    final actual = await loadStudentsFromFile(path);
    expect(actual.map((student) => student.toJson()),
        original.map((student) => student.toJson()));
    await File(path).writeAsString('{}');
    await expectLater(loadStudentsFromFile(path), throwsFormatException);
  });
}
