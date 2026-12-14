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
      color: const Color.fromARGB(255, 57, 54, 54),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
                  child: Text(time.isEmpty ? '—' : time),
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
                      child: Text(date.isEmpty ? '—' : date),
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
                      child: Text(room.isEmpty ? '—' : room),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
