import 'package:intl/intl.dart';

import 'package:flutter/services.dart';

// class CustomCurrencyFormatter extends TextInputFormatter {
//   final String symbol;
//
//   CustomCurrencyFormatter(this.symbol);
//
//   @override
//   TextEditingValue formatEditUpdate(
//       TextEditingValue oldValue, TextEditingValue newValue) {
//     // Remove all non-numeric characters from the new input
//     String numericText = newValue.text.replaceAll(RegExp('[^0-9]'), '');
//
//     // If empty, return just the symbol with a space
//     if (numericText.isEmpty) {
//       return TextEditingValue(
//         text: '$symbol ',
//         selection: TextSelection.collapsed(offset: '$symbol '.length),
//       );
//     }
//
//     // Format the number and prepend symbol with a space
//     final number = int.parse(numericText); // Assumes no decimal digits
//     String formattedText = '$symbol $number';
//
//     return TextEditingValue(
//       text: formattedText,
//       selection: TextSelection.collapsed(offset: formattedText.length),
//     );
//   }
// }


// class CustomCurrencyFormatter extends TextInputFormatter {
//   final String symbol;
//
//   CustomCurrencyFormatter(this.symbol);
//
//   @override
//   TextEditingValue formatEditUpdate(
//       TextEditingValue oldValue, TextEditingValue newValue) {
//     // Extract numeric input, allowing digits and decimal points
//     String numericText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');
//
//     // If the input is empty or just a decimal point, return an empty string
//     if (numericText.isEmpty || numericText == '.') {
//       return const TextEditingValue(
//         text: '',
//         selection: TextSelection.collapsed(offset: 0),
//       );
//     }
//
//     // Split the numeric text into integer and decimal parts
//     List<String> parts = numericText.split('.');
//     String integerPart = parts[0];
//     String decimalPart = parts.length > 1 ? parts[1] : '';
//
//     // Limit decimal part to 2 digits (adjust as needed)
//     if (decimalPart.length > 2) {
//       decimalPart = decimalPart.substring(0, 2);
//     }
//
//     // Format the integer part with thousand separators
//     final numberFormat = NumberFormat.decimalPattern('en'); // Use 'en' for commas
//     String formattedInteger = numberFormat.format(int.parse(integerPart));
//
//     // Construct the formatted number
//     String formattedNumber = formattedInteger;
//     if (decimalPart.isNotEmpty) {
//       formattedNumber += '.$decimalPart';
//     }
//
//     // Prepend the symbol and space
//     String formattedText = '$symbol $formattedNumber';
//
//     return TextEditingValue(
//       text: formattedText,
//       selection: TextSelection.collapsed(offset: formattedText.length),
//     );
//   }
// }
class CustomCurrencyFormatter extends TextInputFormatter {
  final String symbol;

  CustomCurrencyFormatter(this.symbol);

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Extract numeric input, allowing digits and decimal points
    String numericText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

    // If the input is empty, return an empty string
    if (numericText.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    // Split the numeric text into integer and decimal parts
    List<String> parts = numericText.split('.');
    String integerPart;
    if (parts[0].isEmpty) {
      integerPart = '0'; // Handle cases like "." or ".5"
    } else {
      integerPart = parts[0];
    }
    String decimalPart = parts.length > 1 ? parts[1] : '';

    // Limit decimal part to 2 digits
    if (decimalPart.length > 2) {
      decimalPart = decimalPart.substring(0, 2);
    }

    // Format the integer part with thousand separators
    final numberFormat = NumberFormat.decimalPattern('en');
    String formattedInteger = numberFormat.format(int.parse(integerPart));

    // Construct the formatted number
    String formattedNumber;
    if (decimalPart.isNotEmpty) {
      formattedNumber = '$formattedInteger.$decimalPart';
    } else if (numericText.contains('.')) {
      formattedNumber = '$formattedInteger.'; // Preserve trailing decimal point
    } else {
      formattedNumber = formattedInteger;
    }

    // Prepend the symbol and space
    String formattedText = '$symbol $formattedNumber';

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

