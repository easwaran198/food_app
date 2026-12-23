import 'package:chinnaas_customer/bindings/home_binding.dart';
import 'package:chinnaas_customer/models/cart_details_model.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_screen.dart';
import 'package:chinnaas_customer/view/screens/orders/orders_screen.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:chinnaas_customer/view/screens/product/product_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../models/order_details_model.dart';
import 'order_controller.dart';

class OrderPlacedScreen extends StatefulWidget {
  const OrderPlacedScreen({Key? key}) : super(key: key);

  @override
  _OrderPlacedScreenState createState() => _OrderPlacedScreenState();
}

class _OrderPlacedScreenState extends State<OrderPlacedScreen>{

  final controller = Get.find<OrderController>();

  var passingParams = Get.arguments;

  @override
  void initState() {
    controller.orderDetailsModel.value = OrderDetailsModel();
    controller.getOrderDetails(context, passingParams['orderID']);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.offAll(() => MainScreen(),
              transition: Transition.rightToLeft, binding: HomeBinding()),
          icon: const Icon(Icons.close_rounded),
        ),
        title: const Text("Order Confirmed"),
      ),
      body: Obx(
        () => controller.orderDetailsModel.value.success == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color:
                                AppColors.successColor.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_circle_rounded,
                            size: 52,
                            color: AppColors.successColor,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Order Placed Successfully!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Waiting for the restaurant to confirm and start preparing your food.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: AppColors.accentColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Order Number",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.5,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                "${passingParams['bookingID']}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  getAllWidgets(),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Get.offAll(() => const OrderScreen(),
                          transition: Transition.rightToLeft),
                      child: const Text(
                        "View My Orders",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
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
      //       addOnName: nameList[key],
      //       addOnPrice: priceList[key]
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
        width: MediaQuery.of(context).size.width,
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
          mainAxisSize: MainAxisSize.max,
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
                    child: Text("${a.addOnName} x ${a.quantity} - ₹${a.addOnPrice}",),
                  ),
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
