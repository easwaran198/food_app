import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:restuarant/base_controller.dart';
import 'package:restuarant/config/api_client.dart';
import 'package:restuarant/constants.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:http/http.dart' as http;

class ProfileController extends BaseController {
  HomeNavigator? navigator;
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController packageChargeController = TextEditingController();
  TextEditingController eligibleOrderController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController gstController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController breakfastFromController = TextEditingController();
  TextEditingController breakfastToController = TextEditingController();
  TextEditingController lunchFromController = TextEditingController();
  TextEditingController lunchToController = TextEditingController();
  TextEditingController snacksFromController = TextEditingController();
  TextEditingController snacksToController = TextEditingController();
  TextEditingController dinnerFromController = TextEditingController();
  TextEditingController dinnerToController = TextEditingController();

  var isPackageCharge = false.obs;
  var storeStatus = false.obs;
  var isSessionAdded = [].obs;
  var isPasswordVisible = false.obs;
  var isConfirmVisible = false.obs;
  Map<String,String>? response;

  @override
  void onReady() {
    isLoading.value = true;
    phoneNumberController.text = appPreference.phoneNumber!;
    passwordController.text = appPreference.password!;
    nameController.text = appPreference.name!;
    userNameController.text = appPreference.userName!;
    confirmPasswordController.text = appPreference.password!;
    emailController.text = appPreference.email!;
    packageChargeController.text = appPreference.packageChargeValue!;
    eligibleOrderController.text = appPreference.eligibleOrderValue!;
    locationController.text = appPreference.location!;
    gstController.text = appPreference.gst!;
    isPackageCharge.value = appPreference.packageCharge!;
    storeStatus.value = appPreference.storeStatus!;

    if (sessionDetails.containsKey("fbreakfast")) {
      isSessionAdded.value.add(true);
      breakfastFromController.text = sessionDetails["fbreakfast"]!;
      breakfastToController.text = sessionDetails["tbreakfast"]!;
    } else {
      isSessionAdded.value.add(false);
    }
    if (sessionDetails.containsKey("flunch")) {
      isSessionAdded.value.add(true);
      lunchFromController.text = sessionDetails["flunch"]!;
      lunchToController.text = sessionDetails["tlunch"]!;
    } else {
      isSessionAdded.value.add(false);
    }
    if (sessionDetails.containsKey("fsnacks")) {
      isSessionAdded.value.add(true);
      snacksFromController.text = sessionDetails["fsnacks"]!;
      snacksToController.text = sessionDetails["tsnacks"]!;
    } else {
      isSessionAdded.value.add(false);
    }
    if (sessionDetails.containsKey("fdinner")) {
      isSessionAdded.add(true);
      dinnerFromController.text = sessionDetails["fdinner"]!;
      dinnerToController.text = sessionDetails["tdinner"]!;
    } else {
      isSessionAdded.add(false);
    }
    isLoading.value = false;
    super.onReady();
  }

  void vaildateProfileInputs(context) {
    if (nameController.text.isEmpty) {
      showSnackBar("Enter name", context);
    } else if (phoneNumberController.text.isEmpty) {
      showSnackBar("Enter phone number", context);
    } else if (emailController.text.isEmpty) {
      showSnackBar("Enter email address", context);
    } else if (gstController.text.isEmpty) {
      showSnackBar("Enter GST number", context);
    } else if (userNameController.text.isEmpty) {
      showSnackBar("Enter username", context);
    } else if (passwordController.text.isEmpty) {
      showSnackBar("Enter password", context);
    } else if (confirmPasswordController.text.isEmpty) {
      showSnackBar("Enter confirm password", context);
    } else if (passwordController.text != confirmPasswordController.text) {
      showSnackBar("Confirm password is not match with password", context);
    } else {
      if (!isSessionAdded.value.contains(true)) {
        showSnackBar("Please select any one operating session", context);
      } else if (isSessionAdded.value[0] &&
          (breakfastFromController.text.isEmpty &&
              breakfastToController.text.isEmpty)) {
        showSnackBar("Please select Breakfast timing", context);
      } else if (isSessionAdded.value[1] && (lunchFromController.text.isEmpty &&
          lunchToController.text.isEmpty)) {
        showSnackBar("Please select Lunch timing", context);
      } else if (isSessionAdded.value[2] &&
          (snacksFromController.text.isEmpty &&
              snacksToController.text.isEmpty)) {
        showSnackBar("Please select Snacks timing", context);
      } else if (isSessionAdded.value[3] && (dinnerToController.text.isEmpty &&
          dinnerFromController.text.isEmpty)) {
        showSnackBar("Please select Dinner timing", context);
      } else if(isPackageCharge.value && packageChargeController.text.isEmpty){
        showSnackBar("Please enter package charge", context);
      } else {
        updateProfile(context);
      }
    }
  }

  void updateProfile(context) {
    if (RestaurantDemoData.isDemoMode) {
      appPreference.name = nameController.text;
      appPreference.phoneNumber = phoneNumberController.text;
      appPreference.email = emailController.text;
      appPreference.gst = gstController.text;
      appPreference.location = locationController.text;
      appPreference.packageChargeValue = packageChargeController.text;
      appPreference.eligibleOrderValue = eligibleOrderController.text;
      appPreference.packageCharge = isPackageCharge.value;
      appPreference.storeStatus = storeStatus.value;
      showSnackBar("Profile updated successfully", context);
      navigator?.navigateScreen(HomeScreens.goBack, "");
      return;
    }
    Map<String,String> params ={
    "name": nameController.text,
    "emailid": emailController.text,
    "mobileno": phoneNumberController.text,
    "gst": gstController.text,
    "location": locationController.text,
    "lat": "",
    "long": "",
    "username": userNameController.text,
    "password": passwordController.text,
    "confirm_password": confirmPasswordController.text,
    "fbreakfast": breakfastFromController.text,
    "tbreakfast": breakfastToController.text,
    "flunch": lunchFromController.text,
    "tlunch": lunchToController.text,
    "fsnacks": snacksFromController.text,
    "tsnacks": snacksToController.text,
    "fdinner": dinnerFromController.text,
    "tdinner": dinnerToController.text,
    "packageprice": packageChargeController.text,
    "eligible_order_price": eligibleOrderController.text,
    "package_charge": isPackageCharge.value ? "1" : "0",
    "store_status": storeStatus.value ? "1" : "0"
    };
    print("Update profile params: ${params}");

    http.post(
      ApiServices().editShopProfile,
      headers: {
        "token": appPreference.accessToken!
      },
      body: jsonEncode(params)
    ).then((value) {
      if(value.statusCode == 200){
        final response = jsonDecode(value.body);
        print("Update profile response: ${response.toString()}");
        if (response["success"] == "true") {
          showSnackBar(response["message"], context);
          navigator!.navigateScreen(HomeScreens.goBack, "");
        }else{
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      } else {
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
      print("loginAccount ${response}");
    });
  }
}