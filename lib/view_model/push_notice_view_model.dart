// // import 'package:app_badge_plus/app_badge_plus.dart';
// import 'package:sylo/main.dart';
// import 'package:sylo/utils/custom_print.dart';
// import 'package:firebase_analytics/firebase_analytics.dart';
// import 'package:flutter/material.dart';
//
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// int currentIndex = 0;
// //
// final pushNoticeViewModelProvider = ChangeNotifierProvider((_) => NotificationRepository());
//
// class NotificationRepository with ChangeNotifier {
//
//
//   final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   final FirebaseAnalytics _firebaseAnalytics = FirebaseAnalytics.instance;
//
//
//   Future<void> initialize() async {
//
//     NotificationSettings settings = await _firebaseMessaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       String? token = await getDeviceToken();
//       if (token != null) {
//         try {
//           await _firebaseMessaging.subscribeToTopic('all');
//         } on Exception catch (e) {
//           logger.e(e);
//         }
//
//       }
//     }
//
//     listenToNotifications();
//   }
//
//
//
//   Future<String?> getDeviceToken() async {
//     try {
//       String? token = await _firebaseMessaging.getToken();
//       logger.f('Device Token: $token');
//
//       return token;
//     } catch (e) {
//       logger.f('Error getting device token: $e');
//       return null;
//     }
//
//   }
//
//   Future<void> subscribeToTopic(String topic) async {
//     try {
//       await _firebaseMessaging.subscribeToTopic(topic);
//       logger.f('Subscribed to topic: $topic');
//     } catch (e) {
//       logger.f('Error subscribing to topic: $e');
//     }
//   }
//
//   // Future<void> unsubscribeFromTopic(String topic) async {
//   //   try {
//   //     await _firebaseMessaging.unsubscribeFromTopic(topic);
//   //     logger.f('Unsubscribed from topic: $topic');
//   //   } catch (e) {
//   //     logger.f('Error unsubscribing from topic: $e');
//   //   }
//   // }
//
//   void listenToNotifications() {
//     logger.f("///listenToNotifications");
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//
//       logger.f('Foreground Message Received: ${message.notification?.title}');
//       logger.f('Foreground Message Received: ${message.notification?.body}');
//       logger.f(message.data['sound'].toString());
//       _firebaseAnalytics.logEvent(name: 'notification_received',);
//       currentIndex++;
//       notifyListeners();
//       /// AppBadgePlus.updateBadge(currentIndex);
//       showNotification(message);
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       logger.f('Background Message Clicked: ${message.notification?.title}');
//       _firebaseAnalytics.logEvent(
//         name: 'notification_opened',
//         // parameters: {
//         //   'title': message.notification?.title,
//         //   'body': message.notification?.body,
//         // },
//       );
//       currentIndex++;
//       notifyListeners();
//       ///AppBadgePlus.updateBadge(currentIndex);
//
//       logger.f('Background Message Clicked: ${message.notification!.body}');
//       logger.f('Background Message Clicked: ${message.notification!.body}');
//       logger.f(message.data['sound'].toString());
//       //  navigateReplace(context, DashboardScreen(selectedIndex: 1));
//       handleNotificationClick(message.data['sound'].toString());
//     });
//   }
//
//   Future<void> showNotification(RemoteMessage message) async {
//     try {
//       const AndroidNotificationDetails androidPlatformChannelSpecifics =
//       AndroidNotificationDetails(
//         'high_importance_channel',
//         'High Importance Notifications',
//         importance: Importance.max,
//         priority: Priority.high,
//         playSound: true,
//       );
//
//       const DarwinNotificationDetails iOSPlatformChannelSpecifics =
//       DarwinNotificationDetails(
//         presentAlert: true,
//         presentBadge: true,
//         presentSound: true,
//       );
//
//       const NotificationDetails platformChannelSpecifics = NotificationDetails(
//         android: androidPlatformChannelSpecifics,
//         iOS: iOSPlatformChannelSpecifics,
//       );
//
//       await flutterLocalNotificationsPlugin.show(
//         0,
//         message.notification?.title ?? '',
//         message.notification?.body ?? '',
//         platformChannelSpecifics,
//         payload: message.data['sound'],
//       );
//     } catch (e) {
//       logger.f('Error showing notification: $e');
//     }
//   }
//
//
//
//   Future<void> handleNotificationClick(String? payload) async {
//     logger.f('Handling notification click with payload: $payload');
//     if (payload.toString() != "null") {
//       if(payload!.toLowerCase() == "chat"){
//         navigatorKey.currentState?.pushNamed('/dashboard');
//         logger.f('navigate to: $payload');
//       } else if(payload.toLowerCase() == "pending_booking"){
//         navigatorKey.currentState?.pushNamed('/dashboard/notification');
//         logger.f('navigate to: $payload');
//       } else{
//         logger.f('navigate to: $payload');
//         navigatorKey.currentState?.pushNamed('/dashboard/1');
//
//       }
//
//     } else {
//       logger.f('navigate to: $payload');
//       navigatorKey.currentState?.pushNamed('/dashboard');
//     }
//   }
//
// }
