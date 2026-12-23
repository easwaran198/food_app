import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/view/screens/orderdetails.dart';
import 'package:chinnaas_deliveryboy/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../model/order_details_model.dart';
import 'home/home_controller.dart';

class CompletedScreen extends StatefulWidget {
  const CompletedScreen({super.key});

  @override
  State<CompletedScreen> createState() => _CompletedScreenState();
}

class _CompletedScreenState extends State<CompletedScreen> {
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    controller.getOrders(context, "Delivered");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Completed Orders"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.deliveredOrderModel.value.success == null &&
                controller.deliveredOrderModel.value.error == null
            ? const Center(child: CircularProgressIndicator())
            : controller.deliveredOrderModel.value.error == "true" ||
                    (controller.deliveredOrderModel.value.ordersDetails ?? [])
                        .isEmpty
                ? DeliveryEmptyState(
                    icon: Icons.check_circle_rounded,
                    title: "No Completed Orders",
                    subtitle: "Delivered orders history will appear here.",
                    onRefresh: () => controller.getOrders(context, "Delivered"),
                  )
                : RefreshIndicator(
                    onRefresh: () async =>
                        controller.getOrders(context, "Delivered"),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemCount: controller
                          .deliveredOrderModel.value.ordersDetails!.length,
                      itemBuilder: (context, index) {
                        final item = controller
                            .deliveredOrderModel.value.ordersDetails![index];
                        return DeliveryOrderCard(
                          orderNo: item.orderNo ?? item.orderid ?? "",
                          customerName: item.customerName ?? "",
                          createdTime: item.createdTime ?? "",
                          totalCost: item.totalCost ?? "0",
                          statusLabel: "Delivered",
                          statusColor: AppColors.successColor,
                          statusBgColor: AppColors.successSoft,
                          onTap: () {
                            controller.orderDetailsModel.value =
                                OrderDetailsModel();
                            Get.to(
                              () => OrderDetails(orderStatus: "${item.orderid}"),
                              transition: Transition.rightToLeft,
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
