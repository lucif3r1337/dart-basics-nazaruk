# Архітектура моделей

```mermaid
classDiagram
    Person <|-- Student
    Person <|-- Professor
    University "1" o-- "*" Student
    University "1" o-- "*" Professor
    University "1" o-- "*" Course
    Course ..> Student : перевіряє передумови
    Professor ..> Course : веде за кодом
    class Person {
      +String id
      +fullName
      +ageAt(date)
      +role
    }
    class Student {
      +studyYear
      +gpa
      +enrollInCourse(id)
      +addGrade(id, grade)
      +getPassedCourses()
      +toJson()
    }
    class Course {
      +id
      +prerequisites
      +canStudentEnroll(student)
    }
    class University {
      +addStudent(student)
      +findStudentById(id)
      +updateStudent(student)
      +removeStudent(id)
      +enroll(studentId, courseId)
    }
```

University індексує сутності за ідентифікатором. Student контролює оцінки й захищає внутрішні колекції від зовнішніх змін. Course перевіряє, чи студент склав усі курси-передумови. Абстрактна роль Person дозволяє працювати зі студентом і викладачем через спільний тип.
