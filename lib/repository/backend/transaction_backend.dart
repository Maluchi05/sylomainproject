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

  Future<dynamic> fetchAllUserTransaction() async {
    return getMth(fetchAllUserTransactionUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> cancelTransaction(
      {required String transactionId}) async {
    return putMth(cancelTransactionUri(transactionId: transactionId),
        headers: apiHeaderWithToken());
  }


  Future<dynamic> joinTransaction({required String transactionId}) async {
    return postMth(joinTransactionUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }

  Future<dynamic> acceptAndUpdateTransaction({required String transactionId}) async {
    return postMth(acceptAndUpdateTransactionUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }
  Future<dynamic> updateTransactionPayment({required String transactionId}) async {
    return postMth(updateTransactionPaymentUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }

  Future<dynamic> rejectTransaction({required String transactionId}) async {
    return postMth(rejectTransactionUri,
        headers: apiHeaderWithToken(),
        body: {"id": transactionId});
  }

}
