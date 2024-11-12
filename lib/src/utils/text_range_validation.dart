import 'package:flutter/services.dart';

class TextFieldRangeValidation extends TextInputFormatter {

  TextFieldRangeValidation(this.minRange, this.maxRange) : assert(minRange < maxRange);

  final int minRange;
  final int maxRange;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {

    final int value = int.parse(newValue.text == '' ? '0' : newValue.text);

    if (value < minRange) {

      return TextEditingValue(
          text: minRange.toString()
      );

    } else if (value > maxRange) {

      return TextEditingValue(
          text: maxRange.toString()
      );

    }

    return newValue;

  }

}