import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../model/order_details_model.dart';
import 'home/home_controller.dart';
import 'orderdetails.dart';

class PickedUpOrders extends StatefulWidget {
  const PickedUpOrders({super.key});

  @override
  State<PickedUpOrders> createState() => _PickedUpOrdersState();
}

class _PickedUpOrdersState extends State<PickedUpOrders> {
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    controller.getOrders(context, "Picked Up");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Picked-up Orders"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.pickOrderModel.value.success == null &&
                controller.pickOrderModel.value.error == null
            ? const Center(child: CircularProgressIndicator())
            : controller.pickOrderModel.value.error == "true" ||
                    (controller.pickOrderModel.value.ordersDetails ?? [])
                        .isEmpty
                ? DeliveryEmptyState(
                    icon: Icons.delivery_dining_rounded,
                    title: "No Picked-up Orders",
                    subtitle: "Orders you pick up for delivery will appear here.",
                    onRefresh: () => controller.getOrders(context, "Picked Up"),
                  )
                : RefreshIndicator(
                    onRefresh: () async =>
                        controller.getOrders(context, "Picked Up"),
                    child: ListView.separated(
                      padding: const EdgeInsets.all(16),
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemCount:
                          controller.pickOrderModel.value.ordersDetails!.length,
                      itemBuilder: (context, index) {
                        final item = controller
                            .pickOrderModel.value.ordersDetails![index];
                        return DeliveryOrderCard(
                          orderNo: item.orderNo ?? item.orderid ?? "",
                          customerName: item.customerName ?? "",
                          createdTime: item.createdTime ?? "",
                          totalCost: item.totalCost ?? "0",
                          statusLabel: "On the Way",
                          statusColor: AppColors.primaryColor,
                          statusBgColor: AppColors.primarySoft,
                          actionLabel: "Mark Delivered",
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
                              "Delivered",
                              "pickup",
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
