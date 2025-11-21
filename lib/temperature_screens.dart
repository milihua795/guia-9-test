import 'package:flutter/material.dart';
import 'temperature_converter.dart';

class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({super.key});

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  final converter = TemperatureConverter();
  final TextEditingController controller = TextEditingController();

  String result = "";
  String explanation = "";
  bool toFahrenheit = true;

  void convert() {
    final input = double.tryParse(controller.text);
    if (input == null) {
      setState(() {
        result = "❌ Número inválido";
        explanation = "";
      });
      return;
    }
    if (toFahrenheit) {
      final calc = converter.celsiusToFahrenheit(input);
      setState(() {
        result = "$calc °F";
        explanation = "Cálculo: ($input × 9/5) + 32 = $calc";
      });
    } else {
      final calc = converter.fahrenheitToCelsius(input);
      setState(() {
        result = "$calc °C";
        explanation = "Cálculo: ($input - 32) × 5/9 = $calc";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conversor de Temperatura"),
        backgroundColor: Colors.blue.shade400,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              labelText: "Ingresa la temperatura",
              filled: true,
              fillColor: Colors.lightBlue.shade50,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            color: Colors.blue.shade50,
            child: SwitchListTile(
              title: Text(
                toFahrenheit ? "Convertir °C → °F" : "Convertir °F → °C",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
              value: toFahrenheit,
              onChanged: (v) => setState(() => toFahrenheit = v),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: convert,
            child: const Text("Convertir"),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade400,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16))),
          ),
          const SizedBox(height: 20),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            color: Colors.lightBlue.shade50,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Resultado:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Text(result, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 10),
                    const Text("Explicación:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(explanation),
                  ]),
            ),
          ),
        ],
      ),
    );
  }
}
