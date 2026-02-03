import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:examen_grupo1/logica.dart';
import 'package:examen_grupo1/screens/ejercicio1_screen.dart';
import 'package:examen_grupo1/screens/ejercicio2_screen.dart';

void main() {

  // pruebas unitarias
  group('Pruebas Unitarias', () {

    // Uva Tipo A, Tamaño 1 deberia ser +0.20
    test('Uva A1 debe sumar 0.20 al precio', () {
      // Datos: 100 kilos, precio base 1.00
      final resultado = LogicaExamen.calcularGananciaUva(100, 1.00, 'A', '1');
      // Esperamos: Precio final 1.20, Ganancia 120.00
      expect(resultado[0], 1.20);
      expect(resultado[1], 120.00);
    });

    // Uva Tipo B Tamaño 2 (-0.50)
    test('Uva B2 debe restar 0.50 al precio', () {
      // Datos: 100 kilos, precio base 1.00
      final resultado = LogicaExamen.calcularGananciaUva(100, 1.00, 'B', '2');
      // Esperamos: Precio final 0.50, Ganancia 50.00
      expect(resultado[0], 0.50);
      expect(resultado[1], 50.00);
    });

    // PLAIDNROMO QUE SI VALE
    test('Palabra "Ana" debe ser True', () {
      expect(LogicaExamen.esPalindromo("Ana"), true);
    });

    // palindormo malo
    test('Palabra "Hola" debe ser False', () {
      expect(LogicaExamen.esPalindromo("Hola"), false);
    });
  });

  // dos pruebas de interfaz
  group('Pruebas de Widget - Interfaz', () {

    testWidgets('Ejercicio 2: Escribir palabra y ver resultado', (WidgetTester tester) async {
      // si vale cargar la pantalla
      await tester.pumpWidget(const MaterialApp(home: Ejercicio2Screen()));

      // en el campo de texto ponemos oso
      await tester.enterText(find.byType(TextField), 'Oso');

      // boton para pulsa
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump(); // que proecese

      // comprbamos que parezascaa "ES PALÍNDROMA"
      expect(find.text('ES PALÍNDROMA'), findsOneWidget);
    });
  });
}