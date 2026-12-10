import 'dart:convert';

import 'package:dart_basics_nazaruk/models/course.dart';
import 'package:dart_basics_nazaruk/models/professor.dart';
import 'package:dart_basics_nazaruk/models/student.dart';
import 'package:dart_basics_nazaruk/models/university.dart';
import 'package:test/test.dart';

Student student({int year = 1}) => Student(
      id: 'S1',
      firstName: 'Ім’я',
      lastName: 'Тест',
      birthDate: DateTime(2006, 12, 20),
      studyYear: year,
    );

void main() {
  test('birthday adjusts age correctly', () {
    expect(student().ageAt(DateTime(2026, 12, 19)), 19);
    expect(student().ageAt(DateTime(2026, 12, 20)), 20);
  });
  test('enrollment and grade constraints', () {
    final person = student();
    expect(person.gpa, 0);
    expect(() => person.addGrade('DART', 90), throwsStateError);
    person.enrollInCourse('DART');
    person.enrollInCourse('DART');
    expect(person.enrolledCourses, ['DART']);
    expect(() => person.addGrade('DART', 101), throwsRangeError);
    expect(() => person.addGrade('DART', double.nan), throwsRangeError);
    person.addGrade('DART', 60);
    expect(person.getPassedCourses(), ['DART']);
    expect(() => person.grades['DART'] = 100, throwsUnsupportedError);
  });
  test('student supports JSON round-trip', () {
    final person = student(year: 2)
      ..enrollInCourse('DART')
      ..addGrade('DART', 87);
    final decoded =
        jsonDecode(jsonEncode(person.toJson())) as Map<String, Object?>;
    expect(Student.fromJson(decoded).toJson(), person.toJson());
  });
  test('university CRUD and prerequisites', () {
    final uni = University(name: 'Test');
    final person = student();
    uni.addStudent(person);
    expect(() => uni.addStudent(person), throwsStateError);
    uni.addProfessor(Professor(
        id: 'P1',
        firstName: 'П',
        lastName: 'Тест',
        birthDate: DateTime(1990),
        department: 'ІТ',
        salary: 1));
    uni.addCourse(Course(
        id: 'DART',
        name: 'Dart',
        description: '',
        credits: 4,
        instructor: 'P1'));
    uni.addCourse(Course(
        id: 'UI',
        name: 'UI',
        description: '',
        credits: 4,
        instructor: 'P1',
        prerequisites: ['DART']));
    expect(uni.professors.single.teaches('UI'), isTrue);
    expect(() => uni.enroll('S1', 'UI'), throwsStateError);
    uni.enroll('S1', 'DART');
    person.addGrade('DART', 59);
    expect(() => uni.enroll('S1', 'UI'), throwsStateError);
    person.addGrade('DART', 60);
    expect(uni.getAvailableCoursesForStudent('S1').single.id, 'UI');
    uni.enroll('S1', 'UI');
    expect(uni.getStudentsByCourse('UI').single.id, 'S1');
    expect(uni.generateStatistics()['averageGpa'], 60);
    uni.updateStudent(Student.fromJson({...person.toJson(), 'studyYear': 2}));
    expect(uni.findStudentById('S1')?.studyYear, 2);
    expect(uni.removeStudent('S1'), isTrue);
    expect(uni.findStudentById('S1'), isNull);
  });
}
