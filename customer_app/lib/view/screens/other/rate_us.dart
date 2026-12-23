import 'package:chinnaas_customer/navigators/order_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/orders/order_controller.dart';
import 'package:chinnaas_customer/view/screens/orders/order_details.dart';
import 'package:chinnaas_customer/view/screens/orders/review_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RateUsScreen extends StatefulWidget {
  const RateUsScreen({Key? key}) : super(key: key);

  @override
  _RateUsScreenState createState() => _RateUsScreenState();
}

class _RateUsScreenState extends State<RateUsScreen> implements OrderNavigator {
  final controller = Get.find<OrderController>();

  @override
  void initState() {
    controller.getCompletedOrdersList(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Rate Your Orders"),
      ),
      body: Obx(() {
        if (controller.completedOrdersModel.value.success == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }
        if (controller.completedOrdersModel.value.success == "false" &&
            controller.completedOrdersModel.value.error == "true") {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star_outline_rounded,
                    size: 56, color: AppColors.textSecondary),
                SizedBox(height: 12),
                Text(
                  "No completed orders to rate",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          );
        }
        final orders = controller.completedOrdersModel.value.orders!;
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          physics: const ClampingScrollPhysics(),
          itemCount: orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            final order = orders[index];
            if (order.orderStatus != "Delivered") {
              return const SizedBox.shrink();
            }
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
                      Expanded(
                        child: Text(
                          order.shopName ?? "",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        "₹${order.totalPrice ?? ''}",
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Order #${order.orderNo ?? ''} • Delivered",
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.successColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => navigateScreen(
                            OrderScreens.reviews, index.toString()),
                        child: Text(
                          order.isReviewd == "true"
                              ? "View Review"
                              : "Submit Review",
                          style: const TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => navigateScreen(
                            OrderScreens.orderDetails, order.orderId!),
                        child: const Text(
                          "View Details",
                          style: TextStyle(fontWeight: FontWeight.w600),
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
      final order = controller.completedOrdersModel.value.orders![ind];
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
          "from": "rateus"
        },
      );
    }
  }
}
