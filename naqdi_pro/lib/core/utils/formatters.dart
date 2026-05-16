import 'package:intl/intl.dart';

class Formatters {
  static final _currencyFormat = NumberFormat.currency(
    symbol: 'ر.س ',
    decimalDigits: 2,
    locale: 'ar',
  );

  static final _dateFormat = DateFormat('yyyy-MM-dd', 'ar');
  static final _dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm:ss', 'ar');

  static String currency(double amount) => _currencyFormat.format(amount);

  static String date(DateTime date) => _dateFormat.format(date);

  static String dateTime(DateTime dateTime) => _dateTimeFormat.format(dateTime);

  static String number(int value) => NumberFormat('#,##0', 'ar').format(value);

  static String percent(double value) =>
      '${NumberFormat('#,##0.00', 'ar').format(value)}%';
}
