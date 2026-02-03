import 'package:flutter/material.dart';
import '../logica.dart'; // <--- AQUÍ IMPORTAMOS LA LÓGICA QUE CREAMOS

class Ejercicio1Screen extends StatefulWidget {
  const Ejercicio1Screen({super.key});

  @override
  State<Ejercicio1Screen> createState() => _Ejercicio1ScreenState();
}

class _Ejercicio1ScreenState extends State<Ejercicio1Screen> {
  final TextEditingController _kilosController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();
  String? _tipoSeleccionado;
  String? _tamanoSeleccionado;

  String _resultado = "0.00";
  String _detalle = "";

  void _calcularGanancia() {
    // 1. Validaciones
    if (_kilosController.text.isEmpty ||
        _precioController.text.isEmpty ||
        _tipoSeleccionado == null ||
        _tamanoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor llena todos los campos')),
      );
      return;
    }

    // 2. Obtener datos
    double kilos = double.parse(_kilosController.text);
    double precioInicial = double.parse(_precioController.text);

    // ---------------------------------------------------------
    // AQUÍ ESTÁ EL CAMBIO: USAMOS LA LÓGICA EXTERNA
    // ---------------------------------------------------------
    List<double> resultados = LogicaExamen.calcularGananciaUva(
        kilos,
        precioInicial,
        _tipoSeleccionado!,
        _tamanoSeleccionado!
    );

    double precioFinal = resultados[0];
    double gananciaTotal = resultados[1];
    // ---------------------------------------------------------

    // 3. Actualizar pantalla
    setState(() {
      _resultado = gananciaTotal.toStringAsFixed(2);

      _detalle = """
      ----------------CÁLCULOS----------------
      Precio Inicial:      \$ ${precioInicial.toStringAsFixed(2)}
      Tipo: $_tipoSeleccionado | Tamaño: $_tamanoSeleccionado
      ----------------------------------------
      Precio Final x Kilo: \$ ${precioFinal.toStringAsFixed(2)}
      
      Total = $kilos Kilos  x  \$ ${precioFinal.toStringAsFixed(2)}
      """;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 1: Uva'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text(
              'Cálculo de Ganancia',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _kilosController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Kilos de Uva'),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Tipo (A/B)'),
                    items: ['A', 'B'].map((String value) {
                      return DropdownMenuItem<String>(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (newValue) => setState(() => _tipoSeleccionado = newValue),
                  ),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(labelText: 'Tamaño (1/2)'),
                    items: ['1', '2'].map((String value) {
                      return DropdownMenuItem<String>(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (newValue) => setState(() => _tamanoSeleccionado = newValue),
                  ),
                  TextField(
                    controller: _precioController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Precio Inicial'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: const RoundedRectangleBorder(side: BorderSide(color: Colors.black)),
              ),
              onPressed: _calcularGanancia,
              child: const Text('CALCULAR', style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.attach_money, size: 40),
                      Column(
                        children: [
                          const Text('GANANCIA TOTAL:', style: TextStyle(fontWeight: FontWeight.bold)),
                          Text(
                            _resultado,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 15),
                  if (_detalle.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(10),
                      width: double.infinity,
                      color: Colors.grey[200],
                      child: Text(
                        _detalle,
                        style: const TextStyle(fontFamily: 'Courier', fontSize: 14),
                      ),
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