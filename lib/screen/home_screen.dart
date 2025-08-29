import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  // variables o propiedades
  @override
  Widget build(BuildContext context) {
    int contador = 0;
    return Scaffold(
      appBar: AppBar(
        title: Text("Widget StateLess", style: TextStyle(fontSize: 14)),
        elevation: 12,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Contador", style: TextStyle(fontSize: 14)),
            Text("$contador"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add_chart_outlined),
        onPressed: () {
          contador++;
          print("$contador");
        },
      ),
    );
  }
}
