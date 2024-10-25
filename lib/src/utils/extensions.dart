import 'package:intl/intl.dart';

extension RupeesFormatter on int {

  String inRupeesFormat() {

    return NumberFormat.currency(
      name: 'INR',
      locale: 'en_IN',
      decimalDigits: 0,
      symbol: '₹ ',
    ).format(this);

  }

}