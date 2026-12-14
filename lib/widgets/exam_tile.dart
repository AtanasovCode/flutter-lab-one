import "package:material_ui/material_ui.dart";

class ExamTile extends StatelessWidget {
  const ExamTile({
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
    return Card(
      color: Colors.black,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column( // flexDirection: 'column'
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 64, // gap: 32
          children: [
            // top left
            Text(time.isEmpty ? '—' : time),

            Text(
              subject,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            // bottom left and bottom right
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date.isEmpty ? '—' : date),
                Text(room.isEmpty ? '—' : room),
              ],
            ),
          ],
        ),
      ),
    );
  }
}