import "package:material_ui/material_ui.dart";
import "products_page.dart";


class HomePage extends StatelessWidget {
  const HomePage({ super.key });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const Text("Home")
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductsPage()),
            );
          },
          child: const Text("View Products")
        ),
      )
    );
  }
}