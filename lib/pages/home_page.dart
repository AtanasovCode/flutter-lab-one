import "package:material_ui/material_ui.dart";

import "../widgets/exam_tile.dart";
import "../widgets/total_exam_number.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const listOfExams = [
    {'subject': 'SP', 'date': "21-01-2027"},
    {'subject': 'OOP', 'date': "22-02-2027", 'room': "Лаб. 138", 'time': "13:00 - 13:30"},
    {'subject': 'VVKN', 'date': "26-07_2027", 'room': "Лаб. 200аб", 'time': "15:30 - 16:45"},
    {'subject': 'VP', 'date': "31-02-2027", 'room': "Лаб. 138", 'time': ""},
    {'subject': 'EIMT', 'date': "", 'room': "Лаб. 117", 'time': ""},
    {'subject': 'MIS', 'date': "", 'room': "Лаб. 200в", 'time': ""},
    {'subject': 'TNS', 'date': "", 'room': "Лаб. 200в", 'time': ""},
    {'subject': 'BIM', 'date': "", 'room': "Лаб. 3", 'time': ""},
    {'subject': 'PAPS', 'date': "", 'room': "Лаб. 3", 'time': ""},
    {'subject': 'VVSB', 'date': "", 'room': "Лаб. 2", 'time': ""},
    {'subject': 'F', 'date': "", 'room': "Лаб. 138", 'time': ""},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: listOfExams
                  .map(
                    (exam) => ExamTile(
                      subject: exam['subject'] ?? '',
                      date: exam['date'] ?? '',
                      room: exam['room'] ?? '',
                      time: exam['time'] ?? ''
                    ),
                  )
                  .toList(),
            ),
          ),
          TotalExamNumber(examCount: listOfExams.length),
        ],
      ),
    );
  }
}
