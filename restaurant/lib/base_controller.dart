import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'preference/app_preference.dart';

class BaseController extends GetxController {
  var isLoading = false.obs;
  final Connectivity _connectivity = Connectivity();
  final AppPreference appPreference = Get.find();

  void setIsLoading(bool loading) {
    isLoading.value = loading;
  }

  void hideSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  void showSnackBar(String msg, BuildContext context) {
    hideSnackBar(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  void showSnackBarWithRetry(
      String msg, Function calledFunction, BuildContext context) {
    hideSnackBar(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(days: 1),
        action: SnackBarAction(
          label: "RETRY",
          textColor: Colors.white,
          onPressed: () {
            debugPrint("On Retry click");
            checkNetwork(context, calledFunction);
          },
        ),
      ),
    );
  }

  Future<void> checkNetwork(
      BuildContext context, Function calledFunction) async {
    debugPrint("Check internet is called");
    try {
      final List<ConnectivityResult> connectivityResult =
          await _connectivity.checkConnectivity();
      debugPrint("connectivityResult $connectivityResult");
      if (!context.mounted) return;
      if (connectivityResult.isEmpty ||
          connectivityResult.contains(ConnectivityResult.none)) {
        debugPrint("No internet");
        showSnackBarWithRetry("You are offline", calledFunction, context);
      } else {
        isLoading.value = false;
        hideSnackBar(context);
        calledFunction(context);
      }
    } on Exception catch (e) {
      debugPrint(e.toString());
    }
  }
}
