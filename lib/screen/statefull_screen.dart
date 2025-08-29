import 'package:flutter/material.dart';

class StateFul extends StatefulWidget {
  const StateFul({super.key});

  @override
  State<StateFul> createState() => _StateFulState();
}

class _StateFulState extends State<StateFul> {
  TextEditingController numero1 = TextEditingController();
  TextEditingController numero2 = TextEditingController();
  TextEditingController numero3 = TextEditingController();
  TextEditingController numero4 = TextEditingController();
  TextEditingController numero5 = TextEditingController();
  int? resultado;

  @override
  Widget build(BuildContext context) {
    //aca se trabaja con variables locales
    int contador = 0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: Text(
          "CALCULADORA UNIFRANZ",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                "Ingresar los numeros Correspondientes",
                style: TextStyle(fontSize: 14),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: numero1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "ingrese el primer numero",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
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
            ElevatedButton(
              onPressed: () {
                setState(() {
                  int n1 = int.tryParse(numero1.text) ?? 0;
                  int n2 = int.tryParse(numero2.text) ?? 0;
                  resultado = n1 * n2;
                });
              },
              child: Text("calcular"),
            ),
            if (resultado != null)
              Text("el resultado de la multiplicacion es:$resultado"),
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
