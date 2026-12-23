import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/styles/light_theme.dart';
import 'package:restuarant/views/authentication/auth.dart';

import 'bindings/main_binding.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Food Partner App',
      debugShowCheckedModeBanner: false,
      theme: light,
      initialBinding: MainBinding(),
      home: Container(
        color: AppColors.primaryColor,
        child: const SafeArea(child: Auth()),
      ),
    );
  }
}
