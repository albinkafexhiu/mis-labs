class Exam {
  final String course;
  final DateTime dateTime;
  final String classroom;
  final String professor;
  final String notes;

  const Exam({
    required this.course,
    required this.dateTime,
    required this.classroom,
    required this.professor,
    this.notes = '',
  });
}
