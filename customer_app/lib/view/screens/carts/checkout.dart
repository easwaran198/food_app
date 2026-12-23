import 'package:chinnaas_customer/bindings/home_binding.dart';
import 'package:chinnaas_customer/constants.dart';
import 'package:chinnaas_customer/models/location_model.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_screen.dart';
import 'package:chinnaas_customer/view/screens/orders/orders_placed.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class Checkout extends StatefulWidget {
  const Checkout({Key? key}) : super(key: key);

  @override
  _CheckoutState createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> implements HomeNavigator {
  final controller = Get.find<ProductController>();
  late Razorpay _razorpay;

  @override
  void initState() {
    controller.navigator = this;
    controller.getPaymentKey();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    super.initState();
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: Obx(
        () => controller.locationModel.value.success == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primaryColor,
                            AppColors.primaryDark
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Payable",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "₹${controller.grantTotal}",
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle("Order Type"),
                    _card(
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            activeColor: AppColors.primaryColor,
                            title: const Text(
                              'Home Delivery',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: const Text(
                              'Delivered directly to your selected address',
                              style: TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.textSecondary),
                            ),
                            value: "1",
                            groupValue: controller.deliveryOption.value,
                            onChanged: (value) =>
                                controller.deliveryOption.value = value!,
                          ),
                          const Divider(height: 1),
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            activeColor: AppColors.primaryColor,
                            title: const Text(
                              'Take Away',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: const Text(
                              'Pick up your order from the restaurant',
                              style: TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.textSecondary),
                            ),
                            value: "2",
                            groupValue: controller.deliveryOption.value,
                            onChanged: (value) =>
                                controller.deliveryOption.value = value!,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle("Delivery Instructions / Door Details"),
                    _card(
                      child: TextField(
                        controller: controller.orderNotesController,
                        textInputAction: TextInputAction.done,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          hintText:
                              "Door/House No, Street, Landmark, or delivery note",
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle("Delivery Address"),
                    _card(
                      child: Column(
                        children: [
                          for (int i = 0;
                              i < controller.locationModel.value.locations!.length;
                              i++) ...[
                            if (i > 0) const Divider(height: 1),
                            Builder(
                              builder: (context) {
                                final Locations loc = controller
                                    .locationModel.value.locations![i];
                                final label = loc.locationType == "home"
                                    ? "Home Address"
                                    : loc.locationType == "other"
                                        ? "Other Address"
                                        : "Work Address";
                                return RadioListTile<String>(
                                  contentPadding: EdgeInsets.zero,
                                  activeColor: AppColors.primaryColor,
                                  title: Text(
                                    label,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: Text(
                                    loc.location ?? "",
                                    style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary),
                                  ),
                                  value: loc.locationId ?? "",
                                  groupValue: controller.selectedLoc.value,
                                  onChanged: (value) {
                                    controller.selectedLoc.value = value!;
                                  },
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle("Payment Method"),
                    _card(
                      child: Column(
                        children: [
                          if (controller.isCod)
                            RadioListTile<String>(
                              contentPadding: EdgeInsets.zero,
                              activeColor: AppColors.primaryColor,
                              secondary: const Icon(Icons.payments_outlined,
                                  color: AppColors.primaryColor),
                              title: const Text(
                                'Cash on Delivery',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              value: "1",
                              groupValue: controller.selectedPayment.value,
                              onChanged: (value) =>
                                  controller.selectedPayment.value = value!,
                            ),
                          if (controller.isCod && controller.isCard)
                            const Divider(height: 1),
                          if (controller.isCard)
                            RadioListTile<String>(
                              contentPadding: EdgeInsets.zero,
                              activeColor: AppColors.primaryColor,
                              secondary: const Icon(Icons.credit_card_outlined,
                                  color: AppColors.primaryColor),
                              title: const Text(
                                'Credit / Debit Card / UPI',
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              value: "2",
                              groupValue: controller.selectedPayment.value,
                              onChanged: (value) =>
                                  controller.selectedPayment.value = value!,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: controller.placeOrderLoader.value
                            ? null
                            : () async {
                                if (controller
                                    .orderNotesController.text.isNotEmpty) {
                                  if (controller.selectedPayment.value == "1") {
                                    controller.placeOrder(context);
                                  } else {
                                    controller.placeOrderLoader.value = true;
                                    bool firstCall = false;
                                    await controller
                                        .placeOrder(context)
                                        .then((value) {
                                      if (firstCall) {
                                        openCheckout();
                                      }
                                      firstCall = true;
                                    });
                                  }
                                } else {
                                  controller.showSnackBar(
                                      "Please enter delivery address details",
                                      context);
                                }
                              },
                        child: controller.placeOrderLoader.value
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                "Place Order",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  navigateScreen(Screens screen, String param) {
    if (screen == Screens.orderPlaced) {
      Get.offAll(
        () => const OrderPlacedScreen(),
        transition: Transition.rightToLeft,
        arguments: {
          "bookingID": controller.bookingId,
          "orderID": controller.orderid
        },
      );
    } else if (screen == Screens.openCheckout) {
      openCheckout();
    } else if (screen == Screens.home) {
      Get.offAll(
        () => MainScreen(),
        transition: Transition.rightToLeft,
        binding: HomeBinding(),
      );
    }
  }

  Future<void> openCheckout() async {
    String pValue = double.parse(controller.grantTotal).toStringAsFixed(2);
    var priceList = pValue.toString().split(".");
    int paisaValue = int.parse(priceList[0]) * 100;
    paisaValue = paisaValue + int.parse(priceList[1]);
    var options = {
      'key': controller.razorPayKey,
      'amount': paisaValue,
      'name': controller.appPreference.userName,
      'description': "Food App food delivery payment",
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {
        'contact': controller.appPreference.phoneNumber,
        'email': controller.appPreference.email
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    controller.cardPayment(context, response.paymentId!, "success");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    controller.cardPayment(context, "", "failure");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint("External wallet: ${response.walletName}");
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }
}
