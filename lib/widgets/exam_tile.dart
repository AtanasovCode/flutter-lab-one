import "package:material_ui/material_ui.dart";

import "../pages/exam_details_page.dart";

class ExamTile extends StatelessWidget {
  const ExamTile({
    super.key,
    required this.subject,
    required this.date,
    required this.rooms,
    required this.isExamPassed
  });

  final String subject;
  final DateTime date;
  final List<String> rooms;
  final bool isExamPassed;

  String two(int n) => n.toString().padLeft(2, "0");

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isExamPassed ? const Color.fromARGB(255, 39, 37, 37) : const Color.fromARGB(255, 66, 63, 63),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.white),
        borderRadius: BorderRadius.circular(22)
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ExamDetailsPage(
                subject: subject,
                date: date,
                rooms: rooms,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            // flexDirection: 'column'
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 64, // gap: 32
            children: [
              // top left
              Row(
                children: [
                  Icon(
                    Icons.lock_clock,
                    size: 20,
                    color: Colors.blueGrey,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Text("${two(date.hour)}:${two(date.minute)}"),
                  ),
                ],
              ),

              Text(
                subject,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              // bottom left and bottom right
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month,
                        size: 20,
                        color: const Color.fromARGB(255, 161, 150, 150),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Text("${two(date.day)}-${two(date.month)}-${date.year}"),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.meeting_room,
                        size: 20,
                        color: const Color.fromARGB(255, 161, 150, 150),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Text(rooms.isEmpty ? '—' : rooms.join(", ")),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}