import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../model/order_details_model.dart';
import 'home/home_controller.dart';
import 'orderdetails.dart';

class ActiveScreen extends StatefulWidget {
  const ActiveScreen({super.key});

  @override
  State<ActiveScreen> createState() => _ActiveScreenState();
}

class _ActiveScreenState extends State<ActiveScreen> {
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    controller.getOrders(context, "Driver Accepted");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Accepted Orders"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.activeOrderModel.value.success == null &&
                controller.activeOrderModel.value.error == null
            ? const Center(child: CircularProgressIndicator())
            : controller.activeOrderModel.value.error == "true" ||
                    (controller.activeOrderModel.value.ordersDetails ?? [])
                        .isEmpty
                ? DeliveryEmptyState(
                    icon: Icons.assignment_turned_in_rounded,
                    title: "No Accepted Orders",
                    subtitle: "Accept a new order to pick it up from the restaurant.",
                    onRefresh: () =>
                        controller.getOrders(context, "Driver Accepted"),
                  )
                : RefreshIndicator(
                    onRefresh: () async =>
                        controller.getOrders(context, "Driver Accepted"),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemCount: controller
                          .activeOrderModel.value.ordersDetails!.length,
                      itemBuilder: (context, index) {
                        final item = controller
                            .activeOrderModel.value.ordersDetails![index];
                        return DeliveryOrderCard(
                          orderNo: item.orderNo ?? item.orderid ?? "",
                          customerName: item.customerName ?? "",
                          createdTime: item.createdTime ?? "",
                          totalCost: item.totalCost ?? "0",
                          statusLabel: "Accepted",
                          statusColor: AppColors.warningColor,
                          statusBgColor: AppColors.warningSoft,
                          actionLabel: "Confirm Pick-Up",
                          actionColor: AppColors.primaryColor,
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
                              "Picked Up",
                              "active",
                            );
                          },
                        );
                      },
                    ),
                  ),
      ),
    );
  }
}
