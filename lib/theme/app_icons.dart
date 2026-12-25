import 'package:material_ui/material_ui.dart';

class AppIcons {
  AppIcons._();

  // Estados de citas
  static const IconData estadoPendiente = Icons.schedule;
  static const IconData estadoSinCobrar = Icons.account_balance_wallet_outlined;
  static const IconData estadoCobrada = Icons.done_all;
  static const IconData estadoCancelada = Icons.cancel_outlined;
  static const IconData estadoCanceladaCompacto = Icons.close;

  // Iconos de dominio (Agenda, Clientes y Herramientas)
  static const IconData remolque = Icons.local_shipping_outlined;
  static const IconData avisoPendientes = Icons.error_outline_rounded;
  static const IconData mantenimiento = Icons.build_outlined;
  static const IconData rutaMaps = Icons.directions;
  static const IconData ubicacion = Icons.place_outlined;
  static const IconData calendario = Icons.calendar_today_outlined;
  static const IconData reprogramar = Icons.calendar_month_outlined;
  static const IconData telefono = Icons.phone_outlined;

  // Catálogo base de emojis para tareas (listo para futuros packs)
  static const String emojiTareaDefecto = '🌿';
  static const List<String> emojisTareas = [
    '🌿',
    '✂️',
    '🌳',
    '🪓',
    '🚜',
    '💧',
    '🧹',
    '🌱',
    '🪴',
    '🍂',
    '🌸',
    '🛠️',
  ];
}