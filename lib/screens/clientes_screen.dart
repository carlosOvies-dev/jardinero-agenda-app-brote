import 'package:brote/models/cliente_con_rutinarias.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/screens/cliente_form_screen.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/widgets/clientes/cliente_buscador_bar.dart';
import 'package:brote/widgets/clientes/cliente_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ClientesScreen extends StatelessWidget {
  const ClientesScreen({super.key});

  static final _ubicacionService = UbicacionService();

  void _abrirFormulario(BuildContext context, [ClienteConRutinarias? cliente]) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ClienteFormScreen(clienteExistente: cliente),
      ),
    );
  }

  Future<void> _abrirEnMaps(
    BuildContext context,
    ClienteConRutinarias item,
  ) async {
    final c = item.cliente;
    final ok = await _ubicacionService.abrirEnGoogleMaps(
      latitud: c.latitud,
      longitud: c.longitud,
      direccion: c.direccion,
    );
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir Google Maps.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<ClientesProvider, TareasProvider>(
        builder: (context, clientesProv, tareasProv, _) {
          if (clientesProv.cargando) {
            return const Center(child: CircularProgressIndicator());
          }

          final todos = clientesProv.clientes;
          if (todos.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🏡', style: TextStyle(fontSize: 48)),
                    const SizedBox(height: 12),
                    Text(
                      'Aún no tienes clientes',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Añade tus clientes con foto de la casa, ubicación y tareas habituales.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            );
          }

          final mapaTareas = {
            for (final item in tareasProv.tareas)
              item.tarea.id: '${item.tarea.icono}${item.tarea.nombre}',
          };
          final filtrados = clientesProv.clientesFiltrados;

          return Column(
            children: [
              ClienteBuscadorBar(
                valorInicial: clientesProv.busqueda,
                onChanged: clientesProv.actualizarBusqueda,
              ),
              Expanded(
                child: filtrados.isEmpty
                    ? Center(
                        child: Text(
                          'No hay clientes para "\${clientesProv.busqueda}".',
                          style: const TextStyle(color: Colors.black54),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                        itemCount: filtrados.length,
                        itemBuilder: (context, index) {
                          final item = filtrados[index];
                          final c = item.cliente;
                          final etiquetas = item.rutinarias
                              .map((r) => mapaTareas[r.tareaId])
                              .whereType<String>()
                              .toList();
                          final tieneUbicacion =
                              (c.latitud != null && c.longitud != null) ||
                                  (c.direccion != null &&
                                      c.direccion!.trim().isNotEmpty);

                          return ClienteCard(
                            item: item,
                            etiquetasRutinarias: etiquetas,
                            onTap: () => _abrirFormulario(context, item),
                            onAbrirMaps: tieneUbicacion
                                ? () => _abrirEnMaps(context, item)
                                : null,
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}