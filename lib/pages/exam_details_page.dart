import "package:material_ui/material_ui.dart";

class ExamDetailsPage extends StatelessWidget {
  const ExamDetailsPage({
    super.key,
    required this.subject,
    required this.date,
    required this.room,
    required this.time,
  });

  final String subject;
  final String date;
  final String room;
  final String time;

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
            Text("Датум: ${date.isEmpty ? '—' : date}"),
            Text("Време: ${time.isEmpty ? '—' : time}"),
            Text("Просторија: ${room.isEmpty ? '—' : room}"),
          ],
        ),
      ),
    );
  }
}