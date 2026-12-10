import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dart_basics_nazaruk/models/student.dart';
import 'package:dart_basics_nazaruk/utils/data_processor.dart';
import 'package:dart_basics_nazaruk/utils/student_files.dart';

Future<void> main(List<String> args) async {
  try {
    final students = await loadStudentsFromFile(
        args.isEmpty ? 'data/students.json' : args.first);
    await demonstrateFutures(students);
    await demonstrateStreams(students);
    await demonstrateFileOperations(students);
  } on Object catch (error) {
    stderr.writeln('Помилка обробки: $error');
    exitCode = 65;
  }
}

Future<String> fetchStudentData(
    String studentId, List<Student> students) async {
  await Future<void>.delayed(const Duration(milliseconds: 160));
  for (final student in students) {
    if (student.id == studentId) return jsonEncode(student.toJson());
  }
  throw StateError('Студента $studentId не знайдено.');
}

Stream<Student> studentStream(List<Student> students) async* {
  for (final student in students) {
    await Future<void>.delayed(const Duration(milliseconds: 25));
    yield student;
  }
}

Future<void> demonstrateFutures(List<Student> students) async {
  final sequential = Stopwatch()..start();
  for (final student in students) {
    await fetchStudentData(student.id, students);
  }
  sequential.stop();

  final parallel = Stopwatch()..start();
  final responses = await Future.wait(
    students.map((student) => fetchStudentData(student.id, students)),
  );
  parallel.stop();
  print('Послідовно: ${sequential.elapsedMilliseconds} мс; '
      'Future.wait: ${parallel.elapsedMilliseconds} мс; відповідей: ${responses.length}.');

  try {
    await fetchStudentData('UNKNOWN', students);
  } on StateError catch (error) {
    print('Перехоплено помилку: ${error.message}');
  }
  try {
    await fetchStudentData('S01', students)
        .timeout(const Duration(milliseconds: 15));
  } on TimeoutException {
    print('Перехоплено тайм-аут симуляції API.');
  }
}

Future<void> demonstrateStreams(List<Student> students) async {
  final completed = Completer<void>();
  studentStream(students)
      .where((student) => student.gpa >= 80)
      .map(
          (student) => '${student.fullName}: ${student.gpa.toStringAsFixed(1)}')
      .listen((line) => print('Stream: $line'),
          onDone: () => completed.complete(),
          onError: (Object error, StackTrace trace) =>
              completed.completeError(error, trace));
  await completed.future;
}

Future<void> demonstrateFileOperations(List<Student> students) async {
  final path = 'output/processed-students.json';
  final sorted = [...students]..sort((a, b) => b.gpa.compareTo(a.gpa));
  await saveStudentsToFile(sorted, path);
  final reloaded = await loadStudentsFromFile(path);
  final averages = DataProcessor.calculateAverageGradesByCourse(reloaded);
  await File('output/async-summary.json').writeAsString(
    const JsonEncoder.withIndent('  ')
        .convert({'count': reloaded.length, 'averages': averages}),
  );
  print('JSON збережено: $path; перевірено записів: ${reloaded.length}.');
  print('Середні оцінки: $averages');
}
