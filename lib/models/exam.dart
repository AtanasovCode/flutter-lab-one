class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });
}


final listOfExams = [
  Exam(
    subject: 'Структурно Програмирање',
    dateTime: DateTime(2027, 1, 21, 11, 0),
    rooms: ['Лаб. 3'],
  ),
  Exam(
    subject: 'Објектно Ориентирано Програмирање',
    dateTime: DateTime(2027, 2, 22, 13, 0),
    rooms: ['Лаб. 138'],
  ),
  Exam(
    subject: 'Вовед во Компјутерски Науки',
    dateTime: DateTime(2026, 12, 26, 15, 30),
    rooms: ['Лаб. 200аб'],
  ),
  Exam(
    subject: 'Веб Програмирање',
    dateTime: DateTime(2027, 2, 1, 8, 0),
    rooms: ['Лаб. 138'],
  ),
  Exam(
    subject: 'Електронска и Мобилна Трговија',
    dateTime: DateTime(2027, 1, 11, 10, 0),
    rooms: ['Лаб. 117'],
  ),
  Exam(
    subject: 'Мобилни Информативни Системи',
    dateTime: DateTime(2027, 1, 12, 16, 45),
    rooms: ['Лаб. 200в'],
  ),
  Exam(
    subject: 'Тестирање на Софтвер',
    dateTime: DateTime(2026, 12, 12, 18, 0),
    rooms: ['Лаб. 200в'],
  ),
  Exam(
    subject: 'Бизнис и Менаџмент',
    dateTime: DateTime(2026, 12, 15, 10, 0),
    rooms: ['Лаб. 3'],
  ),
  Exam(
    subject: 'Примена на Алгоритми и Податочни Структури',
    dateTime: DateTime(2026, 12, 20, 9, 30),
    rooms: ['Лаб. 3'],
  ),
  Exam(
    subject: 'Оснбови на Сајбер Безбедност',
    dateTime: DateTime(2027, 1, 7, 9, 0),
    rooms: ['Лаб. 2'],
  ),
  Exam(
    subject: 'Физика',
    dateTime: DateTime(2026, 12, 10, 15, 30),
    rooms: ['Лаб. 138'],
  ),
];