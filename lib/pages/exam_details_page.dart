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

  String getTimeUntilExam() {
    final difference = date.difference(DateTime.now());
    if(difference.isNegative) return "Испитот е поминат";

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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text(subject, style: Theme.of(context).textTheme.headlineSmall),
            Text("Датум: ${two(date.day)}-${two(date.month)}-${date.year}"),
            Text("Време: ${two(date.hour)}:${two(date.minute)}"),
            Text("Просторија: ${rooms.isEmpty ? '—' : rooms.join(", ")}"),
            Text(getTimeUntilExam())
          ],
        ),
      ),
    );
  }
}