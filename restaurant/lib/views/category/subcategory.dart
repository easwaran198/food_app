import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/styles/colors.dart';

import 'category_controller.dart';

class SubCategory extends StatefulWidget {
  const SubCategory({super.key});

  @override
  State<SubCategory> createState() => _SubCategoryState();
}

class _SubCategoryState extends State<SubCategory> {
  final CategoryController controller = Get.put(CategoryController());

  @override
  void initState() {
    super.initState();
    controller.isLoading.value = true;
    controller.checkNetwork(context, controller.getSubCategory);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sub Categories"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          controller.categoryController.text = "";
          String selectedCatId = "";
          String selectedSubOrder =
              controller.subOrderList.isEmpty ? "1" : controller.subOrderList[0];
          String selectedCat = "";
          List<String> catNameList = [];
          for (final element in controller.categoryList.value.category ?? []) {
            if (!catNameList.contains(element.categoryName)) {
              catNameList.add(element.categoryName!);
            }
            if (selectedCatId.isEmpty) {
              selectedCatId = element.id!;
              selectedCat = element.categoryName!;
            }
          }
          showDialog(
            context: context,
            builder: (addContext) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text("Add Sub Category"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownSearch<String>(
                      popupProps: const PopupProps.menu(
                        constraints: BoxConstraints(maxHeight: 180),
                      ),
                      items: (filter, loadProps) => catNameList,
                      onChanged: (value) {
                        if (value == null) return;
                        selectedCat = value;
                        var temp = controller.categoryList.value.category!
                            .where((element) => element.categoryName == value);
                        if (temp.isNotEmpty) {
                          int ind = controller.categoryList.value.category!
                              .indexOf(temp.first);
                          selectedCatId =
                              controller.categoryList.value.category![ind].id!;
                        }
                      },
                      selectedItem: catNameList.isEmpty ? null : catNameList[0],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: controller.categoryController,
                      decoration: const InputDecoration(
                        labelText: "Sub category name",
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownSearch<String>(
                      popupProps: const PopupProps.menu(
                        constraints: BoxConstraints(maxHeight: 150),
                      ),
                      items: (filter, loadProps) => controller.subOrderList,
                      onChanged: (value) {
                        if (value != null) {
                          selectedSubOrder = value;
                        }
                      },
                      selectedItem: controller.subOrderList.isEmpty
                          ? "1"
                          : controller.subOrderList[0],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(addContext),
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.updateSubvCategory(
                      context,
                      "add",
                      selectedCat,
                      selectedCatId,
                      controller.categoryController.text,
                      "",
                      selectedSubOrder,
                    );
                    Navigator.pop(addContext);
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
        label: const Text("Add Sub Category"),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : controller.subCategoryList.isEmpty
                ? const Center(
                    child: Text(
                      "No sub categories found",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                    itemCount: controller.subCategoryList.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final element = controller.subCategoryList[index];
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
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.infoSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.account_tree_rounded,
                                color: AppColors.infoColor,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    element.subName ?? "",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Category: ${element.catName ?? ''}",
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
                                final List<String> catNameList = [];
                                String selectedCat = element.catName ?? "";
                                String selectedCatOrder = element.subOrder ?? "1";
                                String selectedCatId = element.id.toString();
                                controller.categoryController.text =
                                    element.subName ?? "";
                                for (final c
                                    in controller.categoryList.value.category ??
                                        []) {
                                  if (!catNameList.contains(c.categoryName)) {
                                    catNameList.add(c.categoryName!);
                                  }
                                }
                                showDialog(
                                  context: context,
                                  builder: (editDialogContext) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: const Text("Edit Sub Category"),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        DropdownSearch<String>(
                                          popupProps: const PopupProps.menu(
                                            constraints:
                                                BoxConstraints(maxHeight: 180),
                                          ),
                                          items: (filter, loadProps) =>
                                              catNameList,
                                          onChanged: (value) {
                                            if (value == null) return;
                                            selectedCat = value;
                                            var temp = controller
                                                .categoryList.value.category!
                                                .where((e) =>
                                                    e.categoryName == value);
                                            if (temp.isNotEmpty) {
                                              int ind = controller
                                                  .categoryList.value.category!
                                                  .indexOf(temp.first);
                                              selectedCatId = controller
                                                  .categoryList
                                                  .value
                                                  .category![ind]
                                                  .id!;
                                            }
                                          },
                                          selectedItem: element.catName,
                                        ),
                                        const SizedBox(height: 12),
                                        TextField(
                                          controller:
                                              controller.categoryController,
                                          decoration: const InputDecoration(
                                            labelText: "Sub category name",
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        DropdownSearch<String>(
                                          popupProps: const PopupProps.menu(
                                            constraints:
                                                BoxConstraints(maxHeight: 150),
                                          ),
                                          items: (filter, loadProps) =>
                                              controller.subOrderList,
                                          onChanged: (value) {
                                            if (value != null) {
                                              selectedCatOrder = value;
                                            }
                                          },
                                          selectedItem: element.subOrder!,
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(editDialogContext),
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          controller.updateSubvCategory(
                                            context,
                                            "update",
                                            selectedCat,
                                            selectedCatId,
                                            controller.categoryController.text,
                                            element.subCatId.toString(),
                                            selectedCatOrder,
                                          );
                                          Navigator.pop(editDialogContext);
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
                                  builder: (deleteDialogContext) => AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: const Text("Delete Sub Category"),
                                    content: Text(
                                      "Are you sure you want to delete '${element.subName}'?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(deleteDialogContext),
                                        child: const Text("Cancel"),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.errorColor,
                                        ),
                                        onPressed: () {
                                          controller.deleteSubCategory(
                                            context,
                                            "delete",
                                            element.subCatId.toString(),
                                          );
                                          Navigator.pop(deleteDialogContext);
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

class SubCategoryArray {
  int? id;
  String? catName;
  String? catOrder;
  int? subCatId;
  String? subName;
  String? subOrder;

  SubCategoryArray({
    this.id,
    this.catName,
    this.catOrder,
    this.subCatId,
    this.subName,
    this.subOrder,
  });
}
