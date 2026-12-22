import 'package:material_ui/material_ui.dart';

class PlaceholderTab extends StatelessWidget {
  final String icono;
  final String titulo;
  final String subtitulo;

  const PlaceholderTab({
    super.key,
    required this.icono,
    required this.titulo,
    this.subtitulo = 'Próximamente',
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icono, style: const TextStyle(fontSize: 48)),
          const SizedBox(height: 12),
          Text(
            titulo,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitulo,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}