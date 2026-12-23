import 'dart:convert';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/models/get_faq_model.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

class OtherControllers extends BaseController{

  var faqModel = GetFAQModel().obs;

  String? phoneNo, email, about;

  var privacy = "".obs;

  @override
  void onInit() {
    super.onInit();
    getFAQ();
    getPrivacy();
    getContact();
  }

  void getFAQ(){
    http.get(ApiServices().getFAQ,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getFAQ response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          faqModel.value = GetFAQModel.fromJson(jsonDecode(value.body));
        }else {
          // showSnackBar(response["message"]!, context);
        }
      }else{
        // showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getPrivacy(){
    http.get(ApiServices().getSettings,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getPrivacy response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          privacy.value = response["privacy"];
        }else {
          // showSnackBar(response["message"]!, context);
        }
      }else{
        // showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getContact(){
    isLoading.value = true;
    http.get(ApiServices().getSettings,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getFAQ response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          phoneNo = response["mobileno"];
          email = response["emailid"];
          about = response["about"];
          isLoading.value = false;
        }else {
          // showSnackBar(response["message"]!, context);
        }
      }else{
        // showSnackBar(value.reasonPhrase!, context);
      }
    });
  }


}