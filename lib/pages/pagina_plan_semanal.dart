// lib/pages/pagina_plan_semanal.dart

import 'package:flutter/material.dart';                    // Widgets básicos de Flutter.
import 'package:provider/provider.dart';                   // Para escuchar al ProveedorPlanSemanal.
import '../providers/proveedor_plan_semanal.dart';         // Proveedor del plan semanal (Ejercicio 2).
import '../models/recipe.dart';                            // Modelo Recipe, para el tipo de las recetas.

// -----------------------------------------------------------------------------
// PÁGINA: Plan semanal
// Esta pantalla muestra los 7 días de la semana y las recetas asignadas a cada día.
//
// EJERCICIO 3: debéis completar el código siguiendo los TODO numerados.
// -----------------------------------------------------------------------------
class PaginaPlanSemanal extends StatelessWidget {
  const PaginaPlanSemanal({super.key});

  @override
  Widget build(BuildContext context) {
     // Día de hoy como DiaSemana (1 = lunes → indice 0).
    final DiaSemana diaDeHoy =
        DiaSemana.values[DateTime.now().weekday - 1];
    return Scaffold(
      // AppBar con el título de la pantalla.
      appBar: AppBar(
        title: const Text('Plan semanal'),
      ),

      // Usamos Consumer para escuchar los cambios del ProveedorPlanSemanal.
      body: Consumer<ProveedorPlanSemanal>(
        builder: (context, proveedorPlanSemanal, _) {
          // TODO 1 (fácil):
          // Obtener la lista de días de la semana a partir del enum DiaSemana.
          // Pista: DiaSemana.values devuelve todos los valores del enum.
          //
          // Sustituye la línea inferior por el código correcto.
          final List<DiaSemana> listaDias = DiaSemana.values;
          

          // ListView.builder para pintar una tarjeta (Card) por cada día.
          return ListView.builder(
            itemCount: listaDias.length,
            itemBuilder: (context, indice) {
              final DiaSemana dia = listaDias[indice];

              // ¿Es el día de hoy?
              final bool esHoy = dia == diaDeHoy;

              // Obtenemos las recetas asociadas a este día desde el provider.
              // El mapa planSemanal tiene como clave un DiaSemana y como valor
              // la lista de Recipe de ese día.
              final List<Recipe> recetasDia =
                  proveedorPlanSemanal.planSemanal[dia] ?? [];
                  

              // TODO 2:
              // Obtener el texto legible para el día (Lunes, Martes, etc.)
              // Usando el mapa etiquetasDiasSemana definido en proveedor_plan_semanal.dart
              //
              // Sustituye esta línea por:
              // final String etiquetaDia = ...;
              final String etiquetaBase = etiquetasDiasSemana[dia]!;
              final String etiquetaDia =
                  esHoy ? '$etiquetaBase (Hoy)' : etiquetaBase;
              

              // TODO 3 (importante):
              // Construir la tarjeta (Card) que muestra:
              //  - El nombre del día con un icono de calendario.
              //  - Si no hay recetas → un texto "Sin recetas planificadas para este día".
              //  - Si hay recetas → una lista de ListTile con:
              //       * título de la receta
              //       * un IconButton con icono delete para eliminarla del día
              //
              // La lógica de mostrar la lista de recetas la delegamos a un método
              // privado para que el código quede más ordenado: _construirContenidoDia.
              return Card(
                color: esHoy ? Colors.orange.shade50 : null,
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cabecera con icono + nombre del día.
                      Row(
                        children: [
                          const Icon(Icons.calendar_today),
                          const SizedBox(width: 8),
                          Text(
                            etiquetaDia,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Método que vosotros debéis implementar.
                      _construirContenidoDia(
                        context,
                        proveedorPlanSemanal,
                        dia,
                        recetasDia,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // MÉTODO PRIVADO: construir el contenido de un día (lista de recetas o texto vacío)
  //
  // EJERCICIO 3:
  //   Debéis implementar este método siguiendo los TODO.
  //   Devolverá un widget:
  //    - Si no hay recetas → un Text en cursiva y gris.
  //    - Si hay recetas   → un Column con un ListTile por receta.
  // ---------------------------------------------------------------------------
  Widget _construirContenidoDia(
    BuildContext context,
    ProveedorPlanSemanal proveedorPlanSemanal,
    DiaSemana dia,
    List<Recipe> recetasDia,
    
  ) {
    // TODO 4:
    // Comprobar si la lista recetasDia está vacía.
    // Si está vacía, devolver un widget Text con el mensaje:
    //   "Sin recetas planificadas para este día"
    // con estilo en cursiva (FontStyle.italic) y color gris.
    //
    // Ejemplo orientativo:
    //   return const Text(
    //     'Sin recetas planificadas para este día',
    //     style: TextStyle(
    //       fontStyle: FontStyle.italic,
    //       color: Colors.grey,
    //     ),
    //   );
    //
    // ¡OJO! No olvides el return.
    if (recetasDia.isEmpty) {
      return const Text(
        'Sin recetas planificadas para este día',
        style: TextStyle(
          fontStyle: FontStyle.italic,
          color: Colors.grey,
        ),
      );
    }

    final List<Recipe> desayunos = recetasDia    // Filtrar recetas por categoría
        .where((r) => r.category == 'Desayuno')
        .toList();
    final List<Recipe> comidas = recetasDia
        .where((r) => r.category == 'Comida')    
        .toList();
    final List<Recipe> cenas = recetasDia
        .where((r) => r.category == 'Cena')
        .toList();

        // Vamos construyendo la lista de widgets en orden.
    final List<Widget> children = [];

    void agregarSeccion(String titulo, List<Recipe> lista) {
      if (lista.isEmpty) return;

       children.add(
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(
            titulo,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

            for (final receta in lista) {
        children.add(
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(receta.title),
             subtitle: receta.price != null
                ? Text('Coste aprox.: ${receta.price!.toStringAsFixed(2)} €')  // Mostrar coste si existe
                : null,
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                proveedorPlanSemanal.eliminarRecetaDeDia(dia, receta);
              },
            ),
          ),
        );
      }
    }

    agregarSeccion('Desayuno', desayunos);  // Agregar sección de Desayuno
    agregarSeccion('Comida', comidas);   // Agregar sección de Comida
    agregarSeccion('Cena', cenas);     // Agregar sección de Cena


    // TODO 5:
    // Si SÍ hay recetas:
    //   - Devolver un Column
    //   - Dentro del children: mapear cada Recipe de recetasDia a un ListTile:
    //       * title: Text(receta.title)
    //       * trailing: IconButton con icono Icons.delete
    //           - onPressed: llamar a proveedorPlanSemanal.eliminarRecetaDeDia(dia, receta);
    //
    // Pista:
    //   Column(
    //     children: recetasDia.map((receta) {
    //       return ListTile(
    //         ...
    //       );
    //     }).toList(),
    //   );
    //
     return Column(
    crossAxisAlignment: CrossAxisAlignment.start,     // Alineamos al inicio (izquierda)
    children: children,
  );
} 
}
