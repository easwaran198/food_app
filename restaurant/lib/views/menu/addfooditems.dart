import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restuarant/controller/itemController.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:get/get.dart';
import 'package:restuarant/views/category/category_controller.dart';
import 'dart:io' as Io;

import 'package:http/http.dart' as http;


class AddFoodItems extends StatefulWidget {
  const AddFoodItems({Key? key}) : super(key: key);

  @override
  State<AddFoodItems> createState() => _AddFoodItemsState();
}

class _AddFoodItemsState extends State<AddFoodItems> implements HomeNavigator{
  List<Widget> _size = [];
  List<Widget> _addOn = [];
  int _sizeCount = 0;
  int _addCount = 0;
  bool isImageSelected = false;


  CategoryController controller = Get.put(CategoryController());

  @override
  void initState()  {
    // controller.getSubCategory(context);
    var passingParams = Get.arguments;
    controller.navigator = this;
    controller.foodScreenType = passingParams["from"];
    print("controller.foodScreenType: ${controller.foodScreenType}");
    controller.foodProdId = passingParams["prod_id"];
    Future.delayed(const Duration(milliseconds: 100)).then((value) {
      if (!mounted) return;
      if (controller.foodScreenType == "add") {
        controller.isLoading.value = true;
        controller.sizeList.value.clear();
        controller.addOns.value.clear();
        controller.sessionList.value.clear();
        controller.setInititalDataFoodAdd(context);
      }else {
        controller.addOns.value.clear();
        controller.sessionList.value.clear();
        controller.getFoodItemDetails(context, "view");
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Add Products"),
      ),
      body: Obx(() => Padding(
        padding: EdgeInsets.all(10),
        child: (controller.foodScreenType == "add" ? controller.isLoading.value : controller.foodItemDetails.value.status == null) ? Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
          physics: ScrollPhysics(),
          child: Column(
            children: [
              ListTile(
                title: Text(
                  "Category",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => controller.categoryDetailsList,
                    onChanged: (value) {
                      var temp = controller.categoryList.value.category!
                          .where((element) => element.categoryName == value);
                      if (temp.isNotEmpty) {
                        controller.foodSelectCat = temp.first.id!;
                      }
                    },
                    selectedItem: controller.foodScreenType == "view"
                        ? controller.foodSelectCat
                        : controller.categoryDetailsList.isEmpty
                            ? "0"
                            : controller.categoryDetailsList.first,
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Sub Category",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => controller.subCategoryDetailsList,
                    onChanged: (value) {
                      var temp = controller.subCategoryList.value
                          .where((element) => element.subName == value);
                      if (temp.isNotEmpty) {
                        controller.foodSelectedSubCat =
                            temp.first.subCatId!.toString();
                      }
                    },
                    selectedItem: controller.foodScreenType == "view"
                        ? controller.foodSelectedSubCat
                        : controller.subCategoryDetailsList.isEmpty
                            ? "0"
                            : controller.subCategoryDetailsList.first,
                  ),
                ),
              ),
              ListTile(
                title: Text(
                  "Item Name",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    controller: controller.categoryController,
                    // decoration: InputDecoration(label: Text("Enter Item name")),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              controller.foodScreenType == "add" ?
                  Container() :
              ListTile(
                title: Text(
                  "List Order",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => [controller.foodItemDetails.value.order!],
                    onChanged: (value) {
                      controller.foodListOrder = value;
                    },
                    selectedItem: controller.foodItemDetails.value.order!,
                  ),
                ),
              ),
              controller.foodScreenType == "add" ?
              Container() : SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Veg/Nveg",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => ["Veg", "Non Veg"],
                    onChanged: (value) {
                      controller.foodReceipeType = value == "Veg" ? "0" : "1";
                    },
                    selectedItem: controller.foodScreenType == "add"
                        ? "Veg"
                        : controller.foodItemDetails.value.receipeType! == "0"
                            ? "Veg"
                            : "Non Veg",
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ListTile(
                title: Text(
                  "Abbrevate",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => controller.unitList,
                    onChanged: (value) {
                      var temp = controller.unitModel?.units!
                          .where((element) => element.unit == value);
                      if (temp != null && temp.isNotEmpty) {
                        controller.foodUnitType = temp.first.id;
                      }
                    },
                    selectedItem: "Qty",
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ListTile(
                title: Text(
                  "Quantity",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  height: 50,
                  child: TextField(
                    controller: controller.quantityController,
                    // decoration: InputDecoration(label: Text("Enter Ouantity")),
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              ListTile(
                title: Text(
                  "Default Price",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    controller: controller.foodPriceController,
                    // decoration:
                    //     InputDecoration(label: Text("Enter Default Price")),
                  ),
                ),
              ),
              SizedBox(height: 20,),
              ListTile(
                title: Text(
                  "Availablity",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                trailing:
                Obx(() => Switch(
                    value: controller.isSold.value == "0" ? false : true,
                    onChanged: (value) {
                      print(value);
                      controller.isSold.value = value ? "1" : "0";
                    }))
              ),
        // Obx(() =>_addAPIDataSize()),
              // ListView(shrinkWrap: true, children: _size),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Add-On",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                trailing:
                    Visibility(
                      visible: controller.foodScreenType == "view" ? false : true,
                      child: IconButton(icon: Icon(Icons.add), onPressed: (){
                        Map<String,String> temp = {
                          "addon": "",
                          "id": "",
                          "price": ""};
                        controller.addOns.value.add(temp);
                        controller.addOns.refresh();
                      }),
                    ),
              ),
              Obx(() => addAPIDataAddOns()),
              SizedBox(
                height: 10,
              ),
              // GetBuilder<ItemController>(
              //     builder: (controller) =>
                      Obx(() => Row(
                        children: [
                          Flexible(
                            child: CheckboxListTile(
                              controlAffinity: ListTileControlAffinity.leading,
                              title: const Text('Breakfast'),
                              value: controller.sessionList.value.indexOf("1") == -1 ? false : true,
                              onChanged: (bool? value) {
                                print("OnClikc ${value}");
                                if(value == true)
                                 controller.sessionList.value.add("1");
                                else {
                                  int ind = controller.sessionList.value.indexOf("1");
                                  controller.sessionList.value.removeAt(ind);
                                }

                                controller.sessionList.refresh();
                              },
                            ),
                          ),
                          Flexible(
                            child: CheckboxListTile(
                              controlAffinity: ListTileControlAffinity.leading,
                              title: const Text('Evening snacks'),
                              value: controller.sessionList.value.indexOf("2") == -1 ? false : true,
                              onChanged: (bool? value) {
                                if(value == true) {
                                  controller.sessionList.value.add("2");
                                }
                                else {
                                  int ind = controller.sessionList.value.indexOf("2");
                                  controller.sessionList.value.removeAt(ind);
                                }
                                controller.sessionList.refresh();
                              },
                            ),
                          ),
                        ],
                      ) ),
              // GetBuilder<ItemController>(
              //     builder: (controller) =>
                      Obx(() => Row(
                        children: [
                          Flexible(
                            child: CheckboxListTile(
                              controlAffinity: ListTileControlAffinity.leading,
                              title: const Text('Lunch'),
                              value: controller.sessionList.value.indexOf("3") == -1 ? false : true,
                              onChanged: (bool? value) {
                                if(value == true)
                                  controller.sessionList.value.add("3");
                                else {
                                  int ind = controller.sessionList.value.indexOf("3");
                                  controller.sessionList.value.removeAt(ind);
                                }

                                controller.sessionList.refresh();
                              },
                            ),
                          ),
                          Flexible(
                            child: CheckboxListTile(
                              controlAffinity: ListTileControlAffinity.leading,
                              title: const Text('Dinner'),
                              value: controller.sessionList.value.indexOf("4") == -1 ? false : true,
                              onChanged: (bool? value) {
                                if(value == true)
                                  controller.sessionList.value.add("4");
                                else {
                                  int ind = controller.sessionList.value.indexOf("4");
                                  controller.sessionList.value.removeAt(ind);
                                }
                                controller.sessionList.refresh();
                              },
                            ),
                          ),
                        ],
                      )),
              Obx(() =>
              controller.foodScreenType == "update" && controller.pickedImagePath.value.isEmpty?
              ((controller.foodItemDetails.value.image ?? "").isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: controller.foodItemDetails.value.image!,
                      width: 50,
                      height: 50,
                      placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => Image.asset("assets/image/logo_s.png", width: 50, height: 50),
                    )
                  : Image.asset("assets/image/logo_s.png", width: 50, height: 50))

              // Image.network(
              //   controller.foodItemDetails.value.image!,
              //   width: 50,
              //   height: 50,
              //   errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
              //     return Image.asset("assets/image/logo_s.png",width: 50,
              //       height: 50, );
              //   },
              // )
              :
              controller.pickedImagePath.value.isEmpty ?
              Container() : Image.file(
                File(controller.pickedImagePath.value),
                width: 50,
                height: 50,
                  errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                    return Image.asset("assets/image/logo_s.png",width: 50,
                      height: 50, );
                  }
              )),
              ListTile(
                  title: Text(
                    "Picture",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(onPressed: () {
                        getImage("gallery");
                      }, icon: Icon(Icons.image)),
                      SizedBox(
                        width: 30,
                      ),
                      IconButton(onPressed: () {
                        getImage("camera");
                      }, icon: Icon(Icons.camera))
                    ],
                  )),
            ],
          ),
        ),
      )),
      bottomNavigationBar: SafeArea(
        child:
        ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                backgroundColor: controller.foodScreenType == "view"
                    ? Colors.grey.shade500
                    : AppColors.primaryColor,
                foregroundColor: Colors.white),
            onPressed: () {
              if(controller.foodScreenType == "add"){
                controller.vaildateEditFood(context,controller.foodScreenType);
              }else if(controller.foodScreenType == "update"){
                if(isImageSelected || (controller.foodItemDetails.value.image ?? "").isEmpty){
                  controller.vaildateEditFood(context,controller.foodScreenType);
                }else {
                  networkImageToBase64(controller.foodItemDetails.value.image!);
                }
              }

            },
            child: Text(
              controller.foodScreenType == "add" ?
              "Add food item".toUpperCase()
              : "Update food item".toUpperCase(),
            )),
      ),
    );
  }

  Widget _addAPIDataSize() {
    // controller.sizeController.text = sizeName!;
    // controller.sizePriceController.text = price!;
    // _sizeCount = controller.sizeList.value.length;
   return  ListView.builder(
       physics: NeverScrollableScrollPhysics(),
       shrinkWrap: true,
        itemCount: controller.sizeList.value.length,
        itemBuilder: (BuildContext context,int index){
         controller.sizeController!.add(TextEditingController());
         controller.sizePriceController!.add(TextEditingController());
          controller.sizeController![index].text = controller.sizeList.value[index]["size"];
          controller.sizePriceController![index].text = controller.sizeList.value[index]["price"];
            return Padding(
              padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: SizedBox(
                      height: 48,
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        controller: controller.sizeController![index],
                        onFieldSubmitted: (value){
                          // Map<String,String> temp = {
                          //   "id": controller.sizeList.value[index]["id"],
                          //   "size": controller.sizeController![index].text,
                          //   "price": controller.sizePriceController![index].text,
                          // };
                          // controller.sizeList.value.removeAt(index);
                          // controller.sizeList.value.insert(index,temp);
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 4,
                  ),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 48,
                      child: TextFormField(
                        controller: controller.sizePriceController![index],
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (value){
                          // Map<String,String> temp = {
                          //   "id": controller.sizeList.value[index]["id"],
                          //   "size": controller.sizeController![index].text,
                          //   "price": controller.sizePriceController![index].text,
                          // };
                          // controller.sizeList.value.removeAt(index);
                          // controller.sizeList.value.insert(index,temp);
                        },
                        decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: "Price",
                            prefix: Text(
                              "₹",
                              style: TextStyle(color: Colors.black),
                            )),
                      ),
                    ),
                  ),
                  Expanded(
                      flex: 1,
                      child: IconButton(
                        icon: Icon(
                          Icons.done,
                          color: Colors.redAccent,
                        ),
                        onPressed: () {
                          Map<String,String> temp = {
                            "id": controller.sizeList.value[index]["id"],
                            "size": controller.sizeController![index].text,
                            "price": controller.sizePriceController![index].text,
                          };
                          controller.sizeList.value.removeAt(index);
                          controller.sizeList.value.insert(index,temp);
                        },
                      )),
                  controller.foodScreenType == "view" ? Container() :
                  Expanded(
                      flex: 1,
                      child: IconButton(
                        icon: Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                        ),
                        onPressed: () {
                          deleteSizeList(index);
                        },
                      )),
                ],
              ),
            );
        });


  }

  Future<void> getImage(String pickType) async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: pickType == "gallery" ? ImageSource.gallery : ImageSource.camera,
    );
    if (file == null) return;
    isImageSelected = true;
    final String imagePath = file.path;
    controller.pickedImagePath.value = imagePath;
    final Uint8List bytes = File(imagePath).readAsBytesSync();
    controller.pickedImage = base64Encode(bytes);
  }

  Future<String?> networkImageToBase64(String imageUrl) async {
    http.Response response = await http.get(Uri.parse(imageUrl));
    final bytes = response.bodyBytes;
    controller.pickedImage = base64Encode(bytes);
    controller.vaildateEditFood(context,controller.foodScreenType);
  }

  Widget addAPIDataAddOns() {
    return  ListView.builder(
        physics: NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    itemCount: controller.addOns.value.length,
    itemBuilder: (BuildContext context,int index){
      controller.addOnController!.add(TextEditingController());
      controller.addOnPriceController!.add(TextEditingController());
      controller.addOnController![index].text = controller.addOns.value[index]["addon"];
      controller.addOnPriceController![index].text = controller.addOns.value[index]["price"];
        return (Padding(
          padding: const EdgeInsets.only(left: 18.0, right: 18, bottom: 10),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: SizedBox(
                  height: 48,
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    controller: controller.addOnController![index],
                    onFieldSubmitted: (value){
                      // Map<String,String> temp = {
                      //   "id": controller.addOns.value[index]["id"],
                      //   "addon": controller.addOnController![index].text,
                      //   "price": controller.addOnPriceController![index].text,
                      // };
                      // controller.addOns.value.removeAt(index);
                      // controller.addOns.value.insert(index, temp);
                    },
                  ),
                ),
              ),
              SizedBox(
                width: 4,
              ),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 48,
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.done,
                    controller: controller.addOnPriceController![index],
                    onFieldSubmitted: (value){
                      // Map<String,String> temp = {
                      //   "id": controller.addOns.value[index]["id"],
                      //   "addon": controller.addOnController![index].text,
                      //   "price": controller.addOnPriceController![index].text,
                      // };
                      // controller.addOns.value.removeAt(index);
                      // controller.addOns.value.insert(index, temp);
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "Price",
                        prefix: Text(
                          "₹",
                          style: TextStyle(color: Colors.black),
                        )),
                  ),
                ),
              ),
              Expanded(
                  flex: 1,
                  child: IconButton(
                    icon: Icon(
                      Icons.done,
                      color: Colors.redAccent,
                    ),
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      Map<String,String> temp = {
                        "id": controller.addOns.value[index]["id"],
                        "addon": controller.addOnController![index].text,
                        "price": controller.addOnPriceController![index].text,
                      };
                      controller.addOns.value.removeAt(index);
                      controller.addOns.value.insert(index, temp);
                    },
                  )),
              controller.foodScreenType == "view" ? Container() :
              Expanded(
                  flex: 1,
                  child: IconButton(
                    icon: Icon(
                      Icons.delete,
                      color: Colors.redAccent,
                    ),
                    onPressed: () {
                      deleteAddOnList(index);
                    },
                  )),
            ],
          ),
        ));
    });
  }

  void deleteAddOnList(index) {
    controller.addOns.value.removeAt(index);
    controller.addOns.refresh();
  }

  void deleteSizeList(index) {
    controller.sizeList.value.removeAt(index);
    controller.sizeList.refresh();
  }

  @override
  navigateScreen(HomeScreens screen, String param) {
   if(screen == HomeScreens.goBack){
     Get.back();
   }
  }
}

