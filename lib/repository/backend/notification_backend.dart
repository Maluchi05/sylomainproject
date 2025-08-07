import 'package:sylo/repository/services/api/api_service.dart';

class NotificationBackend extends ApiService {
  Future<dynamic> fetchAllUserNotification() async {
    return getMth(fetchAllUserNotificationUri, headers: apiHeaderWithToken());
  }

  Future<dynamic> fetchSingleNotificationById({required String id}) async {
    return getMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken());
  }



  Future<dynamic> updateNotificationById({required String id}) async {
    return patchMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken());
  }


  Future<dynamic> deleteNotificationById({required String id}) async {
    return deleteMth(fetchSingleNotificationByIdUri(id: id),
        headers: apiHeaderWithToken());
  }

}
