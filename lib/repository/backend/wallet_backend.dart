// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages


import 'package:sylo/repository/services/api/api_service.dart';

class WalletBackend extends ApiService {


  Future<dynamic> fetchUserWallet() async {
    return getMth(fetchUserWalletUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchUserSpecificWallet({required String walletId}) async {
    return getMth(fetchUserSpecificWalletUri(walletId: walletId),
        headers: apiHeaderWithToken());
  }

}
