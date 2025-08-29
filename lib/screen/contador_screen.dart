import 'package:flutter/material.dart';

class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});

  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {
  int contador = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Contador", style: TextStyle(fontSize: 14)),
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
          setState(() {
            contador++;
          });
        },
      ),
    );
  }
}
