import 'package:chinnaas_deliveryboy/bindings/initial_binding.dart';
import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app.dart';

late AndroidNotificationChannel channel;

late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  channel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    importance: Importance.high,
  );
  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);
  await FirebaseMessaging.instance
      .setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  listenFirebase();
  InititalBinding().dependencies();
  await GetStorage.init();
  Get.isLogEnable = kDebugMode;
  runApp(const MyApp());
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

Future<void> listenFirebase() async {
  FirebaseMessaging.onMessage.listen((event) {
    Get.printInfo(info: "Message Received--> ${event.data}");
    showNotification(
      event.notification?.title ?? "",
      event.notification?.body ?? "",
    );
  });
}

Future<void> showNotification(String title, String body) async {
  Get.printInfo(info: 'push title $title');
  Get.printInfo(info: 'push body $body');
  const android = AndroidNotificationDetails(
    'user id',
    'user channel',
    channelDescription: 'user description',
    importance: Importance.max,
    priority: Priority.high,
    icon: 'ic_launcher',
    color: AppColors.primaryColor,
  );
  const iOS = DarwinNotificationDetails();
  const platform = NotificationDetails(android: android, iOS: iOS);
  await flutterLocalNotificationsPlugin.show(
    id: 0,
    title: title,
    body: body,
    notificationDetails: platform,
  );
}
