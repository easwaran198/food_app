import 'package:chinnaas_deliveryboy/navigator/main_navigator.dart';
import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/view/screens/home/home_controller.dart';
import 'package:chinnaas_deliveryboy/view/screens/orderdetails.dart';
import 'package:chinnaas_deliveryboy/view/screens/profile/profile.dart';
import 'package:chinnaas_deliveryboy/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../model/order_details_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> implements MainNavigator {
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    controller.navigator = this;
    controller.isLoading.value = true;
    controller.getOrders(context, "Assigned to Driver");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Obx(
          () => controller.locationLoader.value
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primaryColor,
                  ),
                )
              : Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.location_on_rounded,
                        color: AppColors.primaryColor,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "New Orders",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            (controller.appPreference.currentLocation ?? "")
                                    .isEmpty
                                ? "Tap refresh for location"
                                : controller.appPreference.currentLocation!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
        actions: [
          Obx(
            () => controller.isDocumentLink.value
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : IconButton(
                    tooltip: "Download Report",
                    onPressed: () => controller.getDownloadReport(context),
                    icon: const Icon(Icons.summarize_outlined),
                  ),
          ),
          IconButton(
            tooltip: "Refresh Location",
            onPressed: () {
              controller.locationLoader.value = true;
              controller.getLocation();
            },
            icon: const Icon(Icons.my_location_rounded),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: "Profile",
              onPressed: () {
                Get.to(
                  () => const ProfileScreen(),
                  transition: Transition.rightToLeft,
                );
              },
              icon: const Icon(Icons.account_circle_outlined, size: 26),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => (controller.newOrderModel.value.success == null &&
                controller.newOrderModel.value.error == null)
            ? const Center(child: CircularProgressIndicator())
            : controller.newOrderModel.value.error == "true" ||
                    (controller.newOrderModel.value.ordersDetails ?? []).isEmpty
                ? DeliveryEmptyState(
                    icon: Icons.inbox_rounded,
                    title: "No New Orders",
                    subtitle: "New delivery requests will appear here.",
                    onRefresh: () =>
                        controller.getOrders(context, "Assigned to Driver"),
                  )
                : RefreshIndicator(
                    onRefresh: () async =>
                        controller.getOrders(context, "Assigned to Driver"),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemCount:
                          controller.newOrderModel.value.ordersDetails!.length,
                      itemBuilder: (context, index) {
                        final item =
                            controller.newOrderModel.value.ordersDetails![index];
                        return DeliveryOrderCard(
                          orderNo: item.orderNo ?? item.orderid ?? "",
                          customerName: item.customerName ?? "",
                          createdTime: item.createdTime ?? "",
                          totalCost: item.totalCost ?? "0",
                          statusLabel: "New Request",
                          statusColor: AppColors.infoColor,
                          statusBgColor: AppColors.infoSoft,
                          actionLabel: "Accept Order",
                          actionColor: AppColors.successColor,
                          onTap: () {
                            controller.orderDetailsModel.value =
                                OrderDetailsModel();
                            Get.to(
                              () => OrderDetails(orderStatus: "${item.orderid}"),
                              transition: Transition.rightToLeft,
                            );
                          },
                          onActionPressed: () {
                            controller.updateOrders(
                              context,
                              item.orderid!,
                              "Driver Accepted",
                              "new",
                            );
                          },
                        );
                      },
                    ),
                  ),
      ),
    );
  }

  @override
  void navigateScreen(MainScreens screen, String param) {}
}
