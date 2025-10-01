// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages


import 'package:sylo/repository/services/api/api_service.dart';

class WalletBackend extends ApiService {


  Future<dynamic> fetchUserWallet() async {
    return getMth(walletBalanceUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> checkFundingReadiness() async {
    return postMth(checkFundingReadinessUri, headers: apiHeaderWithToken(), body: {});
  }

  Future<dynamic> fundWallet({ required String amount,required String userId, email,  phoneNumber}) async {
    return postMth(fundWalletUri, headers: apiHeaderWithToken(), body: {
      "userId": userId,
      "amount": amount,
      "email": email ,
      "phoneNumber": phoneNumber
    });
  }


  Future<dynamic> getWalletTransactions({int page = 1, int limit = 10, String? startDate, String? endDate, String? searchString,  }) async {
    return getMth(
        walletTransactionsUri(
            page: page.toString(), limit: limit.toString(),
            startDate: startDate ?? '', endDate: endDate ?? '', searchString: searchString ?? ''

        ),
        headers:apiHeaderWithToken());
  }

  Future<dynamic> fetchPaystackBanks() async {
    return getMth(paystackBanksUri, headers: apiHeaderWithToken());
  }



  Future<dynamic> verifyBankAccount({ required String bankCode,required String accountNumber }) async {
    return postMth(verifyBankAccountUri, headers: apiHeaderWithToken(), body: {
      "bankCode": bankCode,
      "accountNumber": accountNumber
    });
  }
    Future<dynamic> withdrawFromWallet({ required String amount,required String accountNumber, accountName }) async {
    return postMth(withdrawFromWalletUri, headers: apiHeaderWithToken(), body: {
      "amount": amount,
      "accountNumber": accountNumber,
      "accountName": accountName
    });
  }


}
