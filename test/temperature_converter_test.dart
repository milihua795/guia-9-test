import 'package:proyecto_prueba/temperature_converter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_prueba/temperature_converter.dart';

void main() {
  group('Pruebas de TemperatureConverter', () {
    test('Convierte Celsius a Fahrenheit', () {
      final converter = TemperatureConverter();

      expect(converter.celsiusToFahrenheit(0), 32);
      expect(converter.celsiusToFahrenheit(10), 50);
      expect(converter.celsiusToFahrenheit(20), 68);
    });

    test('Convierte Fahrenheit a Celsius', () {
      final converter = TemperatureConverter();

      expect(converter.fahrenheitToCelsius(32), 0);
      expect(converter.fahrenheitToCelsius(50), 10);
      expect(converter.fahrenheitToCelsius(68), 20);
    });
  });
}

