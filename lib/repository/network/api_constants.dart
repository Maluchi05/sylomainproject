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

  // Uri get createWalletUri =>
  //     Uri(scheme: scheme, host: host, path: '/wallet');

  Uri get fetchUserWalletUri =>
      Uri(scheme: scheme, host: host, path: '/wallet');

  Uri fetchUserSpecificWalletUri({required String walletId}) => Uri(
      scheme: scheme,
      host: host,
      path: '/wallet/$walletId');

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
  ///

  ///<------------------------------- Notification api begins here ----------------------------------->
  Uri get fetchAllUserNotificationUri =>
      Uri(scheme: scheme, host: host, path: '/notifications');

  Uri fetchSingleNotificationByIdUri({required String id}) =>
      Uri(scheme: scheme, host: host, path: '/notifications/$id');

  ///<------------------------------- Notification api ends here -----------------------------------
  ///
  ///<------------------------------- Transaction api starts here -----------------------------------
  ///
  ///
  Uri get fetchAllUserTransactionUri =>
      Uri(scheme: scheme, host: host, path: '$api/transactions/get-transaction');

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
