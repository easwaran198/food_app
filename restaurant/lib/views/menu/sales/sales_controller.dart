import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:restuarant/base_controller.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/models/get_payment_model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../config/api_client.dart';

class SalesController extends BaseController {
  String todayOrders = "",
      todaySales = "",
      weekOrder = "",
      weekSales = "",
      monthOrder = "",
      monthSales = "";

  var paymentLists = GetPaymentList().obs;

  var toDateController = TextEditingController();
  var fromDateController = TextEditingController();

  String documentLink = "";
  var isDocumentLink = false.obs;

  @override
  void onInit() {
    documentLink = "";
    paymentLists.value = GetPaymentList();
    toDateController.text = "";
    fromDateController.text = "";
    getSales();
    getPaymentList();
    super.onInit();
  }

  void getSales() {
    isLoading.value = true;
    if (RestaurantDemoData.isDemoMode) {
      todayOrders = "12";
      todaySales = "4280.00";
      weekOrder = "68";
      weekSales = "24590.00";
      monthOrder = "245";
      monthSales = "91240.00";
      isLoading.value = false;
      return;
    }

    http
        .post(
      ApiServices().getSales,
      headers: {"token": appPreference.accessToken ?? ""},
    )
        .timeout(const Duration(seconds: 6))
        .then((value) {
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        todayOrders = response["todaycount"]?.toString() ?? "0";
        todaySales = response["todaysales"]?.toString() ?? "0";
        weekOrder = response["weekcount"]?.toString() ?? "0";
        weekSales = response["weeksales"]?.toString() ?? "0";
        monthOrder = response["monthcount"]?.toString() ?? "0";
        monthSales = response["monthsales"]?.toString() ?? "0";
      }
      isLoading.value = false;
    }).catchError((_) {
      isLoading.value = false;
    });
  }

  void getPaymentList() {
    if (RestaurantDemoData.isDemoMode) {
      paymentLists.value = GetPaymentList(
        success: "true",
        payments: RestaurantDemoData.payments,
      );
      return;
    }

    http
        .post(
      ApiServices().getPaymentList,
      headers: {"token": appPreference.accessToken ?? ""},
    )
        .timeout(const Duration(seconds: 6))
        .then((value) {
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        paymentLists.value = GetPaymentList.fromJson(response);
      } else {
        paymentLists.value = GetPaymentList(success: "false", error: "true");
      }
    }).catchError((_) {
      paymentLists.value = GetPaymentList(success: "false", error: "true");
    });
  }

  void getPaymentReport(BuildContext context) {
    if (toDateController.text.isEmpty || fromDateController.text.isEmpty) {
      showSnackBar("Please select both From and To dates", context);
      return;
    }

    if (RestaurantDemoData.isDemoMode) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Order Report"),
          content: Text(
            "From: ${toDateController.text}\nTo: ${fromDateController.text}\n\nTotal Orders: 68\nTotal Revenue: ₹24,590.00",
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
    final params = {
      "fromdate": toDateController.text,
      "todate": fromDateController.text,
    };
    http
        .post(
      ApiServices().getOrderReport,
      headers: {"token": appPreference.accessToken ?? ""},
      body: jsonEncode(params),
    )
        .then((value) {
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        documentLink = response["report"]?.toString() ?? "";
        openBrowserURL(context);
      } else {
        isDocumentLink.value = false;
        if (context.mounted) {
          showSnackBar(
              response["message"]?.toString() ?? "Report unavailable", context);
        }
      }
    }).catchError((_) {
      isDocumentLink.value = false;
      if (context.mounted) {
        showSnackBar("Unable to generate report", context);
      }
    });
  }

  Future<void> openBrowserURL(BuildContext context) async {
    final Uri uri = Uri.parse(documentLink);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        if (context.mounted) {
          showSnackBar("Could not open report link", context);
        }
      }
    } finally {
      isDocumentLink.value = false;
    }
  }
}
