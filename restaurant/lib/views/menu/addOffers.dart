import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restuarant/models/offers_model.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/category/category_controller.dart';
import 'package:restuarant/views/menu/fooditems.dart';
import 'package:restuarant/views/menu/offers.dart';
import 'package:http/http.dart' as http;

class AddOffers extends StatefulWidget {

  OffersModel? offersModel;

  List<FoodItemsList>? foodItemsList;

   AddOffers(this.offersModel, this.foodItemsList, {Key? key}) : super(key: key);

  @override
  _AddOffersState createState() => _AddOffersState(offersModel!,foodItemsList!);
}

class _AddOffersState extends State<AddOffers> implements HomeNavigator{

  OffersModel offersModel;

  List<FoodItemsList>? foodItemsList;

  var passingParams = Get.arguments;

  String? from;

  int selectedIndex = 0;

  List<String> foodNames = [];

  CategoryController controller = Get.put(CategoryController());

  _AddOffersState(this.offersModel, this.foodItemsList);

  String selectedOfferOn = "", selectedOfferIn = "", selectedAvailabllity = "";

  @override
  void initState() {
    controller.navigator = this;
    from = passingParams["from"];
    selectedIndex = passingParams["selectedIndex"];
    if(from == "view" || from == "edit") {
      controller.categoryController.text =
      controller.offersList.value.offers![selectedIndex].offerName!;
      controller.quantityController.text = controller.offersList.value.offers![selectedIndex].offerDetails!;
      controller.foodPriceController.text = controller.offersList.value.offers![selectedIndex].minOrder!;
      controller.discountController.text = controller.offersList.value.offers![selectedIndex].maxDiscount!;
      controller.offerImagePath.value = controller.offersList.value.offers![selectedIndex].offerImage!;
      selectedOfferOn = controller.offersList.value.offers![selectedIndex].offerOn!;
      selectedOfferIn = controller.offersList.value.offers![selectedIndex].offerIn!;
      selectedAvailabllity = controller.offersList.value.offers![selectedIndex].status!;
    } else{
      controller.categoryController.text = "";
      controller.quantityController.text = "";
      controller.foodPriceController.text = "";
      controller.discountController.text = "";
      controller.offerImagePath.value = "";
      selectedOfferOn = "0";
      selectedOfferIn = "1";
      selectedAvailabllity = "1";
    }
    foodNames.add("All");
    foodItemsList!.forEach((element) {
      foodNames.add(element.foodName!);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(from == "view" ? "View Offer" :"Add Offers"),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              ListTile(
                title: Text(
                  "Offer Name",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    controller: controller.categoryController,
                    enabled: from == "view" ? false : true,
                    decoration:
                        InputDecoration(hintText: "Enter Offer name"),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Offer On",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 200),
                    ),
                    items: (filter, loadProps) => foodNames,
                    enabled: from == "view" ? false : true,
                    onChanged: (value) {
                      if (value == null) return;
                      var temp = foodItemsList!
                          .where((element) => element.foodName == value);
                      if (temp.isNotEmpty) {
                        int ind = foodItemsList!.indexOf(temp.first);
                        selectedOfferOn = foodItemsList![ind].foodId!;
                      }
                    },
                    selectedItem: from == "add" ? "All" : getFoodName(),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Offer In",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => ["%", "₹ (INR)"],
                    enabled: from == "view" ? false : true,
                    onChanged: (value) {
                      selectedOfferIn = value == "%" ? "1" : "0";
                    },
                    selectedItem: from == "add"
                        ? "%"
                        : offersModel.offers![selectedIndex].offerIn == "0"
                            ? "₹ (INR)"
                            : "%",
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Offer",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    enabled: from == "view" ? false : true,
                    controller: controller.quantityController,
                    keyboardType: TextInputType.text,
                     decoration: InputDecoration(hintText: ("Enter Offer")),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Min. Order",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    enabled: from == "view" ? false : true,
                    controller: controller.foodPriceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(hintText: ("Enter Min.Offer")),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Max Discount",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: TextField(
                    enabled: from == "view" ? false : true,
                    controller: controller.discountController,
                    keyboardType: TextInputType.number,
                    decoration:
                        InputDecoration(hintText: ("Enter Max Discount")),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text(
                  "Availablity",
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
                ),
                trailing: SizedBox(
                  width: 180,
                  child: DropdownSearch<String>(
                    popupProps: const PopupProps.menu(
                      constraints: BoxConstraints(maxHeight: 150),
                    ),
                    items: (filter, loadProps) => ["Yes", "No"],
                    enabled: from == "view" ? false : true,
                    onChanged: (value) {
                      selectedAvailabllity = value == "Yes" ? "1" : "0";
                    },
                    selectedItem: from == "add"
                        ? "Yes"
                        : offersModel.offers![selectedIndex].status == "0"
                            ? "No"
                            : "Yes",
                  ),
                ),
              ),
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
              Obx(() =>
              (from == "edit" || from == "view") && controller.offerImagePath.value.isNotEmpty && !isofferImageSelected ?
              CachedNetworkImage(
                imageUrl: controller.offerImagePath.value,
                width: 50,
                height: 50,
                placeholder: (context, url) => Center(child: CircularProgressIndicator()),)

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
              controller.offerImagePath.value.isEmpty ?
              Container() : Image.file(
                  File(controller.offerImagePath.value),
                  width: 50,
                  height: 50,
                  errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                    return Image.asset("assets/image/logo_s.png",width: 50,
                      height: 50, );
                  }
              )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                backgroundColor:
                    from == "view" ? AppColors.hintColor : AppColors.primaryColor,
                foregroundColor: Colors.white),
            onPressed: () {
              if (from == "view") {
                Get.back();
                return;
              }
              if (from != "edit") {
                controller.updateOffer(context, "add", selectedIndex, selectedOfferOn, selectedOfferIn, selectedAvailabllity);
              } else {
                controller.updateOffer(context, "update", selectedIndex, selectedOfferOn, selectedOfferIn, selectedAvailabllity);
              }
            },
            child: Text(
              from == "view"
                  ? "Close".toUpperCase()
                  : from == "edit"
                      ? "Update Offer".toUpperCase()
                      : "Add Offer".toUpperCase(),
            )),
      ),
    );
  }

  bool isofferImageSelected = false;

  Future<void> getImage(String pickType) async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: pickType == "gallery" ? ImageSource.gallery : ImageSource.camera,
    );
    if (file == null) return;
    isofferImageSelected = true;
    final String imagePath = file.path;
    controller.offerImagePath.value = imagePath;
    final Uint8List bytes = File(imagePath).readAsBytesSync();
    controller.offerImage = base64Encode(bytes);
  }

  Future<String?> networkImageToBase64(String imageUrl) async {
    http.Response response = await http.get(Uri.parse(imageUrl));
    final bytes = response.bodyBytes;
    controller.offerImage = base64Encode(bytes);
    controller.updateOffer(context, "update", selectedIndex, selectedOfferOn, selectedOfferIn, selectedAvailabllity);
  }

  String getFoodName(){
    String offerIn = "";
    if(offersModel.offers![selectedIndex].offerOn == "0"){
      offerIn = "All";
    }else{
      var temp = foodItemsList!.where((element) => element.foodId == offersModel.offers![selectedIndex].offerOn);
      offerIn = temp.first.foodName!;
    }
    return offerIn;
  }

  @override
  navigateScreen(HomeScreens screen, String param) {
    if(screen == HomeScreens.goBack){
      controller.offersList.value = OffersModel();
      controller.getOffersList(context);
      Get.back();
    }
  }

}
