import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/config/app_strings.dart';
import 'package:sylo/model/response/notification_response.dart';
import 'package:sylo/utils/custom_print.dart';

import '../repository/backend/notification_backend.dart';
final notificationsViewModel = ChangeNotifierProvider((ref) => NotificationsViewModel(ref));

class NotificationsViewModel with ChangeNotifier {
  Ref ref;
  NotificationsViewModel(this.ref);
  // int _numberOfUnreadNotifications = 0;
  int _notifPageKey= 1;

  // int get numberOfUnreadNotifications => _numberOfUnreadNotifications;
  final notificationService = NotificationBackend();

  NotificationResponse? notificationResponse;
  List<NotificationData> _notificationList = [];
  List get notificationList => _notificationList;
  
  bool _isFetchingNotifications = true;
  bool get isFetchingNotifications => _isFetchingNotifications;

  
  bool _canLoadMoreNotifications = false;
  bool get canLoadMoreNotifications => _canLoadMoreNotifications;

  ///A private method to set the status of the boolean value
  ///canLoadMoreNotifications to true or false. , telling the system to
  ///paginate
  void _setCanLoadMoreNotifications({required bool status}) {
    _canLoadMoreNotifications = status;
    status ? _notifPageKey++ : null;
    notifyListeners();
  }



  Future<List<NotificationData?>> fetchNotifications() async {
    _isFetchingNotifications = true;

    notifyListeners();
    try {

      await notificationService.fetchAllUserNotification().then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          if (decodedResponse['status'].toString() == 'success') {
            
            notificationResponse = NotificationResponse.fromJson(decodedResponse);
            _notificationList = notificationResponse?.data ?? [];
            notifyListeners();

            _setCanLoadMoreNotifications(status: notificationResponse!.meta!.hasMore ?? false );

            if(_notificationList.length <20  && canLoadMoreNotifications ){
              fetchMoreNotifications();
            }

          }

        }
        notifyListeners();
      }).whenComplete(() {
        _isFetchingNotifications = false;
        notifyListeners();
      });
    } catch (e, s) {
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
    return _notificationList;
  }


  Future<List<NotificationData?>> fetchMoreNotifications() async {
    try {
      await notificationService.fetchAllUserNotification( ).then((value) async {
        if (value != null) {
          final decodedResponse = jsonDecode(value.toString());

          if (decodedResponse['status'].toString() == 'success') {

            notificationResponse = NotificationResponse.fromJson(decodedResponse);
            _notificationList.addAll( notificationResponse?.data ?? []);
            notifyListeners();

            _setCanLoadMoreNotifications(status: notificationResponse!.meta!.hasMore ?? false );

            if(_notificationList.length <20  && canLoadMoreNotifications ){
              fetchMoreNotifications();
            }
          }
        }
        notifyListeners();
      }).whenComplete(() {
        notifyListeners();
      });
    } catch (e, s) {
      // showToast(
      //   msg: TTexts.somethingWentWrong,
      //   isError: true,
      // );
      logger
        ..i(TTexts.checkErrorLogs)
        ..e(s);
    }
    return _notificationList;
  }




  ///Method to get the number of unread notifications from the backend,and
  ///update the numberOfUnreadNotifications private variable.
  // Future<void> getNumberOfUnreadNotifications() async {
  //   try {
  //     final response = await notificationService.getUnreadNotifCountBackend();
  //     if (response != null) {
  //       final decodedResponse = jsonDecode(response);
  //       logger.i("number of unread notifs: $_numberOfUnreadNotifications");
  //       _numberOfUnreadNotifications = decodedResponse['count'];
  //       notifyListeners();
  //     } else {
  //       _numberOfUnreadNotifications;
  //     }
  //   } catch (e, s) {
  //     logger
  //       ..i("Check Error Logs")
  //       ..w(s)
  //       ..e(e);
  //   }
  // }



  ///Method to mark all notifications from db as read.
  // Future<void> markAllNotificationsAsRead() async {
  //   try {
  //     final response = await notificationService.markAllNotifAsReadBackend();
  //     if (response != null) {
  //       // final decodedResponse = jsonDecode(response);
  //       final decodedResponse = response;
  //       if (decodedResponse['success'] == true) {
  //         logger.i("all notifs read");
  //         getNumberOfUnreadNotifications();
  //       } else {
  //         logger.e("An error occured.");
  //       }
  //     }
  //   } catch (e, s) {
  //     logger
  //       ..i("Check Error Logs")
  //       ..w(s)
  //       ..e(e);
  //   }
  // }


  Future<void> acceptTransactionNotification(String notifId) async {
    try {
      final response = await notificationService.acceptTransactionNotification(notifId);
      if (response != null) {
        final decodedResponse = jsonDecode(response);
        logger.w(decodedResponse);
        notifyListeners();
        fetchNotifications();

      }
    } catch (e, s) {
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }


  Future<void> declineTransactionNotification(String notifId) async {
    try {
      final response = await notificationService.declineTransactionNotification(notifId);
      if (response != null) {
        final decodedResponse = jsonDecode(response);
        logger.w(decodedResponse);
        notifyListeners();
        fetchNotifications();

      }
    } catch (e, s) {
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }


  Future<void> deleteNotificationById(String notifId) async {
    try {
      final response = await notificationService.deleteNotificationById(id: notifId);
      if (response != null) {
        final decodedResponse = jsonDecode(response);
        logger.w(decodedResponse);
        notifyListeners();
        fetchNotifications();

      }
    } catch (e, s) {
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }


  Future<void> updateNotificationById({required String notifId, required status}) async {
    try {
      final response = await notificationService.updateNotificationById(id: notifId, status: status);
      if (response != null) {
        final decodedResponse = jsonDecode(response);
        logger.w(decodedResponse);
        notifyListeners();
        fetchNotifications();

      }
    } catch (e, s) {
      logger
        ..i("Check Error Logs")
        ..w(s)
        ..e(e);
    }
  }


}
