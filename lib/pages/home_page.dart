import "package:material_ui/material_ui.dart";

import "../widgets/exam_tile.dart";
import "../widgets/total_exam_number.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const list_of_exams = [
    {'subject': 'SP', 'date': "21-01-2027"},
    {'subject': 'OOP', 'date': "22-02-2027", 'room': "", 'time': ""},
    {'subject': 'VVKN', 'date': "26-07_2027", 'room': "", 'time': ""},
    {'subject': 'VP', 'date': "31-02-2027", 'room': "", 'time': ""},
    {'subject': 'EIMT', 'date': "", 'room': "", 'time': ""},
    {'subject': 'MIS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'TNS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'BIM', 'date': "", 'room': "", 'time': ""},
    {'subject': 'PAPS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'VVSB', 'date': "", 'room': "", 'time': ""},
    {'subject': 'F', 'date': "", 'room': "", 'time': ""},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: list_of_exams
                  .map(
                    (exam) => ExamTile(
                      subject: exam['subject'] ?? '',
                      date: exam['date'] ?? '',
                    ),
                  )
                  .toList(),
            ),
          ),
          TotalExamNumber(exam_count: list_of_exams.length),
        ],
      ),
    );
  }
}
