import 'package:intl/intl.dart';
import '../constants/app_strings.dart';

class CurrencyFormatter {
  CurrencyFormatter._();

  static String format(double amount) {
    final formatter = NumberFormat('#,##0.00', 'ar_SA');
    return '${formatter.format(amount)} ${AppStrings.currency}';
  }

  static String formatNoDecimals(num amount) {
    final formatter = NumberFormat('#,##0', 'ar_SA');
    return formatter.format(amount);
  }
}