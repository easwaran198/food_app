import 'package:chinnaas_deliveryboy/bindings/initial_binding.dart';
import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/styles/light_theme.dart';
import 'package:chinnaas_deliveryboy/view/authentication/auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Food Delivery App',
      initialBinding: InititalBinding(),
      debugShowCheckedModeBanner: false,
      theme: light,
      home: Container(
        color: AppColors.primaryColor,
        child: const SafeArea(child: Auth()),
      ),
    );
  }
}
