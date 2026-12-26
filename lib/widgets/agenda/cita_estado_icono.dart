import 'package:brote/models/models.dart';
import 'package:brote/theme/theme.dart';
import 'package:material_ui/material_ui.dart';

class CitaEstadoIcono extends StatelessWidget {
  final EstadoCitaCalendario estado;
  final Color acento;
  final double size;

  const CitaEstadoIcono({
    super.key,
    required this.estado,
    required this.acento,
    this.size = 16,
  });

  @override
  Widget build(BuildContext context) {
    switch (estado) {
      case EstadoCitaCalendario.pendiente:
        return Icon(
          AppIcons.estadoPendiente,
          size: size,
          color: acento.withValues(alpha: 0.9),
        );
      case EstadoCitaCalendario.terminadaSinCobrar:
        return Icon(
          AppIcons.estadoSinCobrar,
          size: size,
          color: AppColors.ambarIcono,
        );
      case EstadoCitaCalendario.terminadaCobrada:
        return Icon(
          AppIcons.estadoCobrada,
          size: size,
          color: acento,
        );
      case EstadoCitaCalendario.cancelada:
        return Icon(
          AppIcons.estadoCanceladaCompacto,
          size: size,
          color: AppColors.cancelada,
        );
    }
  }
}