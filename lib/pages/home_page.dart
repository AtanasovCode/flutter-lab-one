import "package:material_ui/material_ui.dart";

import "../widgets/exam_tile.dart";
import "../widgets/total_exam_number.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const listOfExams = [
    {
      'subject': 'Структурно Програмирање',
      'date': "21-01-2027",
      'room': "Лаб. 3",
      'time': "11:00 - 11:30",
    },
    {
      'subject': 'Објектно Ориентирано Програмирање',
      'date': "22-02-2027",
      'room': "Лаб. 138",
      'time': "13:00 - 13:30",
    },
    {
      'subject': 'Вовед во Компјутерски Науки',
      'date': "26-12-2026",
      'room': "Лаб. 200аб",
      'time': "15:30 - 16:45",
    },
    {
      'subject': 'Веб Програмирање',
      'date': "01-02-2027",
      'room': "Лаб. 138",
      'time': "08:00 - 10:00",
    },
    {
      'subject': 'Електронска и Мобилна Трговија',
      'date': "11-01-2027",
      'room': "Лаб. 117",
      'time': "10:00 - 10:30",
    },
    {
      'subject': 'Мобилни Информативни Системи',
      'date': "12-01-2027",
      'room': "Лаб. 200в",
      'time': "16:45 - 17:30",
    },
    {
      'subject': 'Тестирање на Софтвер',
      'date': "12-12-2026",
      'room': "Лаб. 200в",
      'time': "18:00 - 18:45",
    },
    {
      'subject': 'Бизнис и Менаџмент',
      'date': "15-12-2026",
      'room': "Лаб. 3",
      'time': "10:00 - 12:45",
    },
    {
      'subject': 'Примена на Алгоритми и Податочни Структури',
      'date': "20-12-2026",
      'room': "Лаб. 3",
      'time': "09:30 - 10:45",
    },
    {
      'subject': 'Оснбови на Сајбер Безбедност',
      'date': "07-01-2027",
      'room': "Лаб. 2",
      'time': "09:00 - 09:45",
    },
    {
      'subject': 'Физика',
      'date': "10-12-2026",
      'room': "Лаб. 138",
      'time': "15:30 - 17:00",
    },
  ];

  String sortKey(String? date) {
    if (date == null || date.isEmpty) return "null";
    return date.split("-").reversed.join();
  }

  bool checkExamPassed(String? date) {
    String parsedDate = sortKey(date);
    if (parsedDate == "null") return false;

    final examDate = DateTime.parse(parsedDate);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return examDate.isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...listOfExams]
      ..sort((a, b) => sortKey(a['date']).compareTo(sortKey(b['date'])));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        title: Text("Распоред за испити - 257018"),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: sortedExams
                    .map(
                      (exam) => ExamTile(
                        subject: exam['subject'] ?? '',
                        date: exam['date'] ?? '',
                        room: exam['room'] ?? '',
                        time: exam['time'] ?? '',
                        isExamPassed: checkExamPassed(exam['date'] ?? ""),
                      ),
                    )
                    .toList(),
              ),
            ),
            TotalExamNumber(examCount: listOfExams.length),
          ],
        ),
      ),
    );
  }
}
