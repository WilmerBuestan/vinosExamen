// aqui vana  estar las formaulas matematicas para porbar]



class LogicaExamen {

  // Lógica del Ejercicio 1: Uvas
  // Retorna una lista: [PrecioFinal, GananciaTotal]
  static List<double> calcularGananciaUva(double kilos, double precioInicial, String tipo, String tamano) {
    double precioFinal = precioInicial;

    // Condicionales manuales
    if (tipo == 'A') {
      if (tamano == '1') {
        precioFinal = precioInicial + 0.20;
      } else {
        precioFinal = precioInicial + 0.30;
      }
    } else if (tipo == 'B') {
      if (tamano == '1') {
        precioFinal = precioInicial - 0.30;
      } else {
        precioFinal = precioInicial - 0.50;
      }
    }

    double gananciaTotal = kilos * precioFinal;
    return [precioFinal, gananciaTotal];
  }

  // Lógica del Ejercicio 2: Palíndromo
  // Retorna true o false usando ciclos manuales
  static bool esPalindromo(String texto) {
    String limpio = texto.toLowerCase().replaceAll(' ', '');
    String invertida = "";

    // Ciclo repetitivo manual
    for (int i = limpio.length - 1; i >= 0; i--) {
      invertida += limpio[i];
    }

    return limpio == invertida;
  }
}