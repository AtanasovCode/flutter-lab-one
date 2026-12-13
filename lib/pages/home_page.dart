import "package:material_ui/material_ui.dart";

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const list_of_exams = [
    {'subject': 'SP', 'date': ""},
    {'subject': 'OOP', 'date': "", 'room': "", 'time': ""},
    {'subject': 'VVKN', 'date': "", 'room': "", 'time': ""},
    {'subject': 'VP', 'date': "", 'room': "", 'time': ""},
    {'subject': 'EIMT', 'date': "", 'room': "", 'time': ""},
    {'subject': 'MIS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'TNS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'BIM', 'date': "", 'room': "", 'time': ""},
    {'subject': 'PAPS', 'date': "", 'room': "", 'time': ""},
    {'subject': 'VVSB', 'date': "", 'room': "", 'time': ""},
    {'subject': 'F', 'date': "", 'room': "", 'time': ""},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Распоред за испити")),
      body: ListView(
        children: list_of_exams
            .map((exam) => Text(exam["subject"] ?? ""))
            .toList(),
      ),
    );
  }
}
