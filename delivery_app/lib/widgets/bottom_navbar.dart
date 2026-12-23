import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/view/screens/activescreen.dart';
import 'package:chinnaas_deliveryboy/view/screens/completedscreen.dart';
import 'package:chinnaas_deliveryboy/view/screens/home/homescreen.dart';
import 'package:chinnaas_deliveryboy/view/screens/picked_up_orders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

final NavController navController = Get.put(NavController());

final List<Widget> bodyRoutes = <Widget>[
  const HomeScreen(),
  const ActiveScreen(),
  const PickedUpOrders(),
  const CompletedScreen(),
];

Obx bottomNavigationBar() {
  return Obx(
    () => Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.borderColor, width: 1)),
      ),
      child: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        currentIndex: navController.selectedIndex.value,
        onTap: (index) => navController.selectedIndex.value = index,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.inbox_outlined),
            activeIcon: const Icon(Icons.inbox_rounded),
            label: 'New'.tr,
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.assignment_turned_in_outlined),
            activeIcon: Icon(Icons.assignment_turned_in_rounded),
            label: 'Accepted',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.delivery_dining_outlined),
            activeIcon: Icon(Icons.delivery_dining_rounded),
            label: 'Picked-up',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.check_circle_outline_rounded),
            activeIcon: const Icon(Icons.check_circle_rounded),
            label: 'Completed'.tr,
          ),
        ],
      ),
    ),
  );
}

class NavController extends GetxController {
  var selectedIndex = 0.obs;
}
