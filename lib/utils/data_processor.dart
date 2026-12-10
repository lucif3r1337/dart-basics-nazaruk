import '../models/student.dart';
import '../models/university.dart';
import 'text_analyzer.dart';

class DataProcessor {
  static List<int> filterEvenNumbers(List<int> numbers) =>
      numbers.where((value) => value.isEven).toList();

  static Map<String, int> countWords(String text) =>
      TextAnalyzer.analyze(text).frequencies;

  static List<Map<String, Object>> sortStudentsByGPA(List<Student> students) {
    final sorted = [...students]..sort((a, b) {
        final byGpa = b.gpa.compareTo(a.gpa);
        return byGpa == 0 ? a.id.compareTo(b.id) : byGpa;
      });
    return sorted
        .map((student) => <String, Object>{
              'id': student.id,
              'name': student.fullName,
              'gpa': student.gpa,
            })
        .toList();
  }

  static Set<String> getUniqueSkills(List<Student> students) => {
        for (final student in students) ...student.skills,
      };

  static Set<String> findCommonCourses(List<Student> students) {
    if (students.isEmpty) return {};
    return students.skip(1).fold(
          students.first.enrolledCourses.toSet(),
          (common, student) =>
              common.intersection(student.enrolledCourses.toSet()),
        );
  }

  static Map<String, List<Student>> groupStudentsByYear(
      List<Student> students) {
    final groups = <String, List<Student>>{};
    for (final student in students) {
      (groups['${student.studyYear}'] ??= []).add(student);
    }
    return groups;
  }

  static Map<String, double> calculateAverageGradesByCourse(
      List<Student> students) {
    final totals = <String, ({double sum, int count})>{};
    for (final student in students) {
      for (final grade in student.grades.entries) {
        final old = totals[grade.key] ?? (sum: 0.0, count: 0);
        totals[grade.key] = (sum: old.sum + grade.value, count: old.count + 1);
      }
    }
    return totals
        .map((course, value) => MapEntry(course, value.sum / value.count));
  }

  static List<Map<String, Object>> generateReport(University university) {
    return [
      for (final year in groupStudentsByYear(university.students).entries)
        {
          'year': year.key,
          'students': year.value.length,
          'ranking': sortStudentsByGPA(year.value),
          'courseAverages': calculateAverageGradesByCourse(year.value),
        },
    ];
  }
}
