import 'package:intl/intl.dart';
import '../models/exam.dart';

/// Pretty date/time in Macedonian.
String formatDateTime(DateTime dt) {
  return DateFormat('EEE, dd MMM yyyy – HH:mm', 'mk').format(dt);
}

/// Hardcoded demo data (≥ 10 exams), sorted chronologically on init.
final List<Exam> demoExams = <Exam>[
  Exam(
    course: 'Мобилни информациски системи',
    dateTime: DateTime.now().add(const Duration(days: 5, hours: 10)),
    classroom: 'АМФИ I',
    professor: 'проф. д-р Име Презиме',
    notes: 'Пишан + усмен дел',
  ),
  Exam(
    course: 'Бази на податоци',
    dateTime: DateTime.now().add(const Duration(days: 8, hours: 9)),
    classroom: 'ЛАБ 3',
    professor: 'доц. д-р Име Презиме',
    notes: 'Дозволен е еден лист формули',
  ),
  Exam(
    course: 'Оперативни системи',
    dateTime: DateTime.now().add(const Duration(days: 12, hours: 8)),
    classroom: 'АМФИ II',
    professor: 'проф. д-р Име Презиме',
    notes: 'Прашања од колоквиуми',
  ),
  Exam(
    course: 'Алгоритми и податочни структури',
    dateTime: DateTime.now().add(const Duration(days: 14, hours: 10)),
    classroom: 'САЛА 201',
    professor: 'проф. д-р Име Презиме',
    notes: 'Теорија + задачи',
  ),
  Exam(
    course: 'Веројатност и статистика',
    dateTime: DateTime.now().add(const Duration(days: 16, hours: 9)),
    classroom: 'АМФИ I',
    professor: 'доц. д-р Име Презиме',
    notes: 'Калкулатор дозволен',
  ),
  Exam(
    course: 'Компјутерски мрежи',
    dateTime: DateTime.now().add(const Duration(days: 18, hours: 11)),
    classroom: 'САЛА 102',
    professor: 'проф. д-р Име Презиме',
    notes: 'Прашања од лабораториски',
  ),
  Exam(
    course: 'Веб програмирање',
    dateTime: DateTime.now().add(const Duration(days: 20, hours: 8)),
    classroom: 'ЛАБ 1',
    professor: 'асист. м-р Име Презиме',
    notes: 'Практичен дел + кратка теорија',
  ),
  Exam(
    course: 'Објектно ориентирано програмирање',
    dateTime: DateTime.now().add(const Duration(days: 22, hours: 9)),
    classroom: 'ЛАБ 2',
    professor: 'доц. д-р Име Презиме',
    notes: 'Java/С++ синтакса',
  ),
  Exam(
    course: 'Дискретна математика',
    dateTime: DateTime.now().add(const Duration(days: 24, hours: 10)),
    classroom: 'АМФИ II',
    professor: 'проф. д-р Име Презиме',
    notes: 'Графови, комбинаторика',
  ),
  Exam(
    course: 'Вештачка интелигенција',
    dateTime: DateTime.now().add(const Duration(days: 26, hours: 12)),
    classroom: 'САЛА 203',
    professor: 'проф. д-р Име Презиме',
    notes: 'Поими + кратки задачи',
  ),
  Exam(
    course: 'Пресметковна геометрија',
    dateTime: DateTime.now().add(const Duration(days: 28, hours: 8)),
    classroom: 'САЛА 105',
    professor: 'доц. д-р Име Презиме',
    notes: 'Демонстрации на табла',
  ),
  Exam(
    course: 'Развој на мобилни апликации',
    dateTime: DateTime.now().add(const Duration(days: 30, hours: 9)),
    classroom: 'ЛАБ 5',
    professor: 'асист. м-р Име Презиме',
    notes: 'Практичен Flutter дел',
  ),
]..sort((a, b) => a.dateTime.compareTo(b.dateTime)); // <— sorts the list
