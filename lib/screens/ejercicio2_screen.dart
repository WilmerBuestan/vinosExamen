import 'package:flutter/material.dart';
import '../logica.dart'; // <--- AQUÍ IMPORTAMOS LA LÓGICA

class Ejercicio2Screen extends StatefulWidget {
  const Ejercicio2Screen({super.key});

  @override
  State<Ejercicio2Screen> createState() => _Ejercicio2ScreenState();
}

class _Ejercicio2ScreenState extends State<Ejercicio2Screen> {
  final TextEditingController _palabraController = TextEditingController();

  // Variables de estado
  bool? _esPalindromo;
  String _textoNormal = "";
  String _textoInvertido = "";

  void _verificarPalindromo() {
    String entradaOriginal = _palabraController.text;

    if (entradaOriginal.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor ingresa una palabra')),
      );
      return;
    }

    // Limpieza básica
    String textoLimpio = entradaOriginal.toLowerCase().replaceAll(' ', '');

    // Generamos la invertida MANUALMENTE solo para mostrarla en pantalla (Visual)
    String invertidaManual = "";
    for (int i = textoLimpio.length - 1; i >= 0; i--) {
      invertidaManual += textoLimpio[i];
    }

    // ---------------------------------------------------------
    // AQUÍ ESTÁ EL CAMBIO: USAMOS LA LÓGICA EXTERNA
    // ---------------------------------------------------------
    bool resultadoLogica = LogicaExamen.esPalindromo(entradaOriginal);
    // ---------------------------------------------------------

    // Actualización
    setState(() {
      _textoNormal = textoLimpio;
      _textoInvertido = invertidaManual;
      _esPalindromo = resultadoLogica;
    });

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador: Palabras'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Verificador de Palabras',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            TextField(
              controller: _palabraController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Ingresa una palabra',
                hintText: 'Ej: Anita lava la tina',
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: const RoundedRectangleBorder(
                    side: BorderSide(color: Colors.black),
                  )
              ),
              onPressed: _verificarPalindromo,
              child: const Text('VERIFICAR', style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 40),

            // Resultado Visual
            if (_esPalindromo != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                        color: _esPalindromo! ? Colors.green : Colors.red,
                        width: 2
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          blurRadius: 5,
                          offset: const Offset(2, 2)
                      )
                    ]
                ),
                child: Column(
                  children: [
                    const Text('RESULTADO:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Orden normal:", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(_textoNormal, style: const TextStyle(fontSize: 16)),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Orden contrario:", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(_textoInvertido, style: const TextStyle(fontSize: 16)),
                      ],
                    ),

                    const SizedBox(height: 20),

                    if (_esPalindromo == true)
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 40),
                          SizedBox(width: 10),
                          Text("ES PALÍNDROMA", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                        ],
                      )
                    else
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.cancel, color: Colors.red, size: 40),
                          SizedBox(width: 10),
                          Text("NO LO ES", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                        ],
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}