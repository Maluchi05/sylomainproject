
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/model/local/dummy_data.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/repository/backend/transaction_backend.dart';
import 'package:sylo/routing/app_routing.dart';

import 'package:sylo/src/utils.dart';

import '../../src/config.dart';
import '../../src/screens.dart';

final trxViewModel =
    ChangeNotifierProvider((ref) => TrxViewModel());

class TrxViewModel extends ChangeNotifier {

  bool isLoadingATransactions = false;
  bool isLoadingTransactions = false;
  bool isLoadingCancelTransaction = false;
  bool isLoadingConfirmTransaction = false;
  bool isLoadingWeighBillTransaction = false;
  bool isLoadingTransactionUpdate = false;
  //bool isCreatingTransaction = false;

  int transactionPageKey = 1;
  TransactionHistoryResponse? transactionListModel;
  List<Transaction> transactionList = [];

  final transactionService = TransactionBackend();

  bool _canLoadMoreTransactions = false;
  bool get canLoadMoreTransactions => _canLoadMoreTransactions;

  ///A private method to set the status of the boolean value
  ///canLoadMoreTransactions to true or false. , telling the system to
  ///paginate
  void _setCanLoadMoreTransactions({required bool status}) {
    _canLoadMoreTransactions = status;
    status ? transactionPageKey++ : null;
    notifyListeners();
  }


  
  
  //
  // Future<List<Transaction?>> fetchTransactions(BuildContext context, {
  //   String? status
  // }) async {
  //   isLoadingTransactions = true;
  //   notifyListeners();
  //   try {
  //     await transactionService.fetchAllUserTransaction().then((value) async {
  //       if (value != null) {
  //         final decodedResponse = jsonDecode(value.toString());
  //         //final decodedResponse = value;
  //
  //         if (decodedResponse['success'].toString() == 'true') {
  //
  //           //logger.w(decodedResponse);
  //
  //
  //           transactionListModel = TransactionHistoryResponse.fromJson(decodedResponse);
  //           transactionList = transactionListModel?.data ?? [];
  //           logger.w(transactionList);
  //           transactionPageKey = transactionListModel?.pagination?.page?.toString() ?? '';
  //           notifyListeners();
  //         }
  //       }
  //       notifyListeners();
  //     }).whenComplete(() {
  //       isLoadingTransactions = false;
  //       notifyListeners();
  //     });
  //   } catch (e, s) {
  //     // showToast(
  //     //   msg: TTexts.somethingWentWrong,
  //     //   isError: true,
  //     // );
  //     logger
  //       ..i(TTexts.checkErrorLogs)
  //       ..e(s);
  //   }
  //   return transactionList;
  // }


