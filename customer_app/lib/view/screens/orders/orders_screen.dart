import 'package:chinnaas_customer/navigators/order_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/orders/order_controller.dart';
import 'package:chinnaas_customer/view/screens/orders/order_details.dart';
import 'package:chinnaas_customer/view/screens/orders/review_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({Key? key}) : super(key: key);

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> implements OrderNavigator {
  final controller = Get.find<OrderController>();

  @override
  void initState() {
    controller.getOrdersList(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("My Orders"),
      ),
      body: Obx(() {
        if (controller.ordersModel.value.success == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }
        if (controller.ordersModel.value.success == "false" &&
            controller.ordersModel.value.error == "true") {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.receipt_long_outlined,
                    size: 64, color: AppColors.textSecondary),
                SizedBox(height: 14),
                Text(
                  "No orders yet",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Your past and active orders will appear here.",
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }
        final orders = controller.ordersModel.value.orders!;
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
          physics: const ClampingScrollPhysics(),
          itemCount: orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            final order = orders[index];
            final status = order.orderStatus ?? "";
            final isCancelled = status == "Cancelled";
            final statusColor =
                isCancelled ? AppColors.errorColor : AppColors.successColor;
            final priceText =
                (order.totalPrice == null || order.totalPrice!.isEmpty)
                    ? ""
                    : "₹${double.parse(order.totalPrice!).toStringAsFixed(2)}";

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          order.shopName ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        priceText,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order #${order.orderNo ?? ''}",
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 15, color: AppColors.textSecondary),
                      SizedBox(width: 5),
                      Text(
                        "Est. delivery: 45 mins",
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (status == "Delivered")
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side:
                                const BorderSide(color: AppColors.primaryColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () => navigateScreen(
                              OrderScreens.reviews, index.toString()),
                          child: Text(
                            order.isReviewd == "true"
                                ? "View Review"
                                : "Rate Order",
                            style: const TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.w600),
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                      if (!isCancelled)
                        TextButton.icon(
                          onPressed: () => navigateScreen(
                              OrderScreens.orderDetails, order.orderId!),
                          icon: const Text(
                            "View Details",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          label: const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 13,
                            color: AppColors.primaryColor,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  @override
  navigateScreen(OrderScreens screen, String param) {
    if (screen == OrderScreens.orderDetails) {
      controller.getOrderDetails(context, param);
      Get.to(() => const OrderDetails(), transition: Transition.rightToLeft);
    }
    if (screen == OrderScreens.reviews) {
      int ind = int.parse(param);
      final order = controller.ordersModel.value.orders![ind];
      Get.to(
        () => const ReviewScreen(),
        transition: Transition.rightToLeft,
        arguments: {
          "restName": order.shopName!,
          "driverName": order.driver_name ?? "",
          "starRating": order.restaurantReview!,
          "driverReview": order.driverReview ?? "",
          "ratingComment": order.reviewcomment ?? "",
          "isReviewed": order.isReviewd!,
          "orderID": order.orderId!,
          "shopID": order.shopId!,
          "from": "orders"
        },
      );
    }
  }
}
