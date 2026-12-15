
import "package:material_ui/material_ui.dart";

import "../widgets/exam_tile.dart";
import "../widgets/total_exam_number.dart";
import "../models/exam.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  bool checkExamPassed(DateTime date) {
    final now = DateTime.now();
    return date.isBefore(now);
  }

  @override
  Widget build(BuildContext context) {

final sortedExams = [...listOfExams]
  ..sort((a, b) => a.date.compareTo(b.date));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        title: Text("Распоред за испити - 257018")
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
                        subject: exam.subject,
                        date: exam.date,
                        rooms: exam.rooms,
                        isExamPassed: checkExamPassed(exam.date)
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
