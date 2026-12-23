import 'dart:convert';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/models/location_model.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

class AddressController extends BaseController{

  var locationModel = LocationModel().obs;

  @override
  void onInit() {
    super.onInit();
  }

  void getLocations(context){
    http.get(ApiServices().getLocation,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getLocations response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          locationModel.value = LocationModel.fromJson(jsonDecode(value.body));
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


}