import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension ExtensionOnBuildContext on BuildContext {
  ///[theme] this can be accessed as this:
  /// context.theme.scaffoldBackgroundColor
  /// note: the extension file will be imported
  ThemeData get theme => Theme.of(this);

  ///[textTheme] extension on textTheme can be accessed the same way theme is accessed
  TextTheme get textTheme => theme.textTheme;

  ///[colorScheme] extension on colorScheme can be accessed the same way theme is accessed
  ColorScheme get colorScheme => theme.colorScheme;

   /// Shortcut for checking if dark mode is enabled
  bool get isDarkMode => theme.brightness == Brightness.dark;

  ///[size] extension on size can be accessed the same way theme is accessed
  Size get size => MediaQuery.sizeOf(this);
  double get deviceHeight => size.height;
  double get deviceWidth => size.width;

  ///checking app brightness
  // bool get isLightMode => theme.brightness == Brightness.light;
  bool get isLightMode => theme.brightness == Brightness.light;

}

extension Capitalisation on String {
  String capitalise() {
    List<String> words = trim().split(' ');
    if(words.first.isEmpty){return this;} else {
      for (int i = 0; i < words.length; i++) {
        words[i] = words[i][0].toUpperCase() + words[i].substring(1);
      }
      return words.join(' ');
    }
  }

  String formatDuration() {
    if(contains("hours")) {
      return "${split(" ")[0]}hrs";
    } else if(contains("hour")) {
      return "${split(" ")[0]}hr";
    } else if(contains("minutes")) {
      return "${split(" ")[0]}mins";
    } else if(contains("minute")) {
      return "${split(" ")[0]}min";
    }
    return this;
  }
}

extension CurrencyFormater on num {
  String toAmount() {
    return NumberFormat.currency(symbol: '₦').format(this);
  }
}