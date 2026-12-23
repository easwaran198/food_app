import 'dart:convert';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

import '../../../bindings/home_binding.dart';
import '../mainscreen/main_screen.dart';

class ProfileController extends BaseController{

  var isProfileLoad = false.obs;

  TextEditingController username = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();




  void getProfile(context){
    http.get(ApiServices().getProfile,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getProfile response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          username.text = response["name"];
          email.text = response["emailid"];
          // phoneNumber.text = response["mobileno"];
          isProfileLoad.value = false;
        }else {
          isProfileLoad.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void vaildateProfile(context, String? from){
    isProfileLoad.value = true;
    if(username.text.trim().isEmpty){
      showSnackBar("Please enter Username", context);
    } else if(email.text.trim().isEmpty){
      showSnackBar("Please enter Email address", context);
    } else if(phoneNumber.text.trim().isEmpty){
      showSnackBar("Please enter Phone number", context);
    } else{
      updateProfile(context,from);
    }
    isProfileLoad.value = false;
  }

  void updateProfile(context, String? from){
    Map<String,String> params = {
      "name" : username.text,
      "mobileno" : phoneNumber.text,
      "emailid" : email.text
    };
    print("updateProfile request: ${params} ");
    http.post(ApiServices().updateProfile,
        headers: {
          "token": appPreference.accessToken!
        },
      body: jsonEncode(params)
    ).then((value) {
      if(value.statusCode == 200) {
        print("updateProfile response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          showSnackBar("Profile updated", context);
          isProfileLoad.value = false;
          appPreference.userName = username.text;
          appPreference.email = email.text;
          appPreference.phoneNumber = phoneNumber.text;
          if(from == "login"){
            if(appPreference.deliveryAddress!.isEmpty) {
              Get.to(() => GetLocation(), arguments: {"from": "auth"},
                  transition: Transition.rightToLeft,binding: HomeBinding());
            }else{
              Get.offAll(() => MainScreen(), transition: Transition.rightToLeft,binding: HomeBinding());
            }
          }
        }else {
          isProfileLoad.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

}