import 'package:chinnaas_deliveryboy/widgets/bottom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SafeArea(
        child: Scaffold(
          body: Obx(
            () => bodyRoutes.elementAt(navController.selectedIndex.value),
          ),
          bottomNavigationBar: bottomNavigationBar(),
        ),
      ),
    );
  }
}
