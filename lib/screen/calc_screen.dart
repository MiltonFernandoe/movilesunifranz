import 'package:flutter/material.dart';

class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  // variables o propiedades
  TextEditingController numero1 = TextEditingController();
  TextEditingController numero2 = TextEditingController();
  int? resultado;

  @override
  Widget build(BuildContext context) {
    int contador = 0;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 224, 181, 6),
        title: Center(
          child: Text(
            "CALCULADORA DE SUMAS",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        elevation: 12,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Ingrese los valores a Sumar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: numero1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Ingrese el primer numero",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.vertical(),
                  ),
                ),
              ),
            ),
            SizedBox(height: 50),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: numero2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "ingrese el segundo numero",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int n1 = int.tryParse(numero1.text) ?? 0;
                  int n2 = int.tryParse(numero2.text) ?? 0;
                  resultado = n1 + n2;
                });
              },
              child: Text("Calcular"),
            ),
            if (resultado != null) Text("El resultado es: $resultado"),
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
