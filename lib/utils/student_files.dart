import 'dart:convert';
import 'dart:io';
import '../models/student.dart';

Future<List<Student>> loadStudentsFromFile(String filename) async {
  final data = jsonDecode(await File(filename).readAsString());
  if (data is! List<Object?>)
    throw const FormatException('Очікується масив студентів.');
  return data.map((entry) {
    if (entry is! Map<String, Object?>)
      throw const FormatException('Очікується JSON-об’єкт студента.');
    return Student.fromJson(entry);
  }).toList();
}

Future<void> saveStudentsToFile(List<Student> students, String filename) async {
  final output = File(filename);
  await output.parent.create(recursive: true);
  await output.writeAsString(const JsonEncoder.withIndent('  ').convert(
    students.map((student) => student.toJson()).toList(),
  ));
}
