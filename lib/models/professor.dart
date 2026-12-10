import 'person.dart';

class Professor extends Person {
  final String department;
  final double salary;
  final Set<String> _courses = {};

  Professor({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.birthDate,
    required this.department,
    required this.salary,
    Iterable<String> taughtCourses = const [],
  }) {
    _courses.addAll(taughtCourses);
  }

  @override
  String get role => 'Викладач';
  List<String> get taughtCourses => List.unmodifiable(_courses);

  void assignCourse(String id) => _courses.add(id);
  bool teaches(String id) => _courses.contains(id);
}
