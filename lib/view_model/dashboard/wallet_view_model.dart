

import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/model/response/wallet_balance_response.dart';
import 'package:sylo/model/response/wallet_history_response.dart';
import 'package:sylo/repository/backend/wallet_backend.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/utils.dart';

final walletViewModel =  ChangeNotifierProvider((ref) => WalletViewModel());


class WalletViewModel extends ChangeNotifier {

  bool isLoadingFunding = false;
  bool isLoadingTransfer = false;
  bool isLoadingWithdrawal = false;
  bool isLoadingATransactions = false;
  bool isLoadingWalletHistory = false;
  int walletHistoryPageKey = 0;
  List<WalletTransactions> walletHistory =[];
  WalletHistoryResponse? walletHistoryListModel;


  final walletService = WalletBackend();
  WalletBalanceResponse? walletBalanceResponse;


  bool _canLoadMoreWalletHistory = false;
  bool get canLoadMoreWalletHistory => _canLoadMoreWalletHistory;

  ///A private method to set the status of the boolean value
  ///canLoadMoreWalletHistory to true or false. , telling the system to
  ///paginate
  void _setCanLoadMoreWalletHistory({required bool status}) {
    _canLoadMoreWalletHistory = status;
    status ? walletHistoryPageKey ++ : null;
    notifyListeners();
  }

  Future<void> fetchUserWallet() async {
    try {
      final response = await walletService.fetchUserWallet();
      if (response != null) {
        final decodedResponse = jsonDecode(response);

        if (decodedResponse['success'].toString() == 'true') {

          walletBalanceResponse = WalletBalanceResponse.fromJson(decodedResponse);
          notifyListeners();

        }

        notifyListeners();

      }
    } catch (e, s) {
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }

  Future<void> checkFundingReadiness() async {
    isLoadingFunding = true;
    notifyListeners();
    try {
      final response = await walletService.checkFundingReadiness();
      if (response != null) {
        ///final decodedResponse = jsonDecode(response);
        final decodedResponse = response;
        log(decodedResponse.toString());
        notifyListeners();

        /// open Modal

      }
    } catch (e, s) {
      isLoadingFunding = false;
      notifyListeners();
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }

  // Future<void> acceptTransactionNotification(String notifId) async {
  //   try {
  //     final response = await walletService.fetchUserWallet();
  //     if (response != null) {
  //       final decodedResponse = jsonDecode(response);
  //       logger.w(decodedResponse);
  //       notifyListeners();
  //       fetchNotifications();
  //
  //     }
  //   } catch (e, s) {
  //     logger
  //       ..i("Check Error Logs")
  //       ..w(s)
  //       ..e(e);
  //   }
  // }



  Future<List<WalletTransactions?>> fetchWalletHistory(BuildContext context, { String? searchString}) async {
    isLoadingWalletHistory = true;
    notifyListeners();
    try {

      await walletService.getWalletTransactions(page: walletHistoryPageKey).then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          if (decodedResponse['success'].toString() == 'true') {
            walletHistoryListModel = WalletHistoryResponse.fromJson(decodedResponse);
            walletHistory = walletHistoryListModel?.data?.transactions ?? [];
            //walletHistoryPageKey = walletHistoryListModel!.pagination?.page?.toInt() ?? 0;
            walletHistoryPageKey =  0;
            notifyListeners();
           // logger.w(walletHistory);

            _setCanLoadMoreWalletHistory(status: walletHistoryPageKey != 0 );

            if(walletHistory.length <20  && canLoadMoreWalletHistory ){
              fetchMoreWalletHistory(context, searchString: searchString!);
            }

          }
        }
        notifyListeners();
      }).whenComplete(() {
        isLoadingWalletHistory = false;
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
    return walletHistory;
  }


  Future<List<WalletTransactions?>> fetchMoreWalletHistory(BuildContext context, { String? searchString}) async {
    try {
      await walletService.getWalletTransactions( page: walletHistoryPageKey).then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          if (decodedResponse['success'].toString() == 'true') {

            walletHistoryListModel = WalletHistoryResponse.fromJson(decodedResponse);
            walletHistory.addAll( walletHistoryListModel?.data?.transactions ?? []);
           // walletHistoryPageKey = walletHistoryListModel?.pagination?.page?.toInt() ?? 0;
            walletHistoryPageKey = 0;
            notifyListeners();

            _setCanLoadMoreWalletHistory(status: walletHistoryPageKey != 0);

            if(walletHistory.length <20  && canLoadMoreWalletHistory ){
              fetchMoreWalletHistory(context, searchString: searchString);
            }


          }
        }
        notifyListeners();
      }).whenComplete(() {
        notifyListeners();
      });
    } catch (e, s) {
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
    return walletHistory;
  }




}