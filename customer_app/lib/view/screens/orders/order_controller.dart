import 'dart:convert';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/models/order_details_model.dart';
import 'package:chinnaas_customer/models/order_model.dart';
import 'package:chinnaas_customer/navigators/order_navigator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

class OrderController extends BaseController{

  OrderNavigator? navigator;

  var ordersModel = OrdersModel().obs;

  var completedOrdersModel = OrdersModel().obs;

  var orderDetailsModel = OrderDetailsModel().obs;

  int statusIndex = 0 ;

  String restName = "", driverName = "", restRating = "",driverRating ="", shopId = "", orderID = "", isReviewed = "0", from = "";

  TextEditingController commentController = TextEditingController();


  void getOrdersList(context){
    http.get(ApiServices().getOrdersList,
    headers: {
      "token": appPreference.accessToken!
    }).then((value) {
      if(value.statusCode == 200) {
        print("getOrdersList response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          ordersModel.value = OrdersModel.fromJson(jsonDecode(value.body));
        }else {
          isLoading.value = false;
          ordersModel.value.success = "false";
          ordersModel.value.error = "true";
          ordersModel.refresh();
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        ordersModel.value.success = "false";
        ordersModel.value.error = "true";
        ordersModel.refresh();
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void cancelOrder(context, String orderId){
    var params = {
      "orderid": orderId
    };
    http.post(ApiServices().cancelOrder,
        headers: {
          "token": appPreference.accessToken!
        },
    body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("cancelOrder response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          ordersModel.value = OrdersModel();
          getOrdersList(context);
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getOrderDetails(context, String orderId){
    var params = {
      "order_id": orderId
    };
    http.post(ApiServices().getOrderDetails,
        headers: {
          "token": appPreference.accessToken!
        },
        body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("getOrderDetails response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
         orderDetailsModel.value = OrderDetailsModel.fromJson(jsonDecode(value.body));
         orderDetailsModel.refresh();
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void addReview(context){
    var params = {
      "orderid": orderID,
      "shopid": shopId,
      "order_rating": restRating,
      "driver_rating": driverRating,
      "comment": commentController.text
    };
    print("Add Review Params ${params}");
    http.post(ApiServices().addReview,
        headers: {
          "token": appPreference.accessToken!
        },
        body: jsonEncode(params)).then((value) {
        print("addReview response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          showSnackBar("Reviews updated", context);
          if(from == "orders") {
            getOrdersList(context);
          } else{
            getCompletedOrdersList(context);
          }
          Get.back();
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void getCompletedOrdersList(context){
    http.get(ApiServices().getOrdersList,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {

        print("getCompletedOrdersList response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          completedOrdersModel.value = OrdersModel.fromJson(jsonDecode(value.body));
        }else {
          isLoading.value = false;
          completedOrdersModel.value.success = "false";
          completedOrdersModel.value.error = "true";
          completedOrdersModel.refresh();
          showSnackBar(response["message"]!, context);
        }
      // }else{
      //   isLoading.value = false;
      //   ordersModel.value.success = "false";
      //   ordersModel.value.error = "true";
      //   ordersModel.refresh();
      //   showSnackBar(value.reasonPhrase!, context);
      // }
    });
  }

}