  Future<List<Transaction?>> fetchTransactions(BuildContext context, {required String status,  String? searchString = '', }) async {
    isLoadingTransactions = true;
    notifyListeners();
    try {

      await transactionService.fetchAllUserTransaction( page: transactionPageKey.toString()).then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          // logger.w(decodedResponse['success'].toString() == 'true');
          if (decodedResponse['success'].toString() == 'true') {

            transactionListModel = TransactionHistoryResponse.fromJson(decodedResponse);
            List<Transaction> filteredTrx =  transactionListModel?.data?.where((e) => e.status?.toLowerCase() == status.toLowerCase()).toList() ?? [];

            logger.w("status: $status" );
            logger.w(filteredTrx );
            if(status.toLowerCase() == "all"){
              transactionList.addAll( transactionListModel?.data ?? []);
              notifyListeners();
            } else{
             // transactionList.addAll( filteredTrx);
              transactionList = filteredTrx;
              notifyListeners();
            }

            transactionPageKey = transactionListModel?.pagination?.page?.toInt() ?? 1;
            notifyListeners();

            _setCanLoadMoreTransactions(status: transactionPageKey != 1 );

            if(transactionList.length <20  && canLoadMoreTransactions ){
              fetchMoreTransactions(context, status: status, searchString: searchString);
            }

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


  Future<List<Transaction?>> fetchMoreTransactions(BuildContext context, {required String status,  String? searchString = ''}) async {
    try {
      await transactionService.fetchAllUserTransaction( page: transactionPageKey.toString()).then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          if (decodedResponse['success'].toString() == 'true') {

            transactionListModel = TransactionHistoryResponse.fromJson(decodedResponse['data']);
            List<Transaction> filteredTrx =  transactionListModel?.data?.where((e) => e.status!.toLowerCase() == status.toLowerCase()).toList() ?? [];
            logger.w(status);
            if(status.toLowerCase() == "all"){
              transactionList.addAll( transactionListModel?.data ?? []);
            } else{
              transactionList.addAll( filteredTrx);
            }
            transactionPageKey = transactionListModel?.pagination?.page?.toInt() ?? 1;
            notifyListeners();

            _setCanLoadMoreTransactions(status: transactionPageKey != 1);

            if(transactionList.length <20  && canLoadMoreTransactions ){
              fetchMoreTransactions(context, searchString: searchString, status: status);
            }


          }
        }
        notifyListeners();
      }).whenComplete(() {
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

  Future <void> cancelATransaction(String transactionId) async {
    isLoadingCancelTransaction = true;
    notifyListeners();

    try {
      await transactionService
          .cancelTransaction(transactionId: transactionId)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingCancelTransaction = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingCancelTransaction = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }


//Im not good at riverpod so I used AI here

 /* Future<void> createTransaction(BuildContext context, String role) async {
    isCreatingTransaction = true;
    notifyListeners();

    try {
      final response = await transactionService.createTransaction(role: role);
      if (response != null) {
        final decoded = jsonDecode(response);
        if (decoded['success'] == true) {
          showToast(msg: "Transaction created successfully!", isError: false);
        }
      }
    } catch (e, s) {
      logger..i("Error creating transaction")..e(s);
      showToast(msg: "Something went wrong", isError: true);
    } finally {
      isCreatingTransaction = false;
      notifyListeners();


    }
  }
*/


  Future <void> findATransaction(context, String transactionId) async {
    isLoadingATransactions = true;
    notifyListeners();

    try {
      await transactionService
          .fetchATransaction(transactionId: transactionId)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
         /// final decodedResponse = value;
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
           /// showToast(msg: decodedResponse['message'].toString() , isError: false);
            ///notifyListeners();

            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: AppColors.kWhite,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: const EdgeInsets.all(24),
                  content: TransactionPreview(
                    creator: "${decodedResponse['data']['userId']['firstName']} ${decodedResponse['data']['userId']['lastName']}",
                    transactionId: transactionId,
                    description:  decodedResponse['data']['productDetails']['description'].toString(),
                    price: double.parse( decodedResponse['data']['paymentAmount'].toString()),) ,
                );
              },
            );
          }
        }
      }).whenComplete(() {
        isLoadingATransactions = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingATransactions = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }


  Future <void> createATransaction(context,{
    required String paymentAmount,
    required String paymentDescription,
    required String selectedUserType,
  }) async {
    isLoadingTransactions = true;
    notifyListeners();

    try {
      await transactionService
          .createTransaction(paymentName: '',  paymentBank: '', paymentAccountNumber: '',
          email: DummyData.emailAddress.toString(), paymentAmount: paymentAmount, paymentDescription: paymentDescription,
          selectedUserType: selectedUserType, paymentBankCode: '')
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
         /// final decodedResponse = value;
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
           /// showToast(msg: decodedResponse['message'].toString() , isError: false);
            ///notifyListeners();

            // showDialog(
            //   context: context,
            //   builder: (BuildContext context) {
            //     return AlertDialog(
            //       backgroundColor: AppColors.kWhite,
            //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            //       contentPadding: const EdgeInsets.all(24),
            //       content: TransactionPreview(
            //         creator: "${decodedResponse['data']['userId']['firstName']} ${decodedResponse['data']['userId']['lastName']}",
            //         transactionId: transactionId,
            //         description:  decodedResponse['data']['productDetails']['description'].toString(),
            //         price: double.parse( decodedResponse['data']['paymentAmount'].toString()),) ,
            //     );
            //   },
            // );
          }
        }
      }).whenComplete(() {
        isLoadingTransactions = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactions = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }




  Future <void> joinATransaction(context, String transactionId) async {
    isLoadingTransactions = true;
    notifyListeners();

    try {
      await transactionService
          .joinTransaction(transactionId: transactionId)
          .then((value) async {
        if (value != null) {

          //final decodedResponse = jsonDecode(value.toString());
          final decodedResponse = value;
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['data']['message'].toString() , isError: false);
            notifyListeners();

            context.go(AppRouteNames.dashboardScreen, extra: {
              "currentIndex" : 1
            });
          }
        }
      }).whenComplete(() {
        isLoadingTransactions = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactions = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }



  Future <void> completeATransaction(String transactionId) async {
    isLoadingConfirmTransaction = true;
    notifyListeners();

    try {
      await transactionService
          .completeTransaction(transactionId: transactionId)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingConfirmTransaction = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingConfirmTransaction = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }

  Future <void> updateAPaymentAmount(String transactionId, paymentAmount) async {
    isLoadingTransactions = true;
    notifyListeners();

    try {
      await transactionService
          .updatePaymentAmount(transactionId: transactionId,paymentAmount:  paymentAmount )
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingTransactions = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactions = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }



  Future <void> rejectATransaction(context, String transactionId) async {
    isLoadingTransactionUpdate = true;
    notifyListeners();

    try {
      await transactionService
          .rejectTransaction(transactionId: transactionId)
          .then((value) async {
        if (value != null) {
          //final decodedResponse = jsonDecode(value.toString());
          final decodedResponse = value;
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['message'].toString() , isError: false);
            notifyListeners();

            context.go(AppRouteNames.dashboardScreen, extra: {
              "currentIndex" : 1
            });


          }
        }
      }).whenComplete(() {
        isLoadingTransactionUpdate = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactionUpdate = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }


  Future <void> updateATrxPaymentAmount({
    required String transactionId,
    required String paymentAmount
}) async {
    isLoadingTransactionUpdate = true;
    notifyListeners();

    try {
      await transactionService
          .updatePaymentAmount(transactionId: transactionId, paymentAmount: paymentAmount)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingTransactionUpdate = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactionUpdate = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }


  Future <void> acceptAndUpdateATransaction({required String transactionId,
    required String description,
    required String price,}) async {
    isLoadingTransactionUpdate = true;
    notifyListeners();

    try {
      await transactionService
          .acceptAndUpdateTransaction(transactionId: transactionId, description: description, price: price)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingTransactionUpdate = true;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingTransactionUpdate = true;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }



  Future <void> submitWeighBill({
    required String transactionId, required String item, required String price, required String shippingAddress,
    required String trackingNumber, required String deliveryDate,
  }) async {
    isLoadingWeighBillTransaction = true;
    notifyListeners();

    try {
      await transactionService
          .submitWeighBill(transactionId: transactionId, item: item, price: price, shippingAddress: shippingAddress,
          trackingNumber: trackingNumber, deliveryDate: deliveryDate)
          .then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());
          if (decodedResponse['success'].toString() == 'true') {
            // _kycResponseModel = KycResponseModel.fromJson(decodedResponse);
            showToast(msg: decodedResponse['status'].toString() , isError: false);
            notifyListeners();

          }
        }
      }).whenComplete(() {
        isLoadingWeighBillTransaction = false;
        notifyListeners();

      });
    } catch (e, s) {
      isLoadingWeighBillTransaction = false;
      notifyListeners();
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
  }










}
