import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/carts/carts_screen.dart';
import 'package:chinnaas_customer/view/screens/home/home_screen.dart';
import 'package:chinnaas_customer/view/screens/orders/orders_screen.dart';
import 'package:chinnaas_customer/view/screens/profile/profile_screen.dart';
import 'package:floating_bottom_navigation_bar/floating_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final NavController navController = Get.put(NavController());

final List<Widget> bodyRoutes = <Widget>[
  HomeScreen(),
  CartScreen(from: "home"),
  OrderScreen(),
  ProfileScreen("home"),
];

Obx bottomNavigationBar() {
  return Obx(
    () => Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 8.0),
          child: FloatingNavbar(
            borderRadius: 16,
            itemBorderRadius: 12,
            selectedBackgroundColor: Colors.white.withValues(alpha: 0.2),
            backgroundColor: AppColors.primaryColor,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            items: [
              FloatingNavbarItem(icon: Icons.home_rounded, title: 'Home'.tr),
              FloatingNavbarItem(
                  icon: Icons.shopping_bag_rounded, title: 'Cart'),
              FloatingNavbarItem(
                  icon: Icons.receipt_long_rounded, title: 'Orders'.tr),
              FloatingNavbarItem(
                  icon: Icons.person_rounded, title: 'Profile'.tr)
            ],
            currentIndex: navController.selectedIndex.value,
            onTap: (index) => navController.selectedIndex.value = index,
          ),
        ),
      ],
    ),
  );
}

//NavController
class NavController extends GetxController {
  var selectedIndex = 0.obs;
}
