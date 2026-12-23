import 'dart:convert';
import 'dart:io';

import 'package:chinnaas_deliveryboy/base_controller.dart';
import 'package:chinnaas_deliveryboy/config/api_client.dart';
import 'package:chinnaas_deliveryboy/constants.dart';
import 'package:chinnaas_deliveryboy/demo_data.dart';
import 'package:chinnaas_deliveryboy/navigator/main_navigator.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AuthController extends BaseController {
  TextEditingController phoneNumberController =
      TextEditingController(text: "9876543210");
  TextEditingController passwordController =
      TextEditingController(text: "123456");
  MainNavigator? navigator;

  var isPasswordVisible = false.obs;
  double? lat, lng;
  double? locateLat, locateLng;

  late Stream<String> _tokenStream;

  void vaildateInputs(BuildContext context) {
    isLoading.value = true;
    var phoneNumber = phoneNumberController.text;
    if (phoneNumber.trim().isEmpty) {
      isLoading.value = false;
      showSnackBar("Please enter a valid username", context);
    } else if (passwordController.text.trim().isEmpty) {
      isLoading.value = false;
      showSnackBar("Please enter a valid password", context);
    } else {
      loginDriver(context);
    }
  }

  Future<void> loginDriver(BuildContext context) async {
    final String username = phoneNumberController.text.trim();
    final String password = passwordController.text.trim();
    Map<String, String> params = {
      "username": username,
      "password": password,
      "devicekey": appPreference.deviceID ?? "",
    };

    try {
      final value = await http
          .post(ApiServices().loginDriver, body: jsonEncode(params))
          .timeout(const Duration(seconds: 6));
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        debugPrint("loginDriver response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          DeliveryDemoData.isDemoMode = false;
          appPreference.userId = response["driverid"]?.toString() ?? "";
          appPreference.accessToken = response["token"]?.toString() ?? "";
          auth = appPreference.accessToken ?? "";
          await getLocation();
          return;
        }
      }
      _tryDemoLoginOrError(context, username, password);
    } catch (e) {
      debugPrint("loginDriver error: $e");
      if (!context.mounted) return;
      _tryDemoLoginOrError(context, username, password);
    }
  }

  Future<void> _tryDemoLoginOrError(
      BuildContext context, String username, String password) async {
    if (username == "9876543210" && password == "123456") {
      DeliveryDemoData.isDemoMode = true;
      appPreference.userId = "demo_driver_1";
      appPreference.accessToken = "demo_driver_token";
      auth = "demo_driver_token";
      if ((appPreference.currentLocation ?? "").isEmpty) {
        appPreference.currentLocation = "Chennai, Tamil Nadu, India";
      }
      await getLocation();
      return;
    }
    isLoading.value = false;
    showSnackBar("Invalid credentials or server unreachable", context);
  }

  Future<void> getLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.always ||
            permission == LocationPermission.whileInUse) {
          final Position position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
            ),
          ).timeout(const Duration(seconds: 5));
          locateLat = position.latitude;
          locateLng = position.longitude;
          final List<Placemark> placeMarks =
              await Geocoding().placemarkFromCoordinates(locateLat!, locateLng!);
          if (placeMarks.isNotEmpty) {
            final String city = placeMarks[0].locality ?? "";
            final String state = placeMarks[0].administrativeArea ?? "";
            final String country = placeMarks[0].country ?? "";
            final String zipCode = placeMarks[0].postalCode ?? "";
            appPreference.currentLocation =
                "$city, $state, $country, $zipCode";
          }
        }
      }
    } catch (e) {
      debugPrint("getLocation error: $e");
    } finally {
      if ((appPreference.currentLocation ?? "").isEmpty) {
        appPreference.currentLocation = "Chennai, Tamil Nadu";
      }
      isLoading.value = false;
      navigator?.navigateScreen(MainScreens.home, "");
    }
  }

  void checkLogin(BuildContext context) {
    debugPrint("Auth: ${appPreference.accessToken}");
    if (appPreference.accessToken == null ||
        appPreference.accessToken!.isEmpty) {
      if ((appPreference.deviceID ?? "").isEmpty) {
        if (Platform.isIOS) {
          requestIOSPermission("login");
        } else {
          getFCMToken("login");
        }
      } else {
        isLoading.value = false;
      }
    } else {
      auth = appPreference.accessToken!;
      if (auth == "demo_driver_token") {
        DeliveryDemoData.isDemoMode = true;
      }
      getLocation();
    }
  }

  void requestIOSPermission(String from) {
    FirebaseMessaging.instance
        .requestPermission(
      announcement: true,
      carPlay: true,
      criticalAlert: true,
    )
        .then((value) {
      if (appPreference.deviceID == null || appPreference.deviceID == "") {
        getFCMToken(from);
      } else {
        isLoading.value = false;
      }
    });
  }

  Future<void> getFCMToken(String from) async {
    try {
      FirebaseMessaging.instance.getToken().then(setToken).catchError((_) {});
      _tokenStream = FirebaseMessaging.instance.onTokenRefresh;
      _tokenStream.listen(setToken);
    } catch (e) {
      debugPrint("getFCMToken error: $e");
    }
    if (from == "login") {
      isLoading.value = false;
    }
  }

  void setToken(String? token) {
    appPreference.deviceID = token;
    Get.printInfo(info: "DeviceId-->> ${token ?? ""}");
  }
}
