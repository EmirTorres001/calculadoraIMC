import 'package:flutter/material.dart'; // Importa la librería principal de Flutter

void main() {
  runApp(MyApp()); // Función principal que inicia la aplicación
}

//principal :d
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora IMC',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Calculadora IMC'),
          leading: Icon(Icons.calculate),
          backgroundColor: Colors.deepPurple,
        ),
        body: calculadoraIMC(), // Cuerpo de la app
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class calculadoraIMC extends StatefulWidget {
  const calculadoraIMC({super.key});
  @override
  State<calculadoraIMC> createState() => _calculadoraIMCState();
}

class _calculadoraIMCState extends State<calculadoraIMC> {
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();

  double? resultado;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            TextFormField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Peso (kg)'),
            ),
            SizedBox(height: 16),
            TextFormField(
              controller: alturaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Altura (cm)'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                double peso = double.parse(pesoController.text);
                double altura = double.parse(alturaController.text) / 100;
                double imc = peso / (altura * altura);
                setState(() {
                  resultado = imc;
                });
              },
              child: Text('Calcular IMC'),
            ),
            SizedBox(height: 20),
            if (resultado != null)
              Text(
                'Tu IMC es: ${resultado!.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
