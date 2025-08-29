import 'package:flutter/material.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  int contador = 0;
  TextEditingController numero1Controller = TextEditingController();
  TextEditingController numero2Controller = TextEditingController();
  int? resultado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora", style: TextStyle(fontSize: 14)),
        elevation: 12,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Contador", style: TextStyle(fontSize: 14)),
            SizedBox(height: 5),
            Text(
              //contador
              "$contador",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            //calculadora
            Text(
              "Calculadora multiplicacion",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: numero1Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: numero2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "ingrese el otro numero",
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int n1 = int.tryParse(numero1Controller.text) ?? 0;
                  int n2 = int.tryParse(numero2Controller.text) ?? 0;
                  resultado = n1 * n2;
                });
              },
              child: Text("Calcular"),
            ),
            SizedBox(height: 10),
            if (resultado != null) Text("resultado: $resultado"),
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
