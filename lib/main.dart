import 'package:material_ui/material_ui.dart';

// theme
import "theme.dart";

// pages
import "pages/home_page.dart";

void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({ super.key });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: appTheme,
      home: const HomePage()
    );
  }
}