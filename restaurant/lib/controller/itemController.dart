import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/base_controller.dart';
import 'package:restuarant/navigators/home_navigator.dart';

class ItemController extends BaseController {

  HomeNavigator? navigator;
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController gstController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  bool isPackageCharge = false;

  List CheckBox = [];
  bool switchPackage = false;
  List Session = [];
  void SwitchPackage(value) {
    switchPackage = value;
    update();
  }

  bool switchFooditem = true;
  void SwitchFoodItem(value) {
    switchFooditem = value;
    update();
  }

  bool switchOffer = true;
  void SwitchOffer(value) {
    switchOffer = value;
    update();
  }

  void sessionController(value) {
    if (Session.contains(value)) {
      Session.remove(value);
    } else {
      Session.add(value);
    }
    update();
  }

  void checkBoxController(value) {
    if (CheckBox.contains(value)) {
      CheckBox.remove(value);
    } else {
      CheckBox.add(value);
    }
    update();
  }
}
