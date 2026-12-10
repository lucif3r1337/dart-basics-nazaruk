import 'course.dart';
import 'professor.dart';
import 'student.dart';

class University {
  final String name;
  final _students = <String, Student>{};
  final _professors = <String, Professor>{};
  final _courses = <String, Course>{};

  University({required this.name});

  List<Student> get students => List.unmodifiable(_students.values);
  List<Professor> get professors => List.unmodifiable(_professors.values);
  List<Course> get courses => List.unmodifiable(_courses.values);

  void addStudent(Student student) {
    if (_students.containsKey(student.id))
      throw StateError('Дублікат студента.');
    _students[student.id] = student;
  }

  Student? findStudentById(String id) => _students[id];

  void updateStudent(Student updated) {
    if (!_students.containsKey(updated.id))
      throw StateError('Студента не знайдено.');
    _students[updated.id] = updated;
  }

  bool removeStudent(String id) => _students.remove(id) != null;

  void addProfessor(Professor professor) {
    if (_professors.containsKey(professor.id))
      throw StateError('Дублікат викладача.');
    _professors[professor.id] = professor;
  }

  void addCourse(Course course) {
    if (_courses.containsKey(course.id)) throw StateError('Дублікат курсу.');
    final professor = _professors[course.instructor];
    if (professor == null) throw StateError('Викладача не знайдено.');
    if (!course.prerequisites.every(_courses.containsKey)) {
      throw StateError('Спершу додайте курси-передумови.');
    }
    _courses[course.id] = course;
    professor.assignCourse(course.id);
  }

  void enroll(String studentId, String courseId) {
    final student = _students[studentId];
    final course = _courses[courseId];
    if (student == null || course == null)
      throw StateError('Курс або студента не знайдено.');
    if (!course.canStudentEnroll(student))
      throw StateError('Не виконано передумови курсу.');
    student.enrollInCourse(courseId);
  }

  List<Student> getStudentsByCourse(String courseId) => students
      .where((student) => student.enrolledCourses.contains(courseId))
      .toList();

  List<Course> getAvailableCoursesForStudent(String studentId) {
    final student = _students[studentId];
    if (student == null) throw StateError('Студента не знайдено.');
    final enrolled = student.enrolledCourses.toSet();
    return courses
        .where((course) =>
            !enrolled.contains(course.id) && course.canStudentEnroll(student))
        .toList();
  }

  Map<String, Object> generateStatistics() {
    final graded =
        students.where((student) => student.grades.isNotEmpty).toList();
    final total = graded.fold<double>(0, (sum, student) => sum + student.gpa);
    return {
      'students': _students.length,
      'professors': _professors.length,
      'courses': _courses.length,
      'gradedStudents': graded.length,
      'averageGpa': graded.isEmpty ? 0.0 : total / graded.length,
    };
  }
}
