import "package:material_ui/material_ui.dart";

class TotalExamNumber extends StatelessWidget {
  const TotalExamNumber({super.key, required this.exam_count});

  final int exam_count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text("Вкупно испити: $exam_count"),
    );
  }
}