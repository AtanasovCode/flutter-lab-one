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


  String getTimeUntilExam() {
    if(date.isEmpty || time.isEmpty) return "null";

    final examStartTime = time.split(" - ").first.trim(); // get '13:00' if the time is '13:00 - 13:30'
    final [startHour, endHour] = examStartTime.split(":");

    final [day, month, year] = date.split("-");

    final examStart = DateTime(
      int.parse(year),
      int.parse(month),
      int.parse(day),
      int.parse(startHour),
      int.parse(endHour)
    );

    final difference = examStart.difference(DateTime.now());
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
            Text("Датум: ${date.isEmpty ? '—' : date}"),
            Text("Време: ${time.isEmpty ? '—' : time}"),
            Text("Просторија: ${room.isEmpty ? '—' : room}"),
            Text(getTimeUntilExam())
          ],
        ),
      ),
    );
  }
}
