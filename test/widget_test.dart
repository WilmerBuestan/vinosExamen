import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:examen_grupo1/logica.dart'; // Asegúrate que el nombre del proyecto sea correcto
import 'package:examen_grupo1/screens/ejercicio1_screen.dart'; // Importamos pantallas
import 'package:examen_grupo1/screens/ejercicio2_screen.dart';

void main() {

  // --- GRUPO 1: PRUEBAS UNITARIAS (Lógica pura) ---
  group('Pruebas Unitarias - Lógica Manual', () {

    // Caso 1: Uva Tipo A, Tamaño 1 (+0.20)
    test('Uva A1 debe sumar 0.20 al precio', () {
      // Datos: 100 kilos, precio base 1.00
      final resultado = LogicaExamen.calcularGananciaUva(100, 1.00, 'A', '1');
      // Esperamos: Precio final 1.20, Ganancia 120.00
      expect(resultado[0], 1.20);
      expect(resultado[1], 120.00);
    });

    // Caso 2: Uva Tipo B, Tamaño 2 (-0.50)
    test('Uva B2 debe restar 0.50 al precio', () {
      // Datos: 100 kilos, precio base 1.00
      final resultado = LogicaExamen.calcularGananciaUva(100, 1.00, 'B', '2');
      // Esperamos: Precio final 0.50, Ganancia 50.00
      expect(resultado[0], 0.50);
      expect(resultado[1], 50.00);
    });

    // Caso 3: Palíndromo Verdadero
    test('Palabra "Ana" debe ser True', () {
      expect(LogicaExamen.esPalindromo("Ana"), true);
    });

    // Caso 4: Palíndromo Falso
    test('Palabra "Hola" debe ser False', () {
      expect(LogicaExamen.esPalindromo("Hola"), false);
    });
  });

  // --- GRUPO 2: PRUEBAS DE WIDGET (Interfaz visual) ---
  group('Pruebas de Widget - Interfaz', () {

    testWidgets('Ejercicio 2: Escribir palabra y ver resultado', (WidgetTester tester) async {
      // 1. Cargar la pantalla
      await tester.pumpWidget(const MaterialApp(home: Ejercicio2Screen()));

      // 2. Encontrar el campo de texto y escribir "Oso"
      await tester.enterText(find.byType(TextField), 'Oso');

      // 3. Encontrar el botón y pulsarlo
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump(); // Esperar a que la app procese (re-render)

      // 4. Verificar que aparezca el texto "ES PALÍNDROMA"
      expect(find.text('ES PALÍNDROMA'), findsOneWidget);
    });
  });
}