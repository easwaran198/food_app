import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CouponScreen extends StatelessWidget {
  CouponScreen({Key? key}) : super(key: key);

  final controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Available Coupons"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          if (controller.availableOffers.value.success == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            );
          }
          if (controller.availableOffers.value.success == "false" ||
              (controller.availableOffers.value.offers ?? []).isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_offer_outlined,
                      size: 54, color: AppColors.textSecondary),
                  SizedBox(height: 12),
                  Text(
                    "No coupons available",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Check back later for new promo codes.",
                    style: TextStyle(
                        fontSize: 13.5, color: AppColors.textSecondary),
                  ),
                ],
              ),
            );
          }
          final offers = controller.availableOffers.value.offers!;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 4, bottom: 12),
                child: Text(
                  "TAP APPLY TO REDEEM",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: offers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (BuildContext context, int index) {
                    final offer = offers[index];
                    final isApplied =
                        controller.appliedOfferID.value == offer.offerId;
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isApplied
                              ? AppColors.successColor
                              : AppColors.borderColor,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.accentColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.confirmation_number_outlined,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  offer.offerName ?? "",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  offer.offerDetails ?? "",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 0,
                              backgroundColor: isApplied
                                  ? AppColors.successColor
                                  : AppColors.accentColor,
                              foregroundColor: isApplied
                                  ? Colors.white
                                  : AppColors.primaryColor,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                            ),
                            onPressed: () {
                              controller.isOfferApplied.value = true;
                              controller.isOfferLoader.value = true;
                              controller.appliedOfferID.value = offer.offerId!;
                              controller.appliedOfferOn.value = offer.offerOn!;
                              controller.applyOffer(
                                  context, offer.offerId!, offer.offerOn!);
                              Get.back();
                            },
                            child: Text(
                              isApplied ? "Applied" : "Apply",
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
