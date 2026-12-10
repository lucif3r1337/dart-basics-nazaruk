import 'dart:convert';
import 'package:dart_basics_nazaruk/models/course.dart';
import 'package:dart_basics_nazaruk/models/person.dart';
import 'package:dart_basics_nazaruk/models/professor.dart';
import 'package:dart_basics_nazaruk/models/student.dart';
import 'package:dart_basics_nazaruk/models/university.dart';

void main() => runUniversityDemo();

void runUniversityDemo() {
  final university = University(name: 'Навчальний університет');
  final professor = Professor(
      id: 'P1',
      firstName: 'Ірина',
      lastName: 'Мельник',
      birthDate: DateTime(1985, 3, 22),
      department: 'ІТ',
      salary: 35000);
  final student = Student(
      id: 'S1',
      firstName: 'Олена',
      lastName: 'Лис',
      birthDate: DateTime(2006, 8, 12),
      studyYear: 2);
  university.addProfessor(professor);
  university.addStudent(student);
  university.addCourse(Course(
      id: 'DART',
      name: 'Основи Dart',
      description: 'Синтаксис та ООП',
      credits: 4,
      instructor: 'P1'));
  university.addCourse(Course(
      id: 'FLUTTER',
      name: 'Flutter',
      description: 'Мобільні застосунки',
      credits: 5,
      instructor: 'P1',
      prerequisites: ['DART']));

  print(university.name);
  for (final Person person in [professor, student]) {
    print('${person.role}: ${person.fullName}, ${person.age} р.');
  }
  try {
    university.enroll('S1', 'FLUTTER');
  } on StateError catch (error) {
    print('Відмова в записі: ${error.message}');
  }
  university.enroll('S1', 'DART');
  student.addGrade('DART', 90);
  print(
      'Доступні після Dart: ${university.getAvailableCoursesForStudent('S1')}');
  university.enroll('S1', 'FLUTTER');
  student.addGrade('FLUTTER', 94);
  university
      .updateStudent(Student.fromJson({...student.toJson(), 'studyYear': 3}));
  print(
      'Пошук і оновлення: ${university.findStudentById('S1')?.studyYear} курс');
  print('Записані на Flutter: ${university.getStudentsByCourse('FLUTTER')}');
  print('Викладач веде: ${professor.taughtCourses}');
  print('Статистика: ${jsonEncode(university.generateStatistics())}');
  print('JSON: ${jsonEncode(student.toJson())}');
  print('Видалено студента: ${university.removeStudent('S1')}');
}
