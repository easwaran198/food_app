import 'dart:convert';

import 'package:chinnaas_deliveryboy/base_controller.dart';
import 'package:chinnaas_deliveryboy/config/api_client.dart';
import 'package:chinnaas_deliveryboy/demo_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../constants.dart';

class ProfileController extends BaseController {
  var onlineStatus = false.obs;
  var notificationStatus = false.obs;

  void getProfile(BuildContext context) {
    if (DeliveryDemoData.isDemoMode) {
      onlineStatus.value = DeliveryDemoData.onlineStatus;
      notificationStatus.value = DeliveryDemoData.notificationStatus;
      isLoading.value = false;
      return;
    }

    http.post(
      ApiServices().getProfile,
      headers: {"token": auth},
    ).then((value) {
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          onlineStatus.value = response["online_status"] == "1";
          notificationStatus.value = response["notification_status"] == "1";
          isLoading.value = false;
        } else {
          isLoading.value = false;
          showSnackBar(
              response["message"]?.toString() ?? "Error loading profile",
              context);
        }
      } else {
        isLoading.value = false;
        showSnackBar(value.reasonPhrase ?? "Server error", context);
      }
    }).catchError((_) {
      isLoading.value = false;
    });
  }

  void updateProfile(BuildContext context) {
    if (DeliveryDemoData.isDemoMode) {
      DeliveryDemoData.onlineStatus = onlineStatus.value;
      DeliveryDemoData.notificationStatus = notificationStatus.value;
      showSnackBar("Status updated", context);
      return;
    }

    final params = {
      "online_status": onlineStatus.value ? "1" : "2",
      "notification_status": notificationStatus.value ? "1" : "2",
    };

    http
        .post(
      ApiServices().updateProfile,
      headers: {"token": auth},
      body: jsonEncode(params),
    )
        .then((value) {
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] != "true") {
          isLoading.value = false;
          showSnackBar(
              response["message"]?.toString() ?? "Update failed", context);
        }
      } else {
        isLoading.value = false;
        showSnackBar(value.reasonPhrase ?? "Server error", context);
      }
    });
  }
}
