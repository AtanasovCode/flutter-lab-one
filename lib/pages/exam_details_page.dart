
import "package:material_ui/material_ui.dart";

class ExamDetailsPage extends StatelessWidget {
  const ExamDetailsPage({
    super.key,
    required this.subject,
    required this.date,
    required this.rooms,
  });

  final String subject;
  final DateTime date;
  final List<String> rooms;

  String two(int n) => n.toString().padLeft(2, "0");

  String formatDate(DateTime date) {
    return "${two(date.day)}-${two(date.month)}-${date.year}";
  }

  String formatTime(DateTime date) {
    return "${two(date.hour)}:${two(date.minute)}";
  }

  String getTimeUntilExam() {
    final difference = date.difference(DateTime.now());
    if (difference.isNegative) return "Испитот е поминат";

    final days = difference.inDays;
    final fullHours = difference.inHours;
    final finalHours = fullHours - days * 24;

    return "$days дена, $finalHours часа.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(subject)),
      body: Padding(
        padding: EdgeInsets.only(top: 64),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text(
                subject,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Table(
                border: TableBorder.all(
                  color: Colors.white,
                  width: 1,
                ),
                children: [
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("Датум:"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(formatDate(date)),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("Време:"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(formatTime(date)),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("Просторија:"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(rooms[0]),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("Преостанато време:"),
                      ),
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(getTimeUntilExam()),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
