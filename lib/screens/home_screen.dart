import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Para cerrar la app

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Appbar simple o null, usaremos el cuerpo para el diseño
      appBar: AppBar(
        title: const Text('Examen Grupo 1'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Título estilo "Caja" como en el dibujo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                'Vinicultores App',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 50),

            // Botón Ejercicio 1 (Uvas)
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.black),
                  ),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  elevation: 5,
                ),
                // Usamos bubble_chart porque parece un racimo de uvas, o local_bar
                icon: const Icon(Icons.bubble_chart, size: 40, color: Colors.purple),
                label: const Text(
                  'Ejercicio 1: Uva',
                  style: TextStyle(fontSize: 20),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/ejercicio1');
                },
              ),
            ),
            const SizedBox(height: 30),

            // Botón Ejercicio 2 (Palíndroma)
            SizedBox(
              width: double.infinity,
              height: 80,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(color: Colors.black),
                  ),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  elevation: 5,
                ),
                icon: const Icon(Icons.search, size: 40, color: Colors.blue),
                label: const Text(
                  'Ejercicio 2: Palíndroma',
                  style: TextStyle(fontSize: 20),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/ejercicio2');
                },
              ),
            ),
          ],
        ),
      ),

      // Barra inferior (Home - Info - Exit)
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Info'),
          BottomNavigationBarItem(icon: Icon(Icons.exit_to_app), label: 'Exit'),
        ],
        onTap: (index) {
          if (index == 0) {
            // Ya estamos en Home
          } else if (index == 2) {
            // Salir de la app
            SystemNavigator.pop();
          }
        },
      ),
    );
  }
}