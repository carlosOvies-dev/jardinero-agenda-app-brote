import 'package:brote/core/routes.dart';
import 'package:brote/models/models.dart';
import 'package:brote/providers/clientes_provider.dart';
import 'package:brote/providers/tareas_provider.dart';
import 'package:brote/services/ubicacion_service.dart';
import 'package:brote/theme/theme.dart';
import 'package:brote/widgets/clientes/cliente_buscador_bar.dart';
import 'package:brote/widgets/clientes/cliente_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ClientesScreen extends StatelessWidget {
  const ClientesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _ContenidoClientes(),
    );
  }
}

class _ContenidoClientes extends StatelessWidget {
  const _ContenidoClientes();

  static final _ubicacionService = UbicacionService();

  void _abrirFormulario(BuildContext context, [ModelCliente? cliente]) {
    Navigator.of(context).pushNamed(
      AppRoutes.clienteForm,
      arguments: cliente,
    );
  }

  Future<void> _abrirEnMaps(
    BuildContext context,
    ModelCliente cliente,
  ) async {
    final ok = await _ubicacionService.abrirEnGoogleMaps(
      latitud: cliente.latitud,
      longitud: cliente.longitud,
      direccion: cliente.direccion,
    );
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir Google Maps.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final clientesProv = Provider.of<ClientesProvider>(context);
    final tareasProv = Provider.of<TareasProvider>(context);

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
                style: TextStyle(color: AppColors.textoSecundario),
              ),
            ],
          ),
        ),
      );
    }

    final mapaTareas = {
      for (final tarea in tareasProv.tareas)
        tarea.id: '${tarea.icono} ${tarea.nombre}',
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
                    'No hay clientes para "${clientesProv.busqueda}".',
                    style: const TextStyle(color: AppColors.textoSecundario),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                  itemCount: filtrados.length,
                  itemBuilder: (context, index) {
                    final cliente = filtrados[index];
                    final etiquetas = cliente.rutinarias
                        .map((r) => mapaTareas[r.tareaId])
                        .whereType<String>()
                        .toList();
                    final tieneUbicacion =
                        (cliente.latitud != null &&
                                cliente.longitud != null) ||
                            (cliente.direccion != null &&
                                cliente.direccion!.trim().isNotEmpty);

                    return ClienteCard(
                      cliente: cliente,
                      etiquetasRutinarias: etiquetas,
                      onTap: () => _abrirFormulario(context, cliente),
                      onAbrirMaps: tieneUbicacion
                          ? () => _abrirEnMaps(context, cliente)
                          : null,
                    );
                  },
                ),
        ),
      ],
    );
  }
}