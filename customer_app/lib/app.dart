import 'package:chinnaas_customer/preference/app_preference.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/styles/light_theme.dart';
import 'package:chinnaas_customer/view/screens/auth/auth_page/authentication.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app_localization.dart';
import 'bindings/home_binding.dart';
import 'bindings/main_binding.dart';

class MyApp extends StatelessWidget {

  static final MyApp _instance = MyApp._internal();

  const MyApp._internal();



  factory MyApp() {

    return _instance;
  }
  @override
  Widget build(BuildContext context) {
    // getLaunchScreen();
    return GetMaterialApp(
      title: 'Food App',
      initialBinding: MainBinding(),
      locale: LocalizationService.locale,
      translations: LocalizationService(),
      defaultTransition: Transition.leftToRight,
      debugShowCheckedModeBanner: false,
      theme: light,
      home: Container(
          color: AppColors.primaryColor,
          child: SafeArea(child: AuthenticationScreen())),
    );
  }

  // getLaunchScreen(){
  //   final AppPreference appPreference = Get.find();
  //   print("preference?.accessToken${appPreference.accessToken}");
  // }
}
