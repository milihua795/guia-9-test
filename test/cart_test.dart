import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_prueba/cart.dart';

void main() {
  group('Pruebas de Cart', () {
    test('Agregar productos', () {
      final cart = Cart();

      cart.addItem("Laptop");
      cart.addItem("Mouse");

      expect(cart.getItemCount(), 2);
      expect(cart.getItems(), ["Laptop", "Mouse"]);
    });

    test('Eliminar productos', () {
      final cart = Cart();

      cart.addItem("Laptop");
      cart.addItem("Mouse");
      cart.removeItem("Laptop");

      expect(cart.getItemCount(), 1);
      expect(cart.getItems(), ["Mouse"]);
    });

    test('Lista vacía al inicio', () {
      final cart = Cart();

      expect(cart.getItemCount(), 0);
      expect(cart.getItems(), []);
    });
  });
}
