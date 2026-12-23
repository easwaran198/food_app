import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/category/category_controller.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  final CategoryController controller = Get.put(CategoryController());

  @override
  void initState() {
    super.initState();
    controller.checkNetwork(context, controller.getCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          controller.categoryController.text = "";
          String selectedOrder =
              "${controller.categoryList.value.category == null ? 1 : controller.categoryList.value.category!.length + 1}";
          showDialog(
            context: context,
            builder: (addDialogContext) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text("Add Category"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: controller.categoryController,
                    decoration: const InputDecoration(
                      labelText: "Category name",
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => [selectedOrder],
                    onChanged: (value) {
                      if (value != null) selectedOrder = value;
                    },
                    selectedItem: selectedOrder,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(addDialogContext),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.updateCategory(
                      context,
                      "add",
                      controller.categoryController.text,
                      selectedOrder,
                      "",
                    );
                    Navigator.pop(addDialogContext);
                  },
                  child: const Text("Add"),
                ),
              ],
            ),
          );
        },
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("Add Category"),
      ),
      body: Obx(
        () => controller.categoryList.value.success == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : (controller.categoryList.value.success == "false" &&
                        controller.categoryList.value.error == "true") ||
                    (controller.categoryList.value.category ?? []).isEmpty
                ? const Center(
                    child: Text(
                      "No categories found",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                    itemCount: controller.categoryList.value.category!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final element =
                          controller.categoryList.value.category![index];
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.primarySoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                "${index + 1}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    element.categoryName ?? "",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    "Display order: ${element.order ?? '1'}",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: "Edit",
                              onPressed: () {
                                controller.categoryController.text =
                                    element.categoryName ?? "";
                                String selectedOrder = element.order ?? "1";
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: const Text("Edit Category"),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        TextField(
                                          controller:
                                              controller.categoryController,
                                          decoration: const InputDecoration(
                                            labelText: "Category name",
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        DropdownSearch<String>(
                                          popupProps: const PopupProps.menu(
                                            constraints:
                                                BoxConstraints(maxHeight: 150),
                                          ),
                                          items: (filter, loadProps) =>
                                              controller.orderList,
                                          onChanged: (value) {
                                            if (value != null) {
                                              selectedOrder = value;
                                            }
                                          },
                                          selectedItem: element.order,
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(dialogContext),
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          controller.updateCategory(
                                            context,
                                            "update",
                                            controller.categoryController.text,
                                            selectedOrder,
                                            element.id!,
                                          );
                                          Navigator.pop(dialogContext);
                                        },
                                        child: const Text("Update"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: AppColors.infoColor,
                              ),
                            ),
                            IconButton(
                              tooltip: "Delete",
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (deleteContext) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: const Text("Delete Category"),
                                    content: Text(
                                      "Are you sure you want to delete '${element.categoryName}'?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(deleteContext),
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.errorColor,
                                        ),
                                        onPressed: () {
                                          controller.deleteCategory(
                                            context,
                                            "delete",
                                            element.id!,
                                          );
                                          Navigator.pop(deleteContext);
                                        },
                                        child: const Text("Delete"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: AppColors.errorColor,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

class CategoryModel {
  final String? id;
  final String? categoryName;
  final String? order;

  CategoryModel({this.id, this.categoryName, this.order});
}
