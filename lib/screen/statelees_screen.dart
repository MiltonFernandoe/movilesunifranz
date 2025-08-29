import 'package:flutter/material.dart';

class StateleesScreen extends StatelessWidget {
  const StateleesScreen({super.key});
  //aqui se trabaja con variable globales
  @override
  Widget build(BuildContext context) {
    //aca se trabaja con variables locales
    int contador = 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Uso de pantallas",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador", style: TextStyle(fontSize: 24)),
            Text("$contador"),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerTop,
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.safety_divider_outlined),
        onPressed: () {
          contador++;
        },
      ),
    );
  }
}
