import 'package:flutter/material.dart';
import 'tax_calculator.dart';

class TaxCalculatorScreen extends StatefulWidget {
  const TaxCalculatorScreen({super.key});

  @override
  State<TaxCalculatorScreen> createState() => _TaxCalculatorScreenState();
}

class _TaxCalculatorScreenState extends State<TaxCalculatorScreen> {
  final TextEditingController priceController = TextEditingController();
  final List<double> prices = [];
  String igvResult = "";
  String totalResult = "";
  String explanation = "";

  final TaxCalculator calc = TaxCalculator();

  void addPrice() {
    final value = double.tryParse(priceController.text);
    if (value == null) {
      setState(() {
        explanation = "❌ Por favor ingresa un número válido.";
      });
      return;
    }
    setState(() {
      prices.add(value);
      priceController.clear();
      explanation = "Precio agregado: $value";
    });
  }

  void calculate() {
    if (prices.isEmpty) {
      setState(() {
        igvResult = "";
        totalResult = "";
        explanation = "Agrega precios primero.";
      });
      return;
    }

    final igv = calc.calculateIGV(prices);
    final total = calc.calculateTotalWithIGV(prices);

    String exp = "";
    for (var p in prices) {
      exp += "$p × 0.18 = ${p * 0.18}\n";
    }
    exp += "Total IGV: $igv\nSubtotal: ${prices.reduce((a, b) => a + b)}\nTotal con IGV: $total";

    setState(() {
      igvResult = "$igv";
      totalResult = "$total";
      explanation = exp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IGV"),
        backgroundColor: Colors.blue.shade400,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              labelText: "Ingrese un precio",
              filled: true,
              fillColor: Colors.lightBlue.shade50,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: addPrice,
            child: const Text("Agregar precio"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade400,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: Colors.lightBlue.shade100,
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Precios ingresados:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(prices.join(", ")),
                  ]),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: calculate,
            child: const Text("Calcular IGV"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade600,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            color: Colors.lightBlue.shade50,
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("IGV: $igvResult",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("Total con IGV: $totalResult",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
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
