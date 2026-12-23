import 'package:chinnaas_customer/models/order_details_model.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../product/product_screen.dart';
import 'order_controller.dart';

class OrderDetails extends StatefulWidget {
  const OrderDetails({Key? key}) : super(key: key);

  @override
  _OrderDetailsState createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {

  final controller = Get.find<OrderController>();

  List timeline = [
    "Order Placed",
    "Accepted",
    "Ready For Delivery",
    "Picked Up",
    "Delivered"
  ];

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.orderDetailsModel.value.success == null
                ? "Order Details"
                : "Order #${controller.orderDetailsModel.value.orderNo!}",
          ),
        ),
      ),
      body: Obx(
        () => controller.orderDetailsModel.value.success == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Order Status",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.successColor
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  controller.orderDetailsModel.value
                                          .orderStatus ??
                                      "",
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: AppColors.successColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 130,
                            width: double.infinity,
                            child: Timeline.tileBuilder(
                              theme: TimelineThemeData(
                                color: AppColors.borderColor,
                                direction: Axis.horizontal,
                              ),
                              builder: TimelineTileBuilder.fromStyle(
                                contentsBuilder: (context, index) {
                                  final isCurrent = timeline[index] ==
                                      controller
                                          .orderDetailsModel.value.orderStatus;
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 16),
                                    child: Text(
                                      timeline[index],
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: isCurrent
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isCurrent
                                            ? AppColors.successColor
                                            : AppColors.textSecondary,
                                      ),
                                    ),
                                  );
                                },
                                itemCount: timeline.length,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Amount Paid",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            "₹${controller.orderDetailsModel.value.orderAmount!}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 10),
                      child: Text(
                        "PURCHASED ITEMS",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    getAllWidgets(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget getAllWidgets(){
    List<Widget> widgetList = [];
    for(int j = 0; j< controller.orderDetailsModel.value.items!.length ; j++){
      List<Addons> addons = [];
      if(controller.orderDetailsModel.value.items![j].addon != null && controller.orderDetailsModel.value.items![j].addon!.length > 0){
        controller.orderDetailsModel.value.items![j].addon!.asMap().forEach((key, value) {
          Addons add_on = Addons(
              addonId: value.addonid,
              addOnName: value.addon,
              quantity: value.addonQty,
              addOnPrice: value.addonprice
          );
          addons.add(add_on);
        });
      }
      // if(controller.orderDetailsModel.value.items![j].addonName!.contains(",")){
      //   var idList = controller.orderDetailsModel.value.items![j].addonId!.split(",");
      //   var nameList = controller.orderDetailsModel.value.items![j].addonName!.split(",");
      //   var priceList = controller.orderDetailsModel.value.items![j].addonPrice!.split(",");
      //   nameList.asMap().forEach((key, value) {
      //     Addons add_on = Addons(
      //         addonId: idList[key],
      //         addOnName: nameList[key],
      //         addOnPrice: priceList[key]
      //     );
      //     addons.add(add_on);
      //   });
      //
      // }else{
      //   Addons add_on = Addons(
      //       addonId: controller.orderDetailsModel.value.items![j].addonId,
      //       addOnName: controller.orderDetailsModel.value.items![j].addonName,
      //       addOnPrice: controller.orderDetailsModel.value.items![j].addonPrice
      //   );
      //   addons.add(add_on);
      // }
      widgetList.add(Container(
        decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 7,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ],
            borderRadius: BorderRadius.circular(10)),
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                controller.orderDetailsModel.value.items![j].itemImage ?? "",
                width: 90,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(
                  Images.placeholder,
                  width: 90,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width / 2,
                  child: Text(
                    controller.orderDetailsModel.value.items![j].itemName!,
                    softWrap: true,
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "Price - ₹${controller.orderDetailsModel.value.items![j].totalPrice!}",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(
                  height: 4,
                ),

                for(Addons a in addons)
                  Container(
                      width: MediaQuery.of(context).size.width / 2.5,
                      child: Text("${a.addOnName} x ${a.quantity} - ₹${a.addOnPrice}")),

                SizedBox(
                  height: 18,
                ),
              ],
            ),
          ],
        ),
      ));
    }
    return Column(
        children: widgetList
    );
  }

}
