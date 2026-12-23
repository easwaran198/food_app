import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/menu/sales/sales_controller.dart';

class Sales extends StatelessWidget {
  Sales({super.key});

  final controller = Get.find<SalesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sales Overview"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _SalesKpiCard(
                    title: "Today's Performance",
                    ordersText: controller.todayOrders.isNotEmpty &&
                            controller.todayOrders != "0"
                        ? "${controller.todayOrders} Orders"
                        : "0 Orders",
                    salesText: controller.todaySales.isNotEmpty &&
                            controller.todaySales != "0"
                        ? "₹${double.parse(controller.todaySales).toStringAsFixed(2)}"
                        : "₹0.00",
                    icon: Icons.today_rounded,
                    accentColor: AppColors.primaryColor,
                    bgColor: AppColors.primarySoft,
                  ),
                  const SizedBox(height: 12),
                  _SalesKpiCard(
                    title: "This Week",
                    ordersText: controller.weekOrder.isNotEmpty &&
                            controller.weekOrder != "0"
                        ? "${controller.weekOrder} Orders"
                        : "0 Orders",
                    salesText: controller.weekSales.isNotEmpty &&
                            controller.weekSales != "0"
                        ? "₹${double.parse(controller.weekSales).toStringAsFixed(2)}"
                        : "₹0.00",
                    icon: Icons.date_range_rounded,
                    accentColor: AppColors.infoColor,
                    bgColor: AppColors.infoSoft,
                  ),
                  const SizedBox(height: 12),
                  _SalesKpiCard(
                    title: "This Month",
                    ordersText: controller.monthOrder.isNotEmpty &&
                            controller.monthOrder != "0"
                        ? "${controller.monthOrder} Orders"
                        : "0 Orders",
                    salesText: controller.monthSales.isNotEmpty &&
                            controller.monthSales != "0"
                        ? "₹${double.parse(controller.monthSales).toStringAsFixed(2)}"
                        : "₹0.00",
                    icon: Icons.calendar_month_rounded,
                    accentColor: AppColors.successColor,
                    bgColor: AppColors.successSoft,
                  ),
                ],
              ),
      ),
    );
  }
}

class _SalesKpiCard extends StatelessWidget {
  final String title;
  final String ordersText;
  final String salesText;
  final IconData icon;
  final Color accentColor;
  final Color bgColor;

  const _SalesKpiCard({
    required this.title,
    required this.ordersText,
    required this.salesText,
    required this.icon,
    required this.accentColor,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accentColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  salesText,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  ordersText,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: accentColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
