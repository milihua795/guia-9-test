import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_prueba/tax_calculator.dart';

void main() {
  group('Pruebas de TaxCalculator', () {
    test('Calcula IGV correctamente', () {
      final calc = TaxCalculator();

      expect(calc.calculateIGV([100]), 18.0);
      expect(calc.calculateIGV([50, 50]), 18.0);
      expect(calc.calculateIGV([250, 250]), 90.0);
    });

    test('Calcula TOTAL con IGV', () {
      final calc = TaxCalculator();

      expect(calc.calculateTotalWithIGV([100]), 118.0);
      expect(calc.calculateTotalWithIGV([50, 50]), 118.0);
      expect(calc.calculateTotalWithIGV([200, 200]), 472.0);
    });
  });
}
