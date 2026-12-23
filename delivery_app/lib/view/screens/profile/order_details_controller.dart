import 'dart:convert';

import 'package:chinnaas_deliveryboy/base_controller.dart';
import 'package:chinnaas_deliveryboy/model/order_details_model.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../config/api_client.dart';
import '../../../constants.dart';

class OrderDetailsController extends BaseController {
  var orderDetailsModel = OrderDetailsModel().obs;

  void getOrderDetails(String? orderId) {
    if (orderId == null) return;
    Map<String, String> params = {
      "order_id": orderId,
    };
    debugPrint("getOrderDetails Token: $auth");
    debugPrint("getOrderDetails params: $params");
    http
        .post(
      ApiServices().orderDetails,
      headers: {
        "token": auth,
      },
      body: jsonEncode(params),
    )
        .then((value) {
      debugPrint("getOrderDetails Response ${(jsonDecode(value.body))}");
      orderDetailsModel.value =
          OrderDetailsModel.fromJson(jsonDecode(value.body));
    });
  }
}
