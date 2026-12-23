import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:restuarant/base_controller.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/models/notification_model.dart';

import '../../config/api_client.dart';

class NotificationController extends BaseController {
  var notificationModel = NotificationModel().obs;

  @override
  void onInit() {
    getNotification();
    super.onInit();
  }

  void getNotification() {
    isLoading.value = true;
    if (RestaurantDemoData.isDemoMode) {
      notificationModel.value = NotificationModel(
        success: "true",
        notifications: RestaurantDemoData.notifications,
      );
      isLoading.value = false;
      return;
    }

    http
        .post(
      ApiServices().getNotification,
      headers: {"token": appPreference.accessToken ?? ""},
    )
        .timeout(const Duration(seconds: 6))
        .then((value) {
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        notificationModel.value = NotificationModel.fromJson(response);
      } else {
        notificationModel.value =
            NotificationModel(success: "false", error: "true");
      }
      isLoading.value = false;
    }).catchError((_) {
      notificationModel.value =
          NotificationModel(success: "false", error: "true");
      isLoading.value = false;
    });
  }
}
