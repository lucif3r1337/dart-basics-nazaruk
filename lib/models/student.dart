import 'person.dart';

class Student extends Person {
  final int studyYear;
  final Set<String> _courses;
  final Map<String, double> _grades = {};
  final Set<String> _skills;

  Student({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.birthDate,
    this.studyYear = 1,
    Iterable<String> enrolledCourses = const [],
    Map<String, double> grades = const {},
    Iterable<String> skills = const [],
  })  : _courses = enrolledCourses.toSet(),
        _skills = skills.toSet() {
    if (studyYear < 1) throw ArgumentError.value(studyYear, 'studyYear');
    grades.forEach(addGrade);
  }

  @override
  String get role => 'Студент';
  List<String> get enrolledCourses => List.unmodifiable(_courses);
  Map<String, double> get grades => Map.unmodifiable(_grades);
  Set<String> get skills => Set.unmodifiable(_skills);
  double get gpa => _grades.isEmpty
      ? 0
      : _grades.values.fold<double>(0, (sum, grade) => sum + grade) /
          _grades.length;

  void enrollInCourse(String courseId) {
    if (courseId.trim().isEmpty) throw ArgumentError('Порожній код курсу.');
    _courses.add(courseId);
  }

  void addGrade(String courseId, double grade) {
    if (!_courses.contains(courseId))
      throw StateError('Спершу запишіться на курс.');
    if (!grade.isFinite || grade < 0 || grade > 100) {
      throw RangeError.range(grade, 0, 100, 'grade');
    }
    _grades[courseId] = grade;
  }

  List<String> getPassedCourses() => _grades.entries
      .where((row) => row.value >= 60)
      .map((row) => row.key)
      .toList();

  Map<String, Object> toJson() => {
        'id': id,
        'firstName': firstName,
        'lastName': lastName,
        'birthDate': birthDate.toIso8601String(),
        'studyYear': studyYear,
        'enrolledCourses': enrolledCourses,
        'grades': grades,
        'skills': skills.toList(),
      };

  factory Student.fromJson(Map<String, Object?> json) => Student(
        id: json['id'] as String,
        firstName: json['firstName'] as String,
        lastName: json['lastName'] as String,
        birthDate: DateTime.parse(json['birthDate'] as String),
        studyYear: (json['studyYear'] as int?) ?? 1,
        enrolledCourses: (json['enrolledCourses'] as List<Object?>? ?? const [])
            .cast<String>(),
        grades: (json['grades'] as Map<String, Object?>? ?? const {})
            .map((key, value) => MapEntry(key, (value as num).toDouble())),
        skills: (json['skills'] as List<Object?>? ?? const []).cast<String>(),
      );
}
