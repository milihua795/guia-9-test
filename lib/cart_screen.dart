import 'package:flutter/material.dart';
import 'cart.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Cart cart = Cart();
  final TextEditingController controller = TextEditingController();
  String explanation = "";

  void addItem() {
    final text = controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        explanation = "❌ Debes ingresar un producto.";
      });
      return;
    }
    setState(() {
      cart.addItem(text);
      explanation =
          "Agregado: '$text'\nCarrito: ${cart.getItems().join(", ")}\nTotal de ítems: ${cart.getItemCount()}";
      controller.clear();
    });
  }

  void removeItem() {
    final text = controller.text.trim();
    if (text.isEmpty) {
      setState(() {
        explanation = "❌ Debes ingresar un producto para eliminar.";
      });
      return;
    }
    if (!cart.getItems().contains(text)) {
      setState(() {
        explanation = "'$text' no está en el carrito.";
      });
      return;
    }
    setState(() {
      cart.removeItem(text);
      explanation =
          "Eliminado: '$text'\nCarrito: ${cart.getItems().join(", ")}\nTotal de ítems: ${cart.getItemCount()}";
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Carrito de Compras"),
        backgroundColor: Colors.blue.shade400,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: controller,
            style: const TextStyle(color: Colors.black87),
            decoration: InputDecoration(
              labelText: "Ingrese un producto",
              filled: true,
              fillColor: Colors.lightBlue.shade50,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: addItem,
                  child: const Text("Agregar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade400,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: removeItem,
                  child: const Text("Eliminar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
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
                    const Text("Carrito actual:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(cart.getItems().join(", ")),
                    const SizedBox(height: 5),
                    Text("Total de ítems: ${cart.getItemCount()}",
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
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
