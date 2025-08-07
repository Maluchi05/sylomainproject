
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/config/app_strings.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/repository/backend/transaction_backend.dart';

import 'package:sylo/src/utils.dart';

final trxViewModel =
    ChangeNotifierProvider((ref) => TrxViewModel());

class TrxViewModel extends ChangeNotifier {

  bool isLoadingTransactions = false;

  String transactionPageKey = '';
  TransactionHistoryResponse? transactionListModel;
  List<Transaction> transactionList = [];

  final transactionService = TransactionBackend();

  Future<List<Transaction?>> fetchTransactions(BuildContext context, {
    String? status
  }) async {
    isLoadingTransactions = true;
    notifyListeners();
    try {
      await transactionService.fetchAllUserTransaction().then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          //final decodedResponse = value;

          if (decodedResponse['success'].toString() == 'true') {

            //logger.w(decodedResponse);


            transactionListModel = TransactionHistoryResponse.fromJson(decodedResponse);
            transactionList = transactionListModel?.data ?? [];
            logger.w(transactionList);
            transactionPageKey = transactionListModel?.pagination?.page?.toString() ?? '';
            notifyListeners();
          }
        }
        notifyListeners();
      }).whenComplete(() {
        isLoadingTransactions = false;
        notifyListeners();
      });
    } catch (e, s) {
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
    return transactionList;
  }



}
