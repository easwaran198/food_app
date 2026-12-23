import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/utlis/images.dart';
import 'package:chinnaas_customer/view/screens/product/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_controller.dart';

class ViewAllScreen extends StatelessWidget {
  final String title;
  final String from;
  ViewAllScreen({Key? key, required this.title, required this.from})
      : super(key: key);

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: from == "category"
            ? _searchListView(context)
            : _restaurantListView(context),
      ),
    );
  }

  Widget _restaurantTile({
    required String name,
    required String types,
    required String imageUrl,
    required String? rating,
    String? location,
    String? priceRange,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: 104,
                    width: 112,
                    errorBuilder: (_, __, ___) => Image.asset(
                      Images.placeholder,
                      fit: BoxFit.cover,
                      height: 104,
                      width: 112,
                    ),
                  ),
                ),
                if (rating != null && rating.isNotEmpty && rating != "later")
                  Positioned(
                    left: 6,
                    bottom: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.successColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            rating,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(Icons.star_rounded,
                              size: 13, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    types,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (location != null && location.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 14, color: AppColors.textSecondary),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (priceRange != null && priceRange.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      priceRange,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _restaurantListView(BuildContext context) {
    final items = from == "near"
        ? controller.restaurantModel.value.nearbyshop!
        : controller.popularRestModel.value.popularshop!;
    return ListView.separated(
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: items.length,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final dynamic shop = items[index];
        return _restaurantTile(
          name: shop.name ?? "",
          types: shop.types ?? "",
          imageUrl: shop.image ?? "",
          rating: shop.restaurantReview,
          onTap: () => Get.to(
            () => ProductScreen(index: index),
            transition: Transition.rightToLeft,
            arguments: {"shopId": shop.shopId!},
          ),
        );
      },
    );
  }

  Widget _searchListView(BuildContext context) {
    return Obx(
      () {
        if (controller.searchModel.value.success == null) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }
        if (controller.searchModel.value.success == "false" &&
            controller.searchModel.value.error == "true") {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search_off_rounded,
                    size: 56, color: AppColors.textSecondary),
                SizedBox(height: 12),
                Text(
                  "No restaurants found",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Try searching a different dish or category.",
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        }
        final shops = controller.searchModel.value.nearbyshop ?? [];
        return ListView.separated(
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemCount: shops.length,
          physics: const AlwaysScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final shop = shops[index];
            return _restaurantTile(
              name: shop.name ?? "",
              types: shop.types ?? "",
              imageUrl: shop.image ?? "",
              rating: shop.rating,
              location: shop.location,
              priceRange: shop.pricerange,
              onTap: () => Get.to(
                () => ProductScreen(index: index),
                transition: Transition.rightToLeft,
                arguments: {"shopId": shop.shopId!},
              ),
            );
          },
        );
      },
    );
  }
}
