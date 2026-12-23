import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/bindings/home_binding.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/category/category.dart';
import 'package:restuarant/views/category/subcategory.dart';
import 'package:restuarant/views/homescreen/home_controller.dart';
import 'package:restuarant/views/menu/completedorders.dart';
import 'package:restuarant/views/menu/fooditems.dart';
import 'package:restuarant/views/menu/offers.dart';
import 'package:restuarant/views/menu/orders/orders.dart';
import 'package:restuarant/views/menu/sales/reports.dart';
import 'package:restuarant/views/others/contact_us.dart';
import 'package:restuarant/views/others/notification.dart';
import 'package:restuarant/views/profile/profile.dart';

import '../menu/sales/sales.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final HomeController itemController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final storeName = (itemController.appPreference.name ?? "").isEmpty
        ? "Restaurant Dashboard"
        : itemController.appPreference.name!;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.storefront_rounded,
                color: AppColors.primaryColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                storeName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: "Notifications",
            onPressed: () => Get.to(
              () => NotificationScreen(),
              transition: Transition.rightToLeft,
            ),
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: "Help",
            onPressed: () => Get.to(
              () => const ContactUs(),
              transition: Transition.rightToLeft,
            ),
            icon: const Icon(Icons.help_outline_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: "Profile",
              onPressed: () => Get.to(
                () => const Profile(),
                transition: Transition.rightToLeft,
                binding: HomeBinding(),
              ),
              icon: const Icon(Icons.account_circle_outlined, size: 26),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryColor, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Store Management",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        storeName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Track live orders, menu items, offers & revenue",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Image.asset(
                    "assets/image/logo.png",
                    width: 88,
                    height: 36,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            "Quick Actions",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.18,
            ),
            itemCount: choices.length,
            itemBuilder: (context, index) => SelectCard(choice: choices[index]),
          ),
        ],
      ),
    );
  }
}

class Choice {
  Choice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.bgColor,
    required this.function,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Color bgColor;
  final Widget Function() function;
}

final List<Choice> choices = <Choice>[
  Choice(
    title: 'Orders',
    subtitle: 'Active & incoming',
    icon: Icons.receipt_long_rounded,
    accentColor: AppColors.primaryColor,
    bgColor: AppColors.primarySoft,
    function: () => const Orders(),
  ),
  Choice(
    title: 'Food Items',
    subtitle: 'Menu & pricing',
    icon: Icons.fastfood_rounded,
    accentColor: AppColors.warningColor,
    bgColor: AppColors.warningSoft,
    function: () => const FoodItems(),
  ),
  Choice(
    title: 'Sales',
    subtitle: 'Daily & monthly',
    icon: Icons.trending_up_rounded,
    accentColor: AppColors.successColor,
    bgColor: AppColors.successSoft,
    function: () => Sales(),
  ),
  Choice(
    title: 'Completed Orders',
    subtitle: 'Order history',
    icon: Icons.check_circle_rounded,
    accentColor: AppColors.infoColor,
    bgColor: AppColors.infoSoft,
    function: () => const CompletedOrders(),
  ),
  Choice(
    title: 'Category',
    subtitle: 'Menu sections',
    icon: Icons.grid_view_rounded,
    accentColor: const Color(0xFF7C3AED),
    bgColor: const Color(0xFFF3E8FF),
    function: () => const Category(),
  ),
  Choice(
    title: 'Sub Category',
    subtitle: 'Nested groups',
    icon: Icons.account_tree_rounded,
    accentColor: const Color(0xFF0891B2),
    bgColor: const Color(0xFFCFFAFE),
    function: () => const SubCategory(),
  ),
  Choice(
    title: 'Offers',
    subtitle: 'Discounts & promos',
    icon: Icons.local_offer_rounded,
    accentColor: AppColors.primaryColor,
    bgColor: AppColors.primarySoft,
    function: () => const OffersList(),
  ),
  Choice(
    title: 'Reports',
    subtitle: 'Statements & payouts',
    icon: Icons.assessment_rounded,
    accentColor: AppColors.successColor,
    bgColor: AppColors.successSoft,
    function: () => Reports(),
  ),
];

class SelectCard extends StatelessWidget {
  const SelectCard({super.key, required this.choice});
  final Choice choice;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () {
          Get.to(choice.function, transition: Transition.rightToLeft);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: choice.bgColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      choice.icon,
                      color: choice.accentColor,
                      size: 24,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    choice.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    choice.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
