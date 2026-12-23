import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/models/get_orders_model.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/menu/orders/order_controller.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> with TickerProviderStateMixin {
  final OrderController controller = Get.put(OrderController());

  @override
  void initState() {
    super.initState();
    controller.ordersList.value = GetOrdersModel();
    controller.tabController = TabController(vsync: this, length: 3);
    controller.getOrdersList(context, "Order Placed");
    controller.tabController?.addListener(_setActiveTabIndex);
  }

  void _setActiveTabIndex() {
    if (controller.tabController?.indexIsChanging ?? false) return;
    controller.ordersList.value = GetOrdersModel();
    if (controller.tabController?.index == 0) {
      controller.getOrdersList(context, "Order Placed");
    } else if (controller.tabController?.index == 1) {
      controller.getOrdersList(context, "Accepted");
    } else {
      controller.getOrdersList(context, "Ready for Delivery");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Orders"),
        bottom: TabBar(
          controller: controller.tabController,
          labelColor: AppColors.primaryColor,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryColor,
          indicatorWeight: 2.5,
          labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
          tabs: const [
            Tab(text: "Placed"),
            Tab(text: "Assigned"),
            Tab(text: "Ready for Delivery"),
          ],
        ),
      ),
      body: Obx(
        () => controller.ordersList.value.success == null
            ? const Center(child: CircularProgressIndicator())
            : controller.ordersList.value.orders == null ||
                    controller.ordersList.value.orders!.isEmpty
                ? const Center(
                    child: Text(
                      "No Orders Found",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : TabBarView(
                    controller: controller.tabController,
                    children: [
                      _buildOrderList("placed"),
                      _buildOrderList("picked"),
                      _buildOrderList("delivery"),
                    ],
                  ),
      ),
    );
  }

  Widget _buildOrderList(String from) {
    final orders = controller.ordersList.value.orders ?? [];
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final order = orders[index];
        final items = order.items ?? [];
        if (items.isEmpty) return const SizedBox.shrink();

        final totalStr = (order.totalPrice ?? "").isEmpty
            ? "0.00"
            : double.tryParse(order.totalPrice!)?.toStringAsFixed(2) ??
                order.totalPrice!;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "#${order.orderNo ?? ''}",
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                  Text(
                    "₹$totalStr",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final item in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${item.itemName ?? ''} × ${item.itemQty ?? '1'}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      for (final addOn in item.addon ?? [])
                        Text(
                          "  + ${addOn.addon ?? ''} × ${addOn.addonQty ?? '1'}",
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.warningSoft,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "OTP: ${order.otp ?? ''}",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.warningColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      order.orderTime ?? "",
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
              if (from != 'delivery') ...[
                const SizedBox(height: 12),
                const Divider(height: 1, color: AppColors.borderColor),
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 44),
                    backgroundColor: AppColors.successColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    controller.isLoading.value = true;
                    if (order.orderStatus == "Order Placed") {
                      controller.changeOrderStatus(
                        context,
                        "Accepted",
                        order.orderId!,
                      );
                    } else {
                      controller.changeOrderStatus(
                        context,
                        "Ready For Delivery",
                        order.orderId!,
                      );
                    }
                  },
                  child: Text(
                    order.orderStatus == "Order Placed"
                        ? "Accept Order"
                        : "Mark Ready for Delivery",
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
