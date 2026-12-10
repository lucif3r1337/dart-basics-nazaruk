abstract class Person {
  final String id;
  final String firstName;
  final String lastName;
  final DateTime birthDate;

  const Person({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
  });

  String get fullName => '$firstName $lastName';
  int get age => ageAt(DateTime.now());
  String get role;

  int ageAt(DateTime date) {
    final beforeBirthday = date.month < birthDate.month ||
        (date.month == birthDate.month && date.day < birthDate.day);
    return date.year - birthDate.year - (beforeBirthday ? 1 : 0);
  }

  @override
  String toString() => '$role $fullName ($id)';
}
