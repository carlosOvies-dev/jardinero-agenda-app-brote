import 'package:material_ui/material_ui.dart';

class ClienteUbicacionSection extends StatelessWidget {
  final double? latitud;
  final double? longitud;
  final bool cargandoGps;
  final bool extrayendoEnlace;
  final TextEditingController enlaceCtrl;
  final VoidCallback onObtenerGpsActual;
  final VoidCallback onExtraerDeEnlace;
  final VoidCallback onProbarEnMaps;
  final VoidCallback onLimpiarUbicacion;

  const ClienteUbicacionSection({
    super.key,
    required this.latitud,
    required this.longitud,
    required this.cargandoGps,
    required this.extrayendoEnlace,
    required this.enlaceCtrl,
    required this.onObtenerGpsActual,
    required this.onExtraerDeEnlace,
    required this.onProbarEnMaps,
    required this.onLimpiarUbicacion,
  });

  bool get _tieneCoordenadas => latitud != null && longitud != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ocupado = cargandoGps || extrayendoEnlace;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('3. UBICACIÓN GPS', style: theme.textTheme.labelLarge),
        const SizedBox(height: 10),
        if (_tieneCoordenadas)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.gps_fixed, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Coordenadas guardadas',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${latitud!.toStringAsFixed(5)}, ${longitud!.toStringAsFixed(5)}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Probar en Google Maps',
                  onPressed: onProbarEnMaps,
                  icon: const Icon(Icons.directions),
                ),
                IconButton(
                  tooltip: 'Quitar coordenadas',
                  onPressed: onLimpiarUbicacion,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: ocupado ? null : onObtenerGpsActual,
            icon: cargandoGps
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.my_location),
            label: Text(
              cargandoGps
                  ? 'Obteniendo ubicación...'
                  : 'Usar mi ubicación actual',
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                controller: enlaceCtrl,
                decoration: const InputDecoration(
                  labelText: 'Enlace de Google Maps o coordenadas',
                  hintText: 'Pega aquí el enlace de WhatsApp...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 56,
              child: FilledButton.tonal(
                onPressed: ocupado ? null : onExtraerDeEnlace,
                child: extrayendoEnlace
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Leer'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}