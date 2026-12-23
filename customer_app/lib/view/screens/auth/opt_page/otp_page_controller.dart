import 'dart:convert';
import 'dart:io';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/navigators/auth_navigator.dart';
import 'package:chinnaas_customer/view/screens/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../../constants.dart';

class OtpPageController extends BaseController {

  AuthNavigator? navigator;
  TextEditingController pinCoderController = TextEditingController();
  var passingParams;

  void vaildatePinCode(context){
    isLoading.value = true;
    var pinCode = pinCoderController.text;
    if(pinCode.isEmpty || pinCode.length < 4){
      isLoading.value = false;
      showSnackBar("enter_valid_pin_code".tr, context);
    }else{
      verifyOTP(context);
    }
  }

  Future<void> verifyOTP(context) async {
    Map<String,String> params = {
      "usertype": passingParams["userType"],
      "userid": passingParams["userId"],
      "otp": pinCoderController.text,
      "mobileno": "+91${appPreference.phoneNumber}",
      "devicekey": appPreference.deviceID!
    };

    http.post(ApiServices().verifyOTP,
        body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("sendOTP response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          appPreference.accessToken = response["token"];
          getAdminStatus(context, "");

        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });

  }

  void getProfile(context){
    http.get(ApiServices().getProfile,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getProfile response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          if(response["name"] == null || response["name"].toString().isEmpty){
            Get.to(() => ProfileScreen("login"),
                transition: Transition.rightToLeft);
          }else {
            appPreference.userName = response["name"];
            appPreference.email = response["emailid"];
            isLoading.value = false;
            if(response["location_type"].toString().isEmpty) {
              navigator!.navigateScreen(AuthScreens.getLoc, "");
            }
            else {
              appPreference.deliveryAddress = response["location"];
              navigator!.navigateScreen(AuthScreens.home, "");
            }
          }
        }else {
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getAdminStatus(context, String from){
    http.get(ApiServices().getAdminStatus,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      print("getAdminStatus response ${value.body}");
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        if(response["open_status"] == "1") {
          getProfile(context);
        }else{
          isLoading.value = false;
          Get.defaultDialog(
            title: "Admin is Closed",
            textConfirm: "OK",
            content: Container(
                padding: EdgeInsetsDirectional.all(20),
                child: Text("Please check after some times.")
            ),
            confirm: InkWell(
              onTap: () {
                if(Platform.isIOS){
                  exit(0);
                }else {
                  SystemNavigator.pop();
                }
              },
              child: Container(
                  padding: EdgeInsetsDirectional.all(10),
                  decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text("OK", style: TextStyle(color: Colors.white))
              ),
            ),
          );
        }
      }else {
        if(response["message"] == "Invalid Token")
          showSnackBar("Session Expired", context);
        appPreference.removePreference();
        isLoading.value = false;
      }
    });
  }



}
