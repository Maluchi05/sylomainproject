import 'package:sylo/repository/services/api/api_service.dart';

class TransactionBackend extends ApiService {

  Future<dynamic> createTransaction({
    required String paymentName,
    required String paymentBank,
    required String paymentAccountNumber,
    required String email,
    required String paymentAmount,
    required String paymentDescription,
    required String selectedUserType,
    required String paymentBankCode,
  }) async {
    return postMth(
      createTransactionUri,
      headers: apiHeaderWithToken(),
      body: {
        "paymentName": paymentName,
        "paymentBank": paymentBank,
        "paymentAccountNumber": paymentAccountNumber,
        "email": email,
        "paymentAmount": paymentAmount,
        "paymentDescription": paymentDescription,
        "selectedUserType": selectedUserType,
        "paymentBankCode": paymentBankCode,

      },
    );
  }


  Future<dynamic> submitWeighBill({
    required String transactionId,
    required String item,
    required String price,
    required String shippingAddress,
    required String trackingNumber,
    required String deliveryDate,
  }) async {
    return postMth(
      createTransactionUri,
      headers: apiHeaderWithToken(),
      body: {
        "transactionId": transactionId,
        "item": item,
        "price": price,
        "shippingAddress": shippingAddress,
        "trackingNumber": trackingNumber,
        "deliveryDate": deliveryDate
      },
    );
  }

  Future<dynamic> fetchAllUserTransaction(  { String? page = "1",  String? limit = '10'}) async {
    return getMth(fetchAllUserTransactionUri(page: page!, limit: limit! ), headers: apiHeaderWithToken());
  }

  Future<dynamic> cancelTransaction(
      {required String transactionId}) async {
    return putMth(cancelTransactionUri(transactionId: transactionId),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchATransaction(
      {required String transactionId}) async {
    return getMth(fetchATransactionUri(transactionId: transactionId),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> completeTransaction(
      {required String transactionId}) async {
    return postMth(
        completeTransactionUri,
        headers: apiHeaderWithToken(),
      body: {
      "transactionId": transactionId,
    },);
  }

  Future<dynamic> updatePaymentAmount({
    required String transactionId,
    required String paymentAmount,
      }) async {
    return putMth(updatePaymentAmountUri(transactionId: transactionId),
        headers: apiHeaderWithToken(),
      body: {
        "paymentAmount": paymentAmount,
      },);
  }


  Future<dynamic> joinTransaction({required String transactionId}) async {
    return postMth(joinTransactionUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }

  Future<dynamic> acceptAndUpdateTransaction({
    required String transactionId,
    required String description,
    required String price,
  }) async {
    return postMth(acceptAndUpdateTransactionUri,
        headers: apiHeaderWithToken(),
        body: {
          "id": transactionId,
          "description": description,
          "price": price
        });
  }
  Future<dynamic> rejectTransaction({required String transactionId}) async {
    return postMth(rejectTransactionUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }

}
