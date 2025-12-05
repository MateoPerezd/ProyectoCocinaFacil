import 'package:flutter/foundation.dart';     // Importamos foundation para poder usar ChangeNotifier.
import '../models/recipe.dart';              // Importamos el modelo de Receta que ya tiene el proyecto.

// Enum para representar los días de la semana de forma tipada.
enum DiaSemana {
  lunes,        // Día 1: lunes.
  martes,       // Día 2: martes.
  miercoles,    // Día 3: miércoles.
  jueves,       // Día 4: jueves.
  viernes,      // Día 5: viernes.
  sabado,       // Día 6: sábado.
  domingo,      // Día 7: domingo.
}

// Mapa auxiliar que convierte el enum DiaSemana en un texto legible en castellano.
const Map<DiaSemana, String> etiquetasDiasSemana = {
  DiaSemana.lunes: 'Lunes',            // Etiqueta para el lunes.
  DiaSemana.martes: 'Martes',          // Etiqueta para el martes.
  DiaSemana.miercoles: 'Miércoles',    // Etiqueta para el miércoles.
  DiaSemana.jueves: 'Jueves',          // Etiqueta para el jueves.
  DiaSemana.viernes: 'Viernes',        // Etiqueta para el viernes.
  DiaSemana.sabado: 'Sábado',          // Etiqueta para el sábado.
  DiaSemana.domingo: 'Domingo',        // Etiqueta para el domingo.
};

// Provider que gestionará el estado del plan semanal.
class ProveedorPlanSemanal extends ChangeNotifier {
  // Mapa privado que guarda, para cada día de la semana, una lista de recetas.
  final Map<DiaSemana, List<Recipe>> _planSemanal = {
    for (final dia in DiaSemana.values) dia: <Recipe>[], // Inicializamos cada día con una lista vacía.
  };

  // Getter público para que la UI pueda leer el plan (no modificarlo directamente).
  Map<DiaSemana, List<Recipe>> get planSemanal => _planSemanal; // Devolvemos el mapa interno.

  // Método para añadir una receta a un día concreto.
  void anadirRecetaADia(DiaSemana dia, Recipe receta) {
    final recetasDia = _planSemanal[dia]!;  // Obtenemos la lista de recetas del día indicado.
    if (!recetasDia.contains(receta)) {     // Comprobamos que la receta no esté ya en la lista.
      recetasDia.add(receta);               // Añadimos la receta a la lista del día.
      notifyListeners();                    // Notificamos a los listeners para redibujar la UI.
    }
  }

  // Método de conveniencia para añadir una receta al día de HOY.
  void anadirRecetaAHoy(Recipe receta) {
    final int numeroDiaSemana = DateTime.now().weekday;  // Obtenemos el día actual (1 = lunes, 7 = domingo).
    final DiaSemana dia = DiaSemana.values[numeroDiaSemana - 1]; // Convertimos ese número en DiaSemana.
    anadirRecetaADia(dia, receta);                       // Reutilizamos el método anterior para añadir la receta.
  }

  // Método para eliminar una receta de un día concreto.
  void eliminarRecetaDeDia(DiaSemana dia, Recipe receta) {
    final recetasDia = _planSemanal[dia]!; // Obtenemos la lista de recetas del día.
    recetasDia.remove(receta);             // Quitamos la receta de esa lista (si está).
    notifyListeners();                     // Notificamos cambios para que la UI se actualice.
  }
}
