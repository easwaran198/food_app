import 'package:chinnaas_customer/view/widgets/bottom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          body: Obx(
              () => bodyRoutes.elementAt(navController.selectedIndex.value)),
          bottomNavigationBar: bottomNavigationBar(),
        ),
      ),
    );
  }
}
