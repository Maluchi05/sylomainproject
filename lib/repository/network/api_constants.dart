import 'dart:io';

import 'package:sylo/config/app_configs.dart';
import 'package:sylo/model/local/dummy_data.dart';

class ApiConstants {
  // final persist = Persist();
  final String scheme = 'https';
  final String host = apiUrlHost!;
  final int receiveTimeout = 3000;
  final int sendTimeout = 2000;
  // final version = 'v1';
  final api = 'api';
  final authPath = '/api/auth';
  // final userPath = 'user';

  ///<------------------------------- Authentication begins here ----------------------------------->
  Uri get signUpUri => Uri(
      scheme: scheme,
      host: host,
      path: '$authPath/register'); //Signup url

  Uri get loginUri => Uri(
      scheme: scheme,
      host: host,
      path: '$authPath/login'); // login url

  //
  //
  // Uri get setupPasswordUri => Uri(
  //     scheme: scheme,
  //     host: host,
  //     path: '/setup-password'); // Reset Password
  //
  // Uri get sendOTPUri => Uri(
  //     scheme: scheme,
  //     host: host,
  //     path: '/resend-otp'); // Resends otp to email

  Uri get verifyEmailUri => Uri(
      scheme: scheme,
      host: host,
      path: '/verify-email'); // Verify account using otp

  Uri get forgotPasswordUri => Uri(
      scheme: scheme,
      host: host,
      path: '$authPath/forgot-password'); // Forgot Password

  Uri get resetPasswordUri => Uri(
      scheme: scheme,
      host: host,
      path: '$authPath/reset-password'); // Reset Password

  Uri get resetPasswordRequestUri => Uri(
      scheme: scheme,
      host: host,
      path:
          '/reset-password-request'); // Reset Password Request
  ///<------------------------------- Authentication ends here ----------------------------------->

  ///
  ///
  ///
  ///

  ///<------------------------------- User Profile begins here ----------------------------------->
  Uri get getProfileUri => Uri(
      scheme: scheme,
      host: host,
      path: '$api/users/user-details'); //Fetch user profile

  Uri get updateUserProfileUri => Uri(
      scheme: scheme,
      host: host,
      path: '$api/users/update-user-details'); // Update user profile

  Uri get deleteUserProfileUri => Uri(
      scheme: scheme,
      host: host,
      path: '/profile'); //Delete user account

  Uri checkUsernameAvailabilityUri({required String username}) => Uri(
      scheme: scheme,
      host: host,
      path: '/username/check/$username');

  Uri get initializeEmailTwoFaSetupUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/initialize-email');

  Uri get verifyEmailTwoFaTokenUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/verify-email');

  Uri get initializeEmailTwoFaTotpUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/initialize-totp');

  Uri get verifyEmailTwoFaTotpUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/verify-totp');

  Uri get sendTwoFaDeactivationCodeUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/deactivate/send-code');

  Uri get deactivateTwoFaUri => Uri(
      scheme: scheme,
      host: host,
      path: '/2fa/deactivate');

  Uri get kycVerificationUri => Uri(
      scheme: scheme,
      host: host,
      path: '/kyc-verification');


  Uri get changePasswordUri => Uri(
      scheme: scheme,
      host: host,
      path: '/profile/change-password');

  Uri get updateUserProfileImageUri => Uri(
      scheme: scheme,
      host: host,
      path: '/image-update'); //Image upload uri




  Uri get submitKYCUri => Uri(
      scheme: scheme,
      host: host,
      path: '$api/kyc/submit-kyc');
  //Submit Kyc


  Uri get uploadKYCUri => Uri(
      scheme: scheme,
      host: host,
      path: '$api/kyc/upload'); //upload  Kyc

  Uri  fetchUserKycRecordUri({required String userId}) => Uri(
      scheme: scheme,
      host: host,
      path: '$api/kyc/kyc-details'); //Fetch user profile
  ///<------------------------------- User Profile ends here ----------------------------------->

  ///
  ///
  ///

  ///<------------------------------- Banks api begins here ----------------------------------->

  ///<------------------------------- Banks api ends here ----------------------------------->
  ///
  ///
  ///<------------------------------- Wallet api begins here ----------------------------------->


