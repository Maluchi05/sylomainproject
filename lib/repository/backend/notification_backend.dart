import 'package:sylo/repository/services/api/api_service.dart';

class NotificationBackend extends ApiService {


  Future<dynamic> fetchSingleNotificationById({required String id}) async {
    return getMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken());
  }

  Future<dynamic> updateNotificationById({required String id, required status}) async {
    return patchMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken(),
    body: {
      "status": status
    });
  }


  Future<dynamic> deleteNotificationById({required String id}) async {
    return deleteMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken());
  }


  Future<dynamic> fetchAllUserNotification({int page = 1, int limit = 10}) {
    return getMth(
      fetchAllUserNotificationUri(page: page.toString(), limit: limit.toString()),
      headers: apiHeaderWithToken(),
    );
  }

  //
  // Future<dynamic> registerFCMTokenForPushNotifBackend({
  //   required String token,
  //   required String deviceId,
  // }) {
  //   return postMth(
  //     registerFCMTokenForPushNotifUri,
  //     body: {"token": token, "deviceId": deviceId},
  //     headers: apiHeaderWithToken(),
  //   );
  // }

  // Future<dynamic> getUnreadNotifCountBackend() {
  //   return getMth(getUnreadNotifCountUri, headers: apiHeaderWithToken());
  // }


  Future<dynamic> acceptTransactionNotification(String id) {
    return postMth(acceptTransactionNotificationUri,
        body: {"notificationId": id}, headers: apiHeaderWithToken());
  }

  Future<dynamic> declineTransactionNotification(String id) {
    return postMth(declineTransactionNotificationUri,
        body: {"notificationId": id}, headers: apiHeaderWithToken());
  }

}
