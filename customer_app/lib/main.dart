import 'dart:async';
import 'package:chinnaas_customer/styles/colors.dart';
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


void main() async {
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
  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  await GetStorage.init();
  if(kDebugMode){
    Get.isLogEnable = true;
  }else{
    Get.isLogEnable = false;
  }
  runApp( MyApp());
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

listenFirebase()async {
  FirebaseMessaging.onMessage.listen((event) {
    Get.printInfo(info: "Message Received--> " + event.data.toString());
    showNotification(
        event.notification?.title ?? "", event.notification?.body ?? "");
  });
}
  showNotification(
      String title, String body) async {
    Get.printInfo(info: 'push title $title');
    Get.printInfo(info: 'push body $body');
    var android = const AndroidNotificationDetails(
        'user id', "user channel", channelDescription: "user description",
        importance: Importance.max,
        priority: Priority.high,
        icon: 'logo',
        color: AppColors.primaryColor);
    var iOS = const DarwinNotificationDetails();
    var platform = NotificationDetails(android: android, iOS: iOS);
    await flutterLocalNotificationsPlugin.show(
        id: 0, title: title, body: body, notificationDetails: platform);
  }