import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:restuarant/base_controller.dart';
import 'package:restuarant/config/api_client.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/models/get_orders_model.dart';
import 'package:restuarant/navigators/home_navigator.dart';

class OrderController extends BaseController {
  HomeNavigator? navigator;
  TabController? tabController;
  var ordersList = GetOrdersModel().obs;

  void getOrdersList(BuildContext context, String type) {
    if (RestaurantDemoData.isDemoMode) {
      final normalized = type.toLowerCase();
      final filtered = RestaurantDemoData.orders
          .where((o) => (o.orderStatus ?? "").toLowerCase() == normalized)
          .toList();
      ordersList.value = GetOrdersModel(
        success: "true",
        error: null,
        orders: filtered,
      );
      return;
    }

    final params = {"order_type": type};
    http
        .post(
      ApiServices().getOrders,
      headers: {"token": appPreference.accessToken ?? ""},
      body: jsonEncode(params),
    )
        .timeout(const Duration(seconds: 6))
        .then((value) {
      if (!context.mounted) return;
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          ordersList.value = GetOrdersModel.fromJson(response);
        } else {
          ordersList.value = GetOrdersModel(success: "true", orders: []);
        }
      } else {
        ordersList.value = GetOrdersModel(success: "true", orders: []);
        showSnackBar(value.reasonPhrase ?? "Server error", context);
      }
    }).catchError((e) {
      ordersList.value = GetOrdersModel(success: "true", orders: []);
      if (context.mounted) {
        showSnackBar("Unable to load orders", context);
      }
    });
  }

  void changeOrderStatus(BuildContext context, String status, String orderId) {
    if (RestaurantDemoData.isDemoMode) {
      final idx =
          RestaurantDemoData.orders.indexWhere((o) => o.orderId == orderId);
      if (idx != -1) {
        RestaurantDemoData.orders[idx].orderStatus = status;
      }
      isLoading.value = false;
      showSnackBar("Order status updated to $status", context);
      ordersList.value = GetOrdersModel();
      if (status == "Accepted") {
        getOrdersList(context, "Order Placed");
      } else {
        getOrdersList(context, "Accepted");
      }
      return;
    }

    final params = {
      "orderid": orderId,
      "order_type": status,
    };
    http
        .post(
      ApiServices().changeOrderStatus,
      headers: {"token": appPreference.accessToken ?? ""},
      body: jsonEncode(params),
    )
        .then((value) {
      if (!context.mounted) return;
      isLoading.value = false;
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          showSnackBar(
              response["message"]?.toString() ?? "Order updated", context);
          ordersList.value = GetOrdersModel();
          if (status == "Accepted") {
            getOrdersList(context, "Order Placed");
          } else {
            getOrdersList(context, "Accepted");
          }
        } else {
          showSnackBar(
              response["message"]?.toString() ?? "Update failed", context);
        }
      } else {
        showSnackBar(value.reasonPhrase ?? "Server error", context);
      }
    });
  }
}
