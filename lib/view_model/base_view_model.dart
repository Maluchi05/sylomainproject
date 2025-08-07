import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/utils/currency_formatter.dart';

final baseViewModel = ChangeNotifierProvider((ref) => BaseViewModel(ref));

class BaseViewModel extends ChangeNotifier {
  final Ref ref;
  BaseViewModel(this.ref);


  void copyToClipBoard( {required String value}) {
    Clipboard.setData(
      ClipboardData(text: value.toString()),
    );
    showToast(msg: "Copied '$value' to clipboard", isError: false);
  }

  CustomCurrencyFormatter currencyFormatter(context, {String? name}) =>
      CustomCurrencyFormatter(UtilFunctions.currency(context, name: name));


}
