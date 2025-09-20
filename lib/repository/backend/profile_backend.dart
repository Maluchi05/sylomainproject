// ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages

import 'dart:io';
import 'dart:typed_data';
import 'package:sylo/model/local/dummy_data.dart';
import 'package:dio/dio.dart';

import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:flutter/services.dart';
import 'package:sylo/repository/services/api/api_service.dart';
import 'package:sylo/src/utils.dart';

class ProfileBackend extends ApiService {
  Future<dynamic> getProfileData() async {
    return getMth(getProfileUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchUserKycRecord({required String userId}) async {
    return getMth(fetchUserKycRecordUri(userId: userId),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> updateUserProfile({
    required String phoneNumber,
    required String username,
  }) async {
    return putMth(
      updateUserProfileUri,
      headers: apiHeaderWithToken(),
      body: {
        "phone": DummyData.phoneNumber,
        "username": username,
      },
    );
  }

  Future<dynamic> deleteProfile() async {
    return deleteMth(
      deleteUserProfileUri,
      headers: apiHeaderWithToken(),
    );
  }

  Future<dynamic> checkUsernameAvailability({required String username}) async {
    return getMth(checkUsernameAvailabilityUri(username: username),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchUserWallet() async {
    return getMth(fetchUserWalletUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchUserSpecificWallet({required String walletId}) async {
    return getMth(fetchUserSpecificWalletUri(walletId: walletId),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> uploadKYCDoc({
    required File personalPhoto,
    required File documentPhoto,
    // List<File?>? attachments,
  }) async {
    return uploadMth(
      uploadKYCUri,
      data: FormData.fromMap({
        'personalPhoto': await MultipartFile.fromFile(personalPhoto.path,
            filename: personalPhoto.path.split('/').last),
        'documentPhoto': await MultipartFile.fromFile(documentPhoto.path,
            filename: documentPhoto.path.split('/').last),
      }),
      headers:  {
        HttpHeaders.contentTypeHeader: 'multipart/form-data',
        HttpHeaders.acceptHeader: '*/*',
        HttpHeaders.authorizationHeader: 'Bearer ${DummyData.accessToken}',
        'X-Authorization': '${DummyData.accessToken}'
      },
    );
  }


  Future<dynamic> submitKYC({
    required String documentType,
    required String firstName,
    required String lastName,
    required String dateOfBirth,
    required String personalPhotoPath,
    required String documentPhotoPath,
  }) async {
   /// List<MultipartFile>? fileItems = [];

    return postMth(
      submitKYCUri,
      body: {
        "documentPhoto": documentPhotoPath,
        "personalPhoto": personalPhotoPath,
        'documentType': documentType,
        'firstName': firstName,
        'lastName': lastName,
        'dateOfBirth': dateOfBirth
      },
      headers: apiHeaderWithToken(),
    );
  }

  Future<dynamic> uploadProfileAvatar(
    BuildContext context, {
    required void Function(int, int) onSendProgress,
  }) async {
    dynamic uploadResponse;
    await UtilFunctions.pickImage().then((value) async {
      // selected image file
      final imageFile = value;

      Uint8List? uint8List;

      await imageFile!.readAsBytes().then((value) => uint8List = value);

      final intList = uint8List!.toList();

      //format image file
      final formData = FormData.fromMap({
        'image': MultipartFile.fromBytes(
          intList,
          filename: imageFile.name,
          contentType: MediaType('image', 'png'),
        ),
      });

      await putUploadMth(
        updateUserProfileImageUri,
        // context: context,
        data: formData,
        onSendProgress: onSendProgress,
        headers: apiHeaderWithToken(),
      ).then((value) {
        if (value != null) {
          uploadResponse = value;
        }
      });
    });
    return uploadResponse;
  }
}
