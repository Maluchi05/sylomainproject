// ignore_for_file: use_build_context_synchronously


import 'package:sylo/repository/services/api/api_service.dart';

class AuthBackend extends ApiService {
  Future<dynamic> signInAdmin({
    required String email,
    required String password,
  }) async {
    return postMth(
      loginUri,
      headers: apiHeader,
      body: {'email': email.trim(), 'password': password},
    );
  }

  Future<dynamic> signUp({
    required String email,
    required String phoneNumber,
    required String firstName,
    required String lastName,
    required String password,
    required String dateOfBirth,
  }) async {
    return postMth(
      signUpUri,
      headers: apiHeader,
      body: {
        'email': email.trim(),
        'firstName': firstName.trim(),
        "lastName": lastName.trim(),
        'phoneNumber': phoneNumber.trim(),
        'password': password,
        'dateOfBirth': dateOfBirth,
      }, canShowToast: true
    );
  }




  Future<dynamic> verifyEmail({
    required String email,
    required String otp,
  }) async {
    return postMth(
      verifyEmailUri,
      headers: apiHeader,
      body: {
        'email': email,
        "otp": otp.trim(),
      },
    );
  }

  Future<dynamic> sendAndResendOTP({
    required String email,
     String? phone,
    required String channel,
  }) async {
    return postMth(
      forgotPasswordUri,
      headers: apiHeader,
      body: {
        'email': email.trim(),
      },
    );
  }


  Future<dynamic> resetPassword({
    required String email,
    required String otp,
    required String password,
  }) async {
    return postMth(
      resetPasswordUri,
      headers: apiHeader,
      body: {
        'email': email.trim(),
        "otp": otp, "password": password
      },
    );
  }


  Future<dynamic> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    return postMth(
      changePasswordUri,
      headers: apiHeaderWithToken(),
      body: {
        "current_password": newPassword,
        "new_password": oldPassword,
      },
    );
  }

  // Future<dynamic> setupPassword({
  //   required String userId,
  //   required String password,
  //   required String verificationToken,
  // }) async {
  //   return postMth(
  //     setupPasswordUri,
  //     headers: apiHeaderWithToken(),
  //     body: {
  //       "userId": userId,
  //       "password": password,
  //       "verificationToken": verificationToken,
  //     },
  //   );
  // }
  //
  // Future<dynamic> changePassword({
  //       required String oldPassword,
  //       required String password,
  //     }) async {
  //   return postMth(
  //      changePasswordUri,
  //     headers: apiHeader,
  //     body: {
  //       "password": password,
  //       "oldPassword": oldPassword
  //     },
  //   );
  // }
}
