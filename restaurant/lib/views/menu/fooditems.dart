import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/controller/itemController.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/category/category_controller.dart';

import 'addfooditems.dart';

class FoodItems extends StatefulWidget {
  const FoodItems({super.key});

  @override
  State<FoodItems> createState() => _FoodItemsState();
}

class _FoodItemsState extends State<FoodItems> implements HomeNavigator {
  final CategoryController controller = Get.put(CategoryController());

  @override
  void initState() {
    super.initState();
    controller.foodPageLoading.value = true;
    controller.getFoodItems(context, "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Items"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => navigateScreen(HomeScreens.foodAdd, ""),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Item"),
      ),
      body: Obx(
        () => controller.foodPageLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        FilterChip(
                          label: const Text("Available"),
                          selected: controller.isAvailable.value,
                          selectedColor: AppColors.successSoft,
                          checkmarkColor: AppColors.successColor,
                          onSelected: (val) {
                            controller.isAvailable.value = val;
                            controller.filterItems(
                              controller.isAvailable.value,
                              controller.isSoldOut.value,
                            );
                          },
                        ),
                        const SizedBox(width: 10),
                        FilterChip(
                          label: const Text("Sold Out"),
                          selected: controller.isSoldOut.value,
                          selectedColor: AppColors.primarySoft,
                          checkmarkColor: AppColors.primaryColor,
                          onSelected: (val) {
                            controller.isSoldOut.value = val;
                            controller.filterItems(
                              controller.isAvailable.value,
                              controller.isSoldOut.value,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.borderColor),
                  Expanded(
                    child: controller.filterItemList.isEmpty
                        ? const Center(
                            child: Text(
                              "No food items found",
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                            itemCount: controller.filterItemList.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final element = controller.filterItemList[index];
                              final isAvailable = element.availablity == "1";
                              return Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: AppColors.borderColor,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: (element.foodImage ?? "").isEmpty
                                          ? Image.asset(
                                              "assets/image/logo_s.png",
                                              width: 56,
                                              height: 56,
                                              fit: BoxFit.cover,
                                            )
                                          : CachedNetworkImage(
                                              imageUrl: element.foodImage!,
                                              width: 56,
                                              height: 56,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child:
                                                    CircularProgressIndicator(),
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Image.asset(
                                                "assets/image/logo_s.png",
                                                width: 56,
                                                height: 56,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            element.foodName ?? "",
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isAvailable
                                                  ? AppColors.successSoft
                                                  : AppColors.primarySoft,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              isAvailable
                                                  ? "Available"
                                                  : "Sold Out",
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: isAvailable
                                                    ? AppColors.successColor
                                                    : AppColors.errorColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Switch(
                                      value: element.foodStatus != "0",
                                      activeThumbColor: AppColors.primaryColor,
                                      onChanged: (value) {
                                        element.foodStatus = value ? "1" : "0";
                                        controller.filterItemList.refresh();
                                        controller.updateFoodStatus(
                                          context,
                                          element.foodId.toString(),
                                          value ? "1" : "0",
                                        );
                                      },
                                    ),
                                    PopupMenuButton<String>(
                                      onSelected: (action) {
                                        if (action == "view") {
                                          navigateScreen(
                                            HomeScreens.foodDetails,
                                            element.foodId!,
                                          );
                                        } else if (action == "edit") {
                                          navigateScreen(
                                            HomeScreens.foodEdit,
                                            element.foodId!,
                                          );
                                        } else if (action == "delete") {
                                          showDialog(
                                            context: context,
                                            builder: (ctx) => AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              title:
                                                  const Text("Delete Food Item"),
                                              content: Text(
                                                "Delete '${element.foodName}'?",
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(ctx),
                                                  child: const Text("Cancel"),
                                                ),
                                                ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        AppColors.errorColor,
                                                  ),
                                                  onPressed: () {
                                                    controller
                                                        .getFoodItemDetails(
                                                      context,
                                                      "delete",
                                                      element.foodId,
                                                    );
                                                    Navigator.pop(ctx);
                                                  },
                                                  child: const Text("Delete"),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                      },
                                      itemBuilder: (_) => const [
                                        PopupMenuItem(
                                          value: "view",
                                          child: Text("View"),
                                        ),
                                        PopupMenuItem(
                                          value: "edit",
                                          child: Text("Edit"),
                                        ),
                                        PopupMenuItem(
                                          value: "delete",
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  void navigateScreen(HomeScreens screen, String param) {
    controller.isLoading.value = true;
    controller.getSubCategory(context);
    if (screen == HomeScreens.foodDetails) {
      Get.to(
        () => const AddFoodItems(),
        transition: Transition.rightToLeft,
        arguments: {"from": "view", "prod_id": param},
      );
    } else if (screen == HomeScreens.foodEdit) {
      Get.to(
        () => const AddFoodItems(),
        transition: Transition.rightToLeft,
        arguments: {"from": "update", "prod_id": param},
      );
    } else if (screen == HomeScreens.foodAdd) {
      Get.to(
        () => const AddFoodItems(),
        transition: Transition.rightToLeft,
        arguments: {"from": "add", "prod_id": ""},
      );
    } else if (screen == HomeScreens.goBack) {
      Get.back();
    }
  }
}

class FoodItemsList {
  String? foodId;
  String? foodName;
  String? foodImage;
  String? foodStatus;
  String? availablity;

  FoodItemsList({
    this.foodId,
    this.foodName,
    this.foodImage,
    this.foodStatus,
    this.availablity,
  });
}
