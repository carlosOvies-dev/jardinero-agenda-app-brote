import 'package:brote/models/models.dart';

class AgendaFechaUtils {
  AgendaFechaUtils._();

  static const mesesCortos = [
    'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
    'Jul', 'Ago', 'Sep', 'Oct', 'Nov', 'Dic',
  ];

  static const mesesLargos = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];

  static const diasCortos = ['Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb', 'Dom'];

  static const diasLargos = [
    'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo',
  ];

  static const letrasDias = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  static bool esMismoDia(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static DateTime inicioSemana(DateTime d) =>
      d.subtract(Duration(days: d.weekday - 1));

  static List<ModelCitaCalendario> citasDelDia(
    List<ModelCitaCalendario> citas,
    DateTime dia,
  ) {
    final lista = citas.where((c) => esMismoDia(c.inicio, dia)).toList()
      ..sort((a, b) => a.inicio.compareTo(b.inicio));
    return lista;
  }

  static double horasTotales(List<ModelCitaCalendario> lista) =>
      lista.fold(0.0, (acc, c) => acc + c.duracionHoras);

  static String hora(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

  static String formatearHoras(double h, {bool vacioSiCero = false}) {
    if (vacioSiCero && h == 0) return '';
    return '${h.toStringAsFixed(1).replaceAll('.0', '')}h';
  }

  static String formatearNumero(double v) => v % 1 == 0
      ? v.toStringAsFixed(0)
      : v.toStringAsFixed(2).replaceAll('.', ',');

  static String diaCortoConMes(DateTime d) =>
      '${d.day} ${mesesCortos[d.month - 1]}';

  static String nombreDiaLargo(DateTime d) => diasLargos[d.weekday - 1];

  static String tituloDia(DateTime d) =>
      '${diasLargos[d.weekday - 1]}, ${diaCortoConMes(d)}';

  static String rangoHorarioDetalle(
    DateTime inicio,
    DateTime fin,
    double duracionHoras,
  ) {
    final diaSem = diasLargos[inicio.weekday - 1];
    final mes = mesesCortos[inicio.month - 1];
    final dur = formatearNumero(duracionHoras);
    return '$diaSem ${inicio.day} $mes · ${hora(inicio)} – ${hora(fin)} (${dur}h)';
  }
}