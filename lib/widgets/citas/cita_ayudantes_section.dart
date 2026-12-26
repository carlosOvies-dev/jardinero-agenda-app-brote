import 'package:brote/theme/theme.dart';
import 'package:material_ui/material_ui.dart';

class CitaAyudantesSection extends StatelessWidget {
  final bool llevaAyudantes;
  final ValueChanged<bool> onChanged;

  const CitaAyudantesSection({
    super.key,
    required this.llevaAyudantes,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            '4. AYUDANTES',
            style: theme.textTheme.labelLarge,
          ),
          subtitle: const Text('¿Va algún ayudante a este trabajo?'),
          value: llevaAyudantes,
          onChanged: onChanged,
        ),
        if (llevaAyudantes)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.superficieSuave,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.bordeSuave),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.groups_outlined,
                  color: AppColors.textoSecundario,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Aún no hay ayudantes añadidos',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textoSecundario,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}