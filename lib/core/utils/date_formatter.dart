import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String format(DateTime date) {
    return DateFormat('yyyy-MM-dd', 'ar_SA').format(date);
  }
}