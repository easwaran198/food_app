import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:restuarant/config/api_client.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/navigators/auth_navigator.dart';

import '../../base_controller.dart';
import '../../constants.dart';

class AuthController extends BaseController {
  AuthNavigator? navigator;
  TextEditingController userNameController =
      TextEditingController(text: "vendor_demo");
  TextEditingController passwordController =
      TextEditingController(text: "123456");
  Map<String, String>? response;
  String? fcmToken;
  var isVisible = false.obs;
  late Stream<String> _tokenStream;

  void vaildateInputs(BuildContext context) {
    isLoading.value = true;
    var phoneNumber = userNameController.text.trim();
    var password = passwordController.text.trim();
    if (phoneNumber.isEmpty) {
      isLoading.value = false;
      showSnackBar("Please enter a valid username", context);
    } else if (password.isEmpty || password.length < 6) {
      isLoading.value = false;
      showSnackBar("Password must be at least 6 characters", context);
    } else {
      appPreference.userName = userNameController.text;
      appPreference.password = passwordController.text;
      loginAccount(context);
    }
  }

  Future<void> loginAccount(BuildContext context) async {
    final String username = userNameController.text.trim();
    final String password = passwordController.text.trim();
    try {
      Map<String, dynamic> params = {
        "username": username,
        "password": password,
        "devicekey": fcmToken ?? "",
      };
      final value = await http
          .post(ApiServices().shopLogin, body: jsonEncode(params))
          .timeout(const Duration(seconds: 6));
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        final Map<String, dynamic> response = jsonDecode(value.body);
        if (response["success"] == "true") {
          RestaurantDemoData.isDemoMode = false;
          _applyProfileResponse(response);
          isLoading.value = false;
          navigator?.navigateScreen(AuthScreens.home, "");
          return;
        }
      }
      _tryDemoLoginOrError(context, username, password);
    } catch (e) {
      debugPrint("loginAccount error: $e");
      if (!context.mounted) return;
      _tryDemoLoginOrError(context, username, password);
    }
  }

  void _tryDemoLoginOrError(
      BuildContext context, String username, String password) {
    if (username == "vendor_demo" && password == "123456") {
      RestaurantDemoData.isDemoMode = true;
      _applyProfileResponse({
        "token": "demo_vendor_token",
        "name": "Food Paradise Restaurant",
        "mobileno": "9876543210",
        "gst": "33AABCU9603R1ZM",
        "emailid": "vendor@foodapp.com",
        "packageprice": "20",
        "eligible_order_price": "250",
        "package_charge": "1",
        "store_status": "1",
        "fbreakfast": "7:00 AM",
        "tbreakfast": "11:00 AM",
        "flunch": "12:00 PM",
        "tlunch": "3:30 PM",
        "fsnacks": "4:00 PM",
        "tsnacks": "6:30 PM",
        "fdinner": "7:00 PM",
        "tdinner": "11:00 PM",
      });
      appPreference.location = "T. Nagar, Chennai";
      isLoading.value = false;
      navigator?.navigateScreen(AuthScreens.home, "");
      return;
    }
    isLoading.value = false;
    showSnackBar("Invalid credentials or server unreachable", context);
  }

  void _applyProfileResponse(Map<String, dynamic> response) {
    if ((response["emailid"] ?? "") != "") {
      appPreference.accessToken = response["token"]?.toString() ?? "";
      authToken = appPreference.accessToken;
      appPreference.name = response["name"]?.toString() ?? "";
      appPreference.phoneNumber = response["mobileno"]?.toString() ?? "";
      appPreference.gst = response["gst"]?.toString() ?? "";
      appPreference.email = response["emailid"]?.toString() ?? "";
      appPreference.packageChargeValue =
          response["packageprice"]?.toString() ?? "";
      appPreference.eligibleOrderValue =
          response["eligible_order_price"]?.toString() ?? "";
      appPreference.packageCharge = response["package_charge"] != "0";
      appPreference.storeStatus = response["store_status"] != "0";
      if ((response["fbreakfast"] ?? "").toString().isNotEmpty &&
          (response["tbreakfast"] ?? "").toString().isNotEmpty) {
        sessionDetails["fbreakfast"] = response["fbreakfast"].toString();
        sessionDetails["tbreakfast"] = response["tbreakfast"].toString();
      }
      if ((response["flunch"] ?? "").toString().isNotEmpty &&
          (response["tlunch"] ?? "").toString().isNotEmpty) {
        sessionDetails["flunch"] = response["flunch"].toString();
        sessionDetails["tlunch"] = response["tlunch"].toString();
      }
      if ((response["fsnacks"] ?? "").toString().isNotEmpty &&
          (response["tsnacks"] ?? "").toString().isNotEmpty) {
        sessionDetails["fsnacks"] = response["fsnacks"].toString();
        sessionDetails["tsnacks"] = response["tsnacks"].toString();
      }
      if ((response["fdinner"] ?? "").toString().isNotEmpty &&
          (response["tdinner"] ?? "").toString().isNotEmpty) {
        sessionDetails["fdinner"] = response["fdinner"].toString();
        sessionDetails["tdinner"] = response["tdinner"].toString();
      }
    }
  }

  Future<void> getProfile(BuildContext context) async {
    if (appPreference.accessToken == "demo_vendor_token") {
      RestaurantDemoData.isDemoMode = true;
      authToken = "demo_vendor_token";
      if ((appPreference.name ?? "").isEmpty) {
        _tryDemoLoginOrError(context, "vendor_demo", "123456");
      } else {
        isLoading.value = false;
        navigator?.navigateScreen(AuthScreens.home, "");
      }
      return;
    }

    try {
      final value = await http.post(
        ApiServices().shopProfile,
        headers: {"token": appPreference.accessToken ?? ""},
      ).timeout(const Duration(seconds: 6));
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          _applyProfileResponse(response);
          isLoading.value = false;
          navigator?.navigateScreen(AuthScreens.home, "");
        } else {
          isLoading.value = false;
          showSnackBar(
              response["message"]?.toString() ?? "Session expired", context);
        }
      } else {
        isLoading.value = false;
        showSnackBar(value.reasonPhrase ?? "Server error", context);
      }
    } catch (e) {
      isLoading.value = false;
      if (context.mounted) {
        showSnackBar("Unable to reach server", context);
      }
    }
  }

  void loginCheck(BuildContext context) {
    if (appPreference.accessToken == null ||
        appPreference.accessToken!.isEmpty) {
      if ((appPreference.deviceID ?? "").isEmpty) {
        if (Platform.isIOS) {
          requestIOSPermission("loading");
        } else {
          getFCMToken("loading");
        }
      } else {
        isLoading.value = false;
      }
    } else {
      if (appPreference.accessToken == "demo_vendor_token") {
        getProfile(context);
        return;
      }
      if ((appPreference.deviceID ?? "").isEmpty) {
        if (Platform.isIOS) {
          requestIOSPermission("profile", context);
        } else {
          getFCMToken("profile", context);
        }
      } else {
        getProfile(context);
      }
    }
  }

  void requestIOSPermission(String from, [BuildContext? context]) {
    FirebaseMessaging.instance
        .requestPermission(
      announcement: true,
      carPlay: true,
      criticalAlert: true,
    )
        .then((value) {
      if (appPreference.deviceID == null || appPreference.deviceID == "") {
        context == null ? getFCMToken(from) : getFCMToken(from, context);
      } else {
        isLoading.value = false;
      }
    });
  }

  Future<void> getFCMToken(String from, [BuildContext? context]) async {
    try {
      FirebaseMessaging.instance.getToken().then(setToken).catchError((_) {});
      _tokenStream = FirebaseMessaging.instance.onTokenRefresh;
      _tokenStream.listen(setToken);
    } catch (e) {
      debugPrint("getFCMToken error: $e");
    }
    if (from == "loading") {
      isLoading.value = false;
    } else if (from == "profile" && context != null) {
      getProfile(context);
    }
  }

  void setToken(String? token) {
    appPreference.deviceID = token;
    fcmToken = token;
    Get.printInfo(info: "DeviceId-->> ${token ?? ""}");
  }
}
