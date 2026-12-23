import 'package:chinnaas_customer/models/cart_details_model.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:chinnaas_customer/view/screens/carts/checkout.dart';
import 'package:chinnaas_customer/view/screens/carts/coupon.dart';
import 'package:chinnaas_customer/view/screens/orders/orders_placed.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:chinnaas_customer/view/screens/product/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:get/get.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key, String? from}) : super(key: key);

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> implements HomeNavigator{
  String? from;

  final controller = Get.find<ProductController>();

  @override
  void initState() {
    super.initState();
    controller.isLoading.value = false;
    // controller.isOfferApplied.value = false;
    // controller.appliedOfferID.value = "";
    controller.isOfferLoader.value = false;
    if(from == null){
      controller.isLoading.value = true;
      controller.getCartDetails(context, "");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: true,
      child: Scaffold(
        backgroundColor: AppColors.backgroundColorLight,
        appBar: AppBar(
          title: const Text("Your Cart"),
          actions: [
            Obx(
              () => controller.isLoading.value ||
                      !(controller.appPreference.isCartAdded ?? false)
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: TextButton.icon(
                        onPressed: () => controller.clearCart(context),
                        icon: const Icon(Icons.delete_outline_rounded,
                            size: 18, color: AppColors.errorColor),
                        label: const Text(
                          "Clear",
                          style: TextStyle(
                            color: AppColors.errorColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
        body: Obx(() => SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(
                        color: AppColors.primaryColor),
                  )
                : !(controller.appPreference.isCartAdded ?? false)
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.shopping_bag_outlined,
                                size: 64, color: AppColors.textSecondary),
                            SizedBox(height: 14),
                            Text(
                              "Your cart is empty",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              "Add delicious items from a restaurant to get started.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView(
              physics: const ClampingScrollPhysics(),
              children: [
                getCartItems(context),
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.local_offer_outlined,
                              color: AppColors.primaryColor, size: 20),
                          SizedBox(width: 10),
                          Text(
                            "Have a coupon code?",
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shadowColor: Colors.transparent,
                          elevation: 0,
                          backgroundColor: AppColors.accentColor,
                          foregroundColor: AppColors.primaryColor,
                        ),
                        onPressed: () =>
                            navigateScreen(Screens.availableOffers, ""),
                        child: const Text(
                          "Apply Coupon",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Obx(() => controller.isOfferLoader.value ? LinearProgressIndicator()
                     : Column(
                    children: [
                      ListTile(
                        leading: Text("Sub Total"),
                        trailing: Text("₹${double.parse(controller.subTotal).toStringAsFixed(2)}"),
                      ),
                      controller.taxAmount.isEmpty ? Container()
                     :  ListTile(
                        leading: Text("Tax"),
                        trailing: Text("₹${double.parse(controller.taxAmount).toStringAsFixed(2)}"),
                      ),
                      controller.packageCharge.isEmpty ? Container()
                          :  ListTile(
                        leading: Text("Packing Charge"),
                        trailing: Text("₹${double.parse(controller.packageCharge).toStringAsFixed(2)}"),
                      ),

                      controller.deliveryCharge.isEmpty ? Container()
                      : ListTile(
                        leading: Text("Delivery Charges"),
                        trailing: Text("₹${(controller.deliveryCharge == null || controller.deliveryCharge == "0") ?  0 : double.parse(controller.deliveryCharge).toStringAsFixed(2)}"),
                      ),
                      controller.discountValue.isEmpty ? Container()
                      : ListTile(
                        leading: Text(
                          "Offer",
                          style: TextStyle(color: AppColors.primaryColor),
                        ),
                        trailing: Text(
                          "- ₹${double.parse(controller.discountValue).toStringAsFixed(2)}",
                          style: TextStyle(color: AppColors.primaryColor),
                        ),
                      ),
                      Divider(
                        thickness: 1.0,
                      ),
                      ListTile(
                        leading: Text(
                          "Total Payable amount",
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                        trailing: Text(
                          "₹${double.parse(controller.grantTotal).toStringAsFixed(2)}",
                          style: TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                      )
                    ],
                  )),
                ),
              ],
            ),
          ),
        )),
        bottomNavigationBar: Obx(() =>
        !controller.isBottomButtonVisible.value && !controller.appPreference.isCartAdded!
            ? SizedBox()
            : Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (double.parse(controller.subTotal) >
                          double.parse(controller.minPrice)) {
                        navigateScreen(Screens.checkout, "");
                      } else {
                        controller.showSnackBar(
                            "Minimum order amount is ₹${double.parse(controller.minPrice).toStringAsFixed(2)}",
                            context);
                      }
                    },
                    child: const Text(
                      "Proceed to Checkout",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              )),
      ),
    );
  }

  Widget getCartItems(context) {
    List<List<String>> addItems = [];

    List<List<Addons>> addItemsId = [];

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: controller.cartDetails?.cart!.length,
      itemBuilder: (BuildContext context, int index) {
        List<String> tt = [];
        List<Addons> ttId = [];
        if(controller.cartDetails!.cart![index].addon!.length > 0) {
          controller.cartDetails?.cart![index].addon!.forEach((element) {
            if(element.addon != null) {
              tt.add(element.addon!);
              Addons tf = Addons(addonId: element.addonid!, quantity: element.addonQuantity);
              ttId.add(tf);
            }
          });
        }
        if(tt.length != 0)
          addItems.add(tt);
        else
          addItems.add([]);
        if(ttId.length != 0)
          addItemsId.add(ttId);
        else
          addItemsId.add([]);
        return Container(
        margin: EdgeInsetsDirectional.only(top: 10, bottom: 10),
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
          padding: EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    controller.cartDetails!.cart![index].image ?? "",
                    width: 100,
                    height: 85,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Image.asset(
                      Images.placeholder,
                      width: 100,
                      height: 85,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                flex: 7,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            controller.cartDetails!.cart![index].productName!,
                            softWrap: true,
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                        // SizedBox(
                        //   width: 4,
                        // ),
                        // Icon(
                        //   Icons.circle,
                        //   size: 18,
                        //   color: Colors.green,
                        // ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "Price - ₹${double.parse(controller.cartDetails!.cart![index].productprice!).toStringAsFixed(2)}",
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

                    for(Addon item in controller.cartDetails!.cart![index].addon!)
                      Text(item.addon != null ? "${item.addon} x ${item.addonQuantity} - ₹${item.addonprice}" : ""),

                    SizedBox(
                      height: 18,
                    ),
                    SizedBox(
                      width: 80.0,
                      height: 28.0,
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                              color: Color(0xddFFFFFF),
                              border: Border.all(
                                  color: AppColors.primaryColor, width: 1.0),
                              borderRadius: BorderRadius.circular(4.0)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: <Widget>[
                              GestureDetector(
                                  onTap: () {
                                    int qua = int.parse(controller.cartDetails!.cart![index].qty!);
                                    qua = qua -1;
                                    CartItems item = CartItems(
                                      productId: controller.cartDetails!.cart![index].productid,
                                      quantity: qua.toString(),
                                      deliveryOption: "0",
                                      addOns: addItemsId[index]
                                    );
                                    controller.isLoading.value = true;
                                    controller.updateCartAPI(context, item, "cart", controller.cartDetails!.cart![index].cartid);
                                  },
                                  child: Container(
                                      width: 20.0,
                                      child: Center(
                                          child: Text(
                                        '-',
                                        style: TextStyle(
                                            fontSize: 22.0,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.primaryColor,
                                            decoration: TextDecoration.none),
                                      )))),
                              Container(
                                child: Center(
                                    child: Text(
                                      controller.cartDetails!.cart![index].qty!,
                                  style: TextStyle(
                                      fontSize: 18.0,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryColor,
                                      decoration: TextDecoration.none),
                                )),
                              ),
                              GestureDetector(
                                  onTap: () {
                                    int qua = int.parse(controller.cartDetails!.cart![index].qty!);
                                    qua = qua  + 1;
                                    CartItems item = CartItems(
                                        productId: controller.cartDetails!.cart![index].productid,
                                        quantity: qua.toString(),
                                        deliveryOption: "0",
                                        addOns: addItemsId[index].length > 0 ? addItemsId[index] : []
                                    );
                                    controller.isLoading.value = true;
                                    controller.updateCartAPI(context, item, "cart", controller.cartDetails!.cart![index].cartid);
                                    // showModalBottomSheet(
                                    //     context: context,
                                    //     isScrollControlled: true,
                                    //     builder: (context) {
                                    //       return AddCartBottomSheet(context);
                                    //     });
                                  },
                                  child: Container(
                                      width: 20.0,
                                      child: Center(
                                          child: Text(
                                        '+',
                                        style: TextStyle(
                                            fontSize: 22.0,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.primaryColor,
                                            decoration: TextDecoration.none),
                                      )))),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => controller.deleteCartItem(context, controller.cartDetails!.cart![index].cartid!),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Icon(Icons.close,),
                    ],
                  ),
                ),
              )
            ],
          ));
      },
    );
  }

  BottomSheet AddCartBottomSheet(context) => BottomSheet(
      onClosing: () {},
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height / 1.5,
      ),
      builder: (context) => Container(
            padding: EdgeInsets.all(20),
            child: ListView(
              shrinkWrap: true,
              children: [
                Text(
                  "Select Option",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                ListTile(
                  title: Text(
                    "Size",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  trailing: Text(
                    "Select atleast one",
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Delivery'),
                  leading: Radio(
                    value: false,
                    groupValue: false,
                    onChanged: (value) {},
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Take away'),
                  leading: Radio(
                    value: false,
                    groupValue: true,
                    onChanged: (value) {},
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                ListTile(
                  title: Text(
                    "Sauce",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  trailing: Text(
                    "Select atleast one",
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Green chilli'),
                  leading: Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Red Chilli'),
                  leading: Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                ListTile(
                  title: Text(
                    "Add on",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  trailing: Text(
                    "Select atleast one",
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Pepsi'),
                  leading: Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.all(0),
                  title: const Text('Coca-cola'),
                  leading: Checkbox(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // updateCount(1);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart_outlined),
                          SizedBox(
                            width: 10,
                          ),
                          Text("Add to cart"),
                        ],
                      )),
                )
              ],
            ),
          ));

  @override
  navigateScreen(Screens screen, String param) {
    if(screen == Screens.availableOffers){
      controller.getAvailableOffers(context);
      Get.to(() => CouponScreen(),
          transition: Transition.rightToLeft);
    }else if(screen == Screens.checkout){
      controller.deliveryOption.value = "1";
      controller.selectedPayment.value = "1";
      controller.getLocations(context);
      Get.to(() => Checkout(),
          transition: Transition.rightToLeft, arguments: {"bookingID": controller.bookingId});
    }
  }
}
