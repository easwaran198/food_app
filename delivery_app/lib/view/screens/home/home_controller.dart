import 'dart:convert';

import 'package:chinnaas_deliveryboy/base_controller.dart';
import 'package:chinnaas_deliveryboy/config/api_client.dart';
import 'package:chinnaas_deliveryboy/constants.dart';
import 'package:chinnaas_deliveryboy/demo_data.dart';
import 'package:chinnaas_deliveryboy/model/order_model.dart';
import 'package:chinnaas_deliveryboy/navigator/main_navigator.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../../../model/order_details_model.dart';

class HomeController extends BaseController {
  MainNavigator? navigator;
  double? lat, lng;
  double? locateLat, locateLng;

  var orderDetailsModel = OrderDetailsModel().obs;
  var locationLoader = false.obs;

  var newOrderModel = OrderModel().obs;
  var activeOrderModel = OrderModel().obs;
  var pickOrderModel = OrderModel().obs;
  var deliveredOrderModel = OrderModel().obs;
  var isDocumentLink = false.obs;

  Future<void> getLocation() async {
    try {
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
        );
        locateLat = position.latitude;
        locateLng = position.longitude;
        final List<Placemark> placeMarks =
            await Geocoding().placemarkFromCoordinates(locateLat!, locateLng!);
        if (placeMarks.isNotEmpty) {
          final String city = placeMarks[0].locality ?? "";
          final String state = placeMarks[0].administrativeArea ?? "";
          final String country = placeMarks[0].country ?? "";
          final String zipCode = placeMarks[0].postalCode ?? "";
          appPreference.currentLocation = "$city, $state, $country, $zipCode";
        }
      }
    } catch (e) {
      debugPrint("getLocation error: $e");
    } finally {
      locationLoader.value = false;
    }
  }

  void getDownloadReport(BuildContext context) {
    if (DeliveryDemoData.isDemoMode) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Driver Report Summary"),
          content: const Text(
            "Today's Completed Deliveries: 1\nTotal Earnings: ₹520.00",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    isDocumentLink.value = true;
    http.post(
      ApiServices().reportDownload,
      headers: {
        "token": appPreference.accessToken ?? "",
      },
    ).then((value) {
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        var documentLink = response["report"];
        openBrowserURL(documentLink.toString());
      } else {
        isDocumentLink.value = false;
        if (context.mounted) {
          showSnackBar(
              response["message"]?.toString() ?? "Unable to download report",
              context);
        }
      }
    }).catchError((e) {
      isDocumentLink.value = false;
      if (context.mounted) {
        showSnackBar("Unable to download report", context);
      }
    });
  }

  Future<void> openBrowserURL(String documentLink) async {
    final Uri uri = Uri.parse(documentLink);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }
    } finally {
      isDocumentLink.value = false;
    }
  }

  void getOrders(BuildContext context, String orderType) {
    if (DeliveryDemoData.isDemoMode) {
      final result = DeliveryDemoData.getOrdersByType(orderType);
      _assignOrders(orderType, result);
      return;
    }

    Map<String, String> params = {
      "order_type": orderType,
    };
    http
        .post(
          ApiServices().getOrder,
          headers: {"token": auth},
          body: jsonEncode(params),
        )
        .timeout(const Duration(seconds: 6))
        .then((value) {
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          _assignOrders(orderType, OrderModel.fromJson(response));
        } else {
          _markOrderError(orderType);
        }
      } else {
        _markOrderError(orderType);
      }
    }).catchError((e) {
      debugPrint("getOrders error: $e");
      _markOrderError(orderType);
    });
  }

  void _assignOrders(String orderType, OrderModel model) {
    if (orderType == "Assigned to Driver") {
      newOrderModel.value = model;
    } else if (orderType == "Driver Accepted") {
      activeOrderModel.value = model;
    } else if (orderType == "Picked Up") {
      pickOrderModel.value = model;
    } else if (orderType == "Delivered") {
      deliveredOrderModel.value = model;
    }
  }

  void _markOrderError(String orderType) {
    if (orderType == "Assigned to Driver") {
      newOrderModel.value.error = "true";
      newOrderModel.refresh();
    } else if (orderType == "Driver Accepted") {
      activeOrderModel.value.error = "true";
      activeOrderModel.refresh();
    } else if (orderType == "Picked Up") {
      pickOrderModel.value.error = "true";
      pickOrderModel.refresh();
    } else if (orderType == "Delivered") {
      deliveredOrderModel.value.error = "true";
      deliveredOrderModel.refresh();
    }
  }

  void updateOrders(
      BuildContext context, String orderId, String orderStatus, String from) {
    if (DeliveryDemoData.isDemoMode) {
      DeliveryDemoData.updateOrderStatus(orderId, orderStatus);
      _refreshFromSource(context, from);
      showSnackBar("Order updated to $orderStatus", context);
      return;
    }

    Map<String, String> params = {
      "orderid": orderId,
      "order_type": orderStatus,
    };
    http
        .post(
          ApiServices().updateOrders,
          headers: {"token": auth},
          body: jsonEncode(params),
        )
        .then((value) {
      final response = jsonDecode(value.body);
      if (!context.mounted) return;
      if (response["success"] == "true") {
        _refreshFromSource(context, from);
      } else {
        showSnackBar(
            response["message"]?.toString() ?? "Update failed", context);
      }
    });
  }

  void _refreshFromSource(BuildContext context, String from) {
    if (from == "new") {
      newOrderModel.value = OrderModel();
      getOrders(context, "Assigned to Driver");
      getOrders(context, "Driver Accepted");
    } else if (from == "active") {
      activeOrderModel.value = OrderModel();
      getOrders(context, "Driver Accepted");
      getOrders(context, "Picked Up");
    } else if (from == "pickup") {
      pickOrderModel.value = OrderModel();
      getOrders(context, "Picked Up");
      getOrders(context, "Delivered");
    }
  }

  void getOrderDetails(String? orderId) {
    if (orderId == null) return;
    if (DeliveryDemoData.isDemoMode) {
      orderDetailsModel.value = DeliveryDemoData.getOrderDetails(orderId);
      return;
    }

    Map<String, String> params = {
      "order_id": orderId,
    };
    http
        .post(
      ApiServices().orderDetails,
      headers: {"token": auth},
      body: jsonEncode(params),
    )
        .then((value) {
      orderDetailsModel.value =
          OrderDetailsModel.fromJson(jsonDecode(value.body));
    });
  }
}
