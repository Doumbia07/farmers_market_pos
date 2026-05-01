import 'package:intl/intl.dart';

class Formatters {
  static String formatFcfa(int amount) {
    return '${NumberFormat('#,##0', 'fr_FR').format(amount)} FCFA';
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  static String formatShortDate(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }
}
