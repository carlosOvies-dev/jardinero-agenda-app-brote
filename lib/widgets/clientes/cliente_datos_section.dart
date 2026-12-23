import 'package:material_ui/material_ui.dart';

class ClienteDatosSection extends StatelessWidget {
  final TextEditingController nombreCtrl;
  final TextEditingController telefonoCtrl;
  final TextEditingController direccionCtrl;
  final TextEditingController notasCtrl;

  const ClienteDatosSection({
    super.key,
    required this.nombreCtrl,
    required this.telefonoCtrl,
    required this.direccionCtrl,
    required this.notasCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('2. DATOS DEL CLIENTE', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 10),
        TextFormField(
          controller: nombreCtrl,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Nombre *',
            hintText: 'Ej. Paco García',
            prefixIcon: Icon(Icons.person_outline),
            border: OutlineInputBorder(),
          ),
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Introduce el nombre' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: telefonoCtrl,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Teléfono',
            hintText: 'Ej. 600 123 456',
            prefixIcon: Icon(Icons.phone_outlined),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: direccionCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Dirección o zona',
            hintText: 'Ej. Lugar de Obre, casa azul',
            prefixIcon: Icon(Icons.place_outlined),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: notasCtrl,
          textCapitalization: TextCapitalization.sentences,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Notas de acceso o finca',
            hintText: 'Ej. Entrar por el portalón verde, perro suelto...',
            alignLabelWithHint: true,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}