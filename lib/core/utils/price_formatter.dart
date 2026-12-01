import 'package:intl/intl.dart';

abstract final class PriceFormatter {
  static final _wholeCurrency = NumberFormat.simpleCurrency(
    locale: 'en_US',
    decimalDigits: 0,
  );

  static final _decimalCurrency = NumberFormat.simpleCurrency(
    locale: 'en_US',
    decimalDigits: 2,
  );

  static String whole(num value) => _wholeCurrency.format(value);

  static String exact(num value) => _decimalCurrency.format(value);
}
