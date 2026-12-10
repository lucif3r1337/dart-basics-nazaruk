import 'student.dart';

class Course {
  final String id;
  final String name;
  final String description;
  final int credits;
  final String instructor;
  final List<String> prerequisites;

  Course({
    required this.id,
    required this.name,
    required this.description,
    required this.credits,
    required this.instructor,
    Iterable<String> prerequisites = const [],
  }) : prerequisites = List.unmodifiable(prerequisites) {
    if (credits < 1) throw ArgumentError.value(credits, 'credits');
  }

  bool hasPrerequisites() => prerequisites.isNotEmpty;
  bool canStudentEnroll(Student student) =>
      prerequisites.every(student.getPassedCourses().toSet().contains);

  @override
  String toString() => '$id · $name ($credits кредитів)';
}
