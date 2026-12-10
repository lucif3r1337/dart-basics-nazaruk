import 'package:csv/csv.dart';
import '../models/student.dart';

const studentHeader =
    'id,first_name,last_name,birth_date,year,skills,dart_grade,flutter_grade';

List<Student> parseStudentCsv(String input) {
  final normalized =
      input.replaceFirst('\uFEFF', '').replaceAll('\r\n', '\n').trimRight();
  final rows = const CsvToListConverter(
    eol: '\n',
    shouldParseNumbers: false,
    allowInvalid: false,
  ).convert(normalized);
  if (rows.isEmpty || rows.first.join(',') != studentHeader) {
    throw const FormatException('Неочікувані заголовки CSV.');
  }

  final ids = <String>{};
  final result = <Student>[];
  for (var i = 1; i < rows.length; i++) {
    try {
      final fields = rows[i].map((value) => value.toString().trim()).toList();
      if (fields.length != 8)
        throw const FormatException('Потрібно 8 стовпців.');
      if (fields.take(3).any((value) => value.isEmpty) ||
          !ids.add(fields.first)) {
        throw const FormatException('Порожнє ім’я, код або дублікат коду.');
      }
      final grades = <String, double>{
        if (fields[6].isNotEmpty) 'DART': double.parse(fields[6]),
        if (fields[7].isNotEmpty) 'FLUTTER': double.parse(fields[7]),
      };
      result.add(Student(
        id: fields[0],
        firstName: fields[1],
        lastName: fields[2],
        birthDate: DateTime.parse(fields[3]),
        studyYear: int.parse(fields[4]),
        skills: fields[5]
            .split('|')
            .map((value) => value.trim())
            .where((value) => value.isNotEmpty),
        enrolledCourses: grades.keys,
        grades: grades,
      ));
    } on FormatException catch (error) {
      throw FormatException('Запис ${i + 1}: ${error.message}');
    } on ArgumentError catch (error) {
      throw FormatException('Запис ${i + 1}: ${error.message}');
    }
  }
  return result;
}