  Uri get walletBalanceUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/balance',
  );
  Uri get checkFundingReadinessUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/check-funding-readiness',
  );

  Uri get fundWalletUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/fund',
  );

  Uri get withdrawFromWalletUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/withdraw',
  );

  Uri walletTransactionsUri({required String page, limit, startDate, endDate, searchString}) =>
      Uri(scheme: scheme, host: host, path:'$api/wallet/transactions',);

  Uri get verifyBankAccountUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/verify-account',
  );

  Uri get paystackBanksUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/wallet/paystack/banks',
  );







  // Uri fetchUserSpecificWalletUri({required String walletId}) => Uri(
  //     scheme: scheme,
  //     host: host,
  //     path: '/wallet/$walletId');

  // Uri walletFundingStatusUri({required String reference}) => Uri(
  //   scheme: scheme,
  //   host: host,
  //   path: '$api/wallet/funding-status/$reference',
  // );
  //
  // Uri get reconcileWalletUri => Uri(
  //   scheme: scheme,
  //   host: host,
  //   path: '$api/wallet/reconcile',
  // );
  //
  // Uri get checkPaystackBalanceUri => Uri(
  //   scheme: scheme,
  //   host: host,
  //   path: '$api/wallet/check-paystack-balance',
  // );
  //
  // Uri get pendingWithdrawalsUri => Uri(
  //   scheme: scheme,
  //   host: host,
  //   path: '$api/wallet/pending-withdrawals',
  // );



  ///<------------------------------- Wallet api ends here ----------------------------------->
  ///
  ///
  ///

  ///<------------------------------- Notification api begins here ----------------------------------->

  Uri fetchAllUserNotificationUri({required String page, limit}) =>
      Uri(scheme: scheme, host: host, path: '$api/notifications/');

  Uri fetchSingleNotificationByIdUri({required String id}) =>
      Uri(scheme: scheme, host: host, path: '$api/notifications/$id');


  Uri get acceptTransactionNotificationUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/accept-transaction',
  );

  Uri get declineTransactionNotificationUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/decline-transaction',
  );
  

  ///<------------------------------- Notification api ends here -----------------------------------
  ///
  ///<------------------------------- Transaction api starts here -----------------------------------
  ///
  ///


  Uri fetchAllUserTransactionUri({required String page, required String limit}) => Uri(
      scheme: scheme,
      host: host,
      path: '$api/transactions/get-transaction',
    queryParameters: {
        "page":page,
        "limit":limit
    }
  );


  Uri get createTransactionUri =>
      Uri(scheme: scheme, host: host, path: '$api/transactions/create-transaction');



  Uri get completeTransactionUri =>
      Uri(scheme: scheme, host: host, path: '$api/transactions/confirm');


  Uri get joinTransactionUri => Uri(scheme: scheme, host: host, path: '$api/transactions/join-transaction');

  Uri get acceptAndUpdateTransactionUri => Uri(scheme: scheme, host: host, path: '$api/transactions/accept-and-update');
  Uri get rejectTransactionUri => Uri(scheme: scheme, host: host, path: '$api/transactions/reject-transaction');

  Uri cancelTransactionUri({required String transactionId}) => Uri(
      scheme: scheme,
      host: host,
      path: '$api/transactions/cancel/$transactionId');


  Uri fetchATransactionUri({required String transactionId}) => Uri(
      scheme: scheme,
      host: host,
      path: '$api/transactions/$transactionId');

  Uri updatePaymentAmountUri({required String transactionId}) => Uri(
      scheme: scheme,
      host: host,
      path: '$api/transactions/update-payment-details/$transactionId');


  Uri get updatePaymentStatusUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/update-payment-status',
  );

  Uri get createChatroomUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/create-chatroom',
  );

  Uri fetchTransactionByIdUri({required String id}) => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/$id',
  );

  Uri get submitWaybillUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/submit-waybill',
  );

  Uri fetchWaybillDetailsUri({required String transactionId}) => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/waybill-details/$transactionId',
  );

  Uri fetchChatroomByIdUri({required String chatroomId}) => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/chatroom/$chatroomId',
  );

  Uri get confirmTransactionUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/confirm',
  );

  Uri get getBanksUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/banks',
  );

  Uri get fundTransactionUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/fund-transaction',
  );

  Uri updatePaymentDetailsUri({required String transactionId}) => Uri(
    scheme: scheme,
    host: host,
    path: '$api/transactions/update-payment-details/$transactionId',
  );


  Uri get submitKycUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/kyc/submit-kyc',
  );

  Uri get kycDetailsUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/kyc/kyc-details',
  );

  Uri get uploadKycDocumentUri => Uri(
    scheme: scheme,
    host: host,
    path: '$api/kyc/upload',
  );




  ///<------------------------------- Http and Api Headers Begin Here ----------------------------------->
  Map<String, String> apiHeader = {
    HttpHeaders.contentTypeHeader: 'application/json',
    HttpHeaders.acceptHeader: '*/*',
  };

  // Map<String, String> apiHeaderWithToken = {
  //   HttpHeaders.contentTypeHeader: 'application/json',
  //   HttpHeaders.acceptHeader: '*/*',
  //   HttpHeaders.authorizationHeader: 'Bearer ${DummyData.accessToken}',
  //   'X-Authorization': '${DummyData.accessToken}'
  // };

  Map<String, String> apiHeaderWithToken() {
    return {
      HttpHeaders.contentTypeHeader: 'application/json',
      HttpHeaders.acceptHeader: '*/*',
      HttpHeaders.authorizationHeader: 'Bearer ${DummyData.accessToken}',
      'X-Authorization': '${DummyData.accessToken}'
    };
  }

  // Map<String, String> apiHeaderWithToken(String token) {
  //   return {
  //     'Content-Type': 'application/json',
  //     'Accept': 'application/json',
  //     'Authorization': 'Bearer $token',
  //   };
  // }
  ///<------------------------------- Http and Api Headers Begin Here ----------------------------------->
}
