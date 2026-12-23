import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/controller/itemController.dart';
import 'package:restuarant/models/offers_model.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/category/category_controller.dart';
import 'package:restuarant/views/menu/addOffers.dart';

class OffersList extends StatefulWidget {
  const OffersList({super.key});

  @override
  State<OffersList> createState() => _OffersState();
}

class _OffersState extends State<OffersList> implements HomeNavigator {
  final CategoryController controller = Get.put(CategoryController());
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    controller.navigator = this;
    controller.offersList.value = OffersModel();
    controller.getOffersList(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Offers & Discounts"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => navigateScreen(HomeScreens.offerDetails, "add"),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Offer"),
      ),
      body: Obx(
        () => controller.offersList.value.success == null
            ? const Center(child: CircularProgressIndicator())
            : (controller.offersList.value.success == "false" &&
                        controller.offersList.value.error == "true") ||
                    (controller.offersList.value.offers ?? []).isEmpty
                ? const Center(
                    child: Text(
                      "No offers found",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                    itemCount: controller.offersList.value.offers!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final element = controller.offersList.value.offers![index];
                      final isEnabled = element.status == "1";
                      final targetName = element.offerOn == "0"
                          ? "All Menu Items"
                          : getItemName(element.offerOn ?? "");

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
                                    element.offerName ?? "",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Switch(
                                  value: isEnabled,
                                  activeThumbColor: AppColors.primaryColor,
                                  onChanged: (value) {
                                    element.status = value ? "1" : "0";
                                    controller.offersList.refresh();
                                    controller.updateOfferStatus(
                                      context,
                                      element.offerId!,
                                      value ? "1" : "0",
                                    );
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              element.offerDetails ?? "",
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Applies to: $targetName",
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Divider(height: 1, color: AppColors.borderColor),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    selectedIndex = index;
                                    navigateScreen(
                                      HomeScreens.offerDetails,
                                      "view",
                                    );
                                  },
                                  icon: const Icon(Icons.visibility_outlined,
                                      size: 18),
                                  label: const Text("View"),
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    selectedIndex = index;
                                    navigateScreen(
                                      HomeScreens.offerDetails,
                                      "edit",
                                    );
                                  },
                                  icon:
                                      const Icon(Icons.edit_outlined, size: 18),
                                  label: const Text("Edit"),
                                ),
                                TextButton.icon(
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.errorColor,
                                  ),
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        title: const Text("Delete Offer"),
                                        content: Text(
                                          "Delete '${element.offerName}'?",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(ctx),
                                            child: const Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  AppColors.errorColor,
                                            ),
                                            onPressed: () {
                                              controller.deleteOffers(
                                                context,
                                                element.offerId!,
                                              );
                                              Navigator.pop(ctx);
                                            },
                                            child: const Text("Delete"),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    size: 18,
                                  ),
                                  label: const Text("Delete"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }

  String getItemName(String foodId) {
    final temp =
        controller.foodItemsList.where((element) => element.foodId == foodId);
    if (temp.isNotEmpty) {
      return temp.first.foodName ?? "";
    }
    return "";
  }

  @override
  Future<void> navigateScreen(HomeScreens screen, String param) async {
    if (screen == HomeScreens.offerDetails) {
      final result = await Get.to(
        () => AddOffers(
          controller.offersList.value,
          controller.foodItemsList,
        ),
        transition: Transition.rightToLeft,
        arguments: {"from": param, "selectedIndex": selectedIndex},
      );
      if (result == "refresh") {
        setState(() {});
      }
    }
  }
}
