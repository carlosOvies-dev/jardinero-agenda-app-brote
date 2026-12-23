import 'dart:io';

import 'package:brote/models/cliente_con_rutinarias.dart';
import 'package:material_ui/material_ui.dart';

class ClienteCard extends StatelessWidget {
  final ClienteConRutinarias item;
  final List<String> etiquetasRutinarias;
  final VoidCallback onTap;
  final VoidCallback? onAbrirMaps;

  const ClienteCard({
    super.key,
    required this.item,
    required this.etiquetasRutinarias,
    required this.onTap,
    this.onAbrirMaps,
  });

  Widget _buildMiniatura(BuildContext context) {
    final path = item.cliente.fotoCasaPath;
    final tieneFoto =
        path != null && path.isNotEmpty && File(path).existsSync();

    if (tieneFoto) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          File(path),
          width: 58,
          height: 58,
          fit: BoxFit.cover,
        ),
      );
    }

    final colorPrimario = Theme.of(context).colorScheme.primary;
    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: colorPrimario.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.home_outlined,
        color: colorPrimario,
        size: 28,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = item.cliente;
    final theme = Theme.of(context);
    final tieneDireccion = c.direccion != null && c.direccion!.isNotEmpty;
    final tieneTelefono = c.telefono != null && c.telefono!.isNotEmpty;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _buildMiniatura(context),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (tieneDireccion) ...[
                      const SizedBox(height: 2),
                      Text(
                        c.direccion!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.black87,
                        ),
                      ),
                    ] else if (tieneTelefono) ...[
                      const SizedBox(height: 2),
                      Text(
                        c.telefono!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                    ],
                    if (etiquetasRutinarias.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        etiquetasRutinarias.join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onAbrirMaps != null) ...[
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  onPressed: onAbrirMaps,
                  tooltip: 'Cómo llegar en Google Maps',
                  icon: const Icon(Icons.directions),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}