import "package:material_ui/material_ui.dart";

class ExamTile extends StatelessWidget {
  const ExamTile({
    super.key,
    required this.subject,
    required this.date,
  }); // ; instead of }

  final String subject;
  final String date;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(subject),
      subtitle: Text(date),
    );
  }
} // the class ends here