import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:restuarant/base_controller.dart';
import 'package:http/http.dart' as http;
import 'package:restuarant/config/api_client.dart';
import 'package:restuarant/constants.dart';
import 'package:restuarant/demo_data.dart';
import 'package:restuarant/models/food_details_model.dart';
import 'package:restuarant/models/food_item_models.dart';
import 'package:restuarant/models/food_unit_model.dart';
import 'package:restuarant/models/get_category_model.dart';
import 'package:restuarant/models/get_sub_catgeory_model.dart';
import 'package:restuarant/models/offers_model.dart';
import 'package:restuarant/navigators/home_navigator.dart';
import 'package:restuarant/views/category/category.dart' hide Category;
import 'package:restuarant/views/category/subcategory.dart';
import 'package:restuarant/views/menu/fooditems.dart';

class CategoryController extends BaseController{

  // var categoryList = <Category>[].obs;

  HomeNavigator? navigator;

   var categoryList = GetCategory().obs;
   var subCategoryList = <SubCategoryArray>[].obs;
   TextEditingController categoryController = TextEditingController();
   TextEditingController quantityController = TextEditingController();
   TextEditingController foodPriceController = TextEditingController();
   TextEditingController discountController = TextEditingController();



   List<TextEditingController>? sizeController = [];
   List<TextEditingController>? sizePriceController = [];

   List<TextEditingController>? addOnController = [];
   List<TextEditingController>? addOnPriceController = [];

   // TextEditingController sizeController = TextEditingController();
   // TextEditingController sizePriceController = TextEditingController();

   var sizeList = [].obs, addOns =[].obs;

   List<String> orderList = [];
   List<String> subOrderList = [];
   List<String> foodOrderList = [];
   List<String> unitList = [];

   var foodItemsList = <FoodItemsList>[].obs;
   var filterItemList = <FoodItemsList>[].obs;
   RxBool isAvailable=false.obs,isSoldOut=false.obs;

   var offersList = OffersModel().obs;

   List<CategoryModel> categoryModelList = [];

   var foodPageLoading = false.obs;

   var foodItemDetails = FoodDetailsModel().obs;

   String foodScreenType = "", foodProdId = "";

   var pickedImagePath = "".obs;
  var offerImagePath = "".obs;

   List<String> categoryDetailsList = [];
   List<String> subCategoryDetailsList = [];

   String foodSelectCat ="", foodSelectedSubCat ="";
   List<Widget> size = [];
   List<Widget> addOn = [];
   var sessionList = [].obs;

   var isSold = "1".obs;

   String pickedImage ="";
  String offerImage ="";

   FoodUnitModel? unitModel;

   var foodCatID, foodSubCatID, foodReceipeType, foodUnitType, foodListOrder;

  @override
  void onReady() {
    orderList.clear();
    super.onReady();
  }

  void getCategories(context) {
    if (RestaurantDemoData.isDemoMode) {
      categoryList.value = GetCategory(
        success: "true",
        category: List<Category>.from(RestaurantDemoData.categories),
      );
      orderList
        ..clear()
        ..addAll(RestaurantDemoData.categories
            .map((e) => e.order ?? "1")
            .toSet());
      isLoading.value = false;
      foodPageLoading.value = false;
      return;
    }
    http.get(ApiServices().getCategories,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
          print("getCategories response: ${value.body}");
            final response = jsonDecode(value.body);
            if (response["success"] == "true") {
               categoryList.value = GetCategory.fromJson(jsonDecode(value.body));
               if(categoryList.value.category!.length > 0) {
                 orderList.clear();
                 categoryList.value.category?.forEach((e) {
                   if(!orderList.contains(e.order))
                     orderList.add(e.order!);
                 });
                 isLoading.value = false;
                 foodPageLoading.value = false;
                 print("orderList ${orderList.toString()}");
               }
            }else{
              categoryList.value.success = "false";
              categoryList.value.error = "true";
              categoryList.refresh();
              // showSnackBar(response["message"]!, context);
            }
    });
  }

  void updateCategory(context, String type, String catName, String catOrder, String catId) {
    if (catName.trim().isEmpty) {
      showSnackBar("Please enter category name", context);
      return;
    }
    if (RestaurantDemoData.isDemoMode) {
      if (type == "add") {
        final nextId =
            (RestaurantDemoData.categories.length + 1).toString();
        RestaurantDemoData.categories.add(
          Category(id: nextId, categoryName: catName.trim(), order: catOrder),
        );
        showSnackBar("Category added successfully", context);
      } else {
        final idx =
            RestaurantDemoData.categories.indexWhere((c) => c.id == catId);
        if (idx != -1) {
          RestaurantDemoData.categories[idx].categoryName = catName.trim();
          RestaurantDemoData.categories[idx].order = catOrder;
        }
        showSnackBar("Category updated successfully", context);
      }
      categoryList.value = GetCategory();
      getCategories(context);
      return;
    }
    Map<String,String> params = {
      "type": type,
      "category": catName,
      "order": catOrder,
      "category_id": catId
    };
    print("Update category Params ${params.toString()}");
    http.post(ApiServices().updateCategories,
      headers: {
      "token": authToken!
      },
      body: jsonEncode(params)
    ).then((value) {
        final response = jsonDecode(value.body);
        print("Update category ${value.body}");
        if(response["success"] == "true"){
          showSnackBar("Category updated successfully", context);
          // if(type == "add"){
            categoryList.value = GetCategory();
            Future.delayed(const Duration(milliseconds: 500)).then((value) {
              getCategories(context);
            });
          // }
        } else{
          if(type == "add"){
            showSnackBar("Category added successfully", context);
          }else {
            showSnackBar(response["message"]!, context);
          }
        }
    });

  }

  void deleteCategory(context, String type, String catId) {
    if (RestaurantDemoData.isDemoMode) {
      RestaurantDemoData.categories.removeWhere((c) => c.id == catId);
      showSnackBar("Category deleted", context);
      categoryList.value = GetCategory();
      getCategories(context);
      return;
    }
    Map<String,String> params = {
      "type": type,
      "category_id": catId
    };
    http.post(ApiServices().deleteCategories,
    headers: {
      "token": authToken!
    },
      body: jsonEncode(params)
    ).then((value) {
        final response = jsonDecode(value.body);
        if(response["success"] == "true"){
          showSnackBar(response["message"]!, context);
          categoryList.value = GetCategory();
          Future.delayed(const Duration(milliseconds: 500)).then((value) {
            getCategories(context);
          });
        }else {
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void getSubCategory(context) {
    subCategoryList.clear();
    subOrderList.clear();
    if (RestaurantDemoData.isDemoMode) {
      subCategoryList.addAll(RestaurantDemoData.subCategories);
      for (final e in RestaurantDemoData.subCategories) {
        if (e.subOrder != null && !subOrderList.contains(e.subOrder)) {
          subOrderList.add(e.subOrder!);
        }
      }
      getCategories(context);
      isLoading.value = false;
      return;
    }
    http.get(ApiServices().getSubCategories,
    headers: {
      "token": authToken!
    }).then((value){
        final response = jsonDecode(value.body);
        print("Sub Category ${response.toString()}");
        if(response["success"] == "true"){
          var scList = GetSubCategory.fromJson(jsonDecode(value.body));
          scList.subCategoryList!.forEach((element) {
            if(element.subcategory!.length > 0 ) {
              element.subcategory!.forEach((e) {
                SubCategoryArray item = SubCategoryArray(
                    id: int.parse(element.id!),
                    catName: element.categoryName!,
                    catOrder: element.order!,
                    subCatId: int.parse(e.subcategoryId!),
                    subName: e.subcategoryName,
                    subOrder: e.order
                );
                subCategoryList.add(item);
                if (!subOrderList.contains(e.order))
                  subOrderList.add(e.order!);
              });
            }
          });
          print("After parsing ${subCategoryList.toString()}");
          getCategories(context);

        }else {
          subCategoryList.value.clear();;
          isLoading.value = false;
          // showSnackBar(response["message"]!, context);
        }
    });
  }

  void updateSubvCategory(context,String? type, String? catName, String? catId, String? subCatName, String? subCatId, String? subOrder) {
    if ((subCatName ?? "").trim().isEmpty) {
      showSnackBar("Please enter sub category name", context);
      return;
    }
    if (RestaurantDemoData.isDemoMode) {
      if (type == "add") {
        final nextSubId = 100 + RestaurantDemoData.subCategories.length + 1;
        RestaurantDemoData.subCategories.add(
          SubCategoryArray(
            id: int.tryParse(catId ?? "1") ?? 1,
            catName: catName ?? "Biryani",
            catOrder: "1",
            subCatId: nextSubId,
            subName: subCatName!.trim(),
            subOrder: subOrder ?? "1",
          ),
        );
        showSnackBar("Sub Category added", context);
      } else {
        final idx = RestaurantDemoData.subCategories
            .indexWhere((s) => s.subCatId.toString() == subCatId);
        if (idx != -1) {
          RestaurantDemoData.subCategories[idx].catName = catName;
          RestaurantDemoData.subCategories[idx].subName = subCatName!.trim();
          RestaurantDemoData.subCategories[idx].subOrder = subOrder;
        }
        showSnackBar("Sub Category updated", context);
      }
      getSubCategory(context);
      return;
    }
    Map<String,String> params = {
      "type": type!,
      "category": catId!,
      "subcategory": subCatName!,
      "order": subOrder!,
      "subcategory_id": subCatId!
    };
    print("Update Sub Category params ${params.toString()}");
    http.post(ApiServices().updateSubCategories,
      headers: {
        "token": authToken!
      },
      body: jsonEncode(params)
    ).then((value) {
        final response = jsonDecode(value.body);
        if(response["success"] == "true"){
          showSnackBar(response["message"]!, context);

            categoryList.value = GetCategory();
            subCategoryList.clear();
            isLoading.value = true;
            Future.delayed(const Duration(milliseconds: 500)).then((value) {
              getSubCategory(context);
            });

        }else {
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void deleteSubCategory(context,String type, String subCatId) {
    if (RestaurantDemoData.isDemoMode) {
      RestaurantDemoData.subCategories
          .removeWhere((s) => s.subCatId.toString() == subCatId);
      showSnackBar("Sub Category deleted", context);
      getSubCategory(context);
      return;
    }
    Map<String,String> params = {
      "type": type,
      "subcategory_id": subCatId
    };
    http.post(ApiServices().deleteSubCategories,
    headers: {
      "token": authToken!
    },
    body: jsonEncode(params)).then((value) {
        final response = jsonDecode(value.body);
        if(response["success"] == "true"){
          showSnackBar(response["message"]!, context);
          categoryList.value = GetCategory();
          subCategoryList.clear();
          isLoading.value = true;
          Future.delayed(const Duration(milliseconds: 500)).then((value) {
            getSubCategory(context);
          });
        }else {
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void getFoodItems(context, String from) {
    foodItemsList.value.clear();
    filterItemList.value.clear();
    if (RestaurantDemoData.isDemoMode) {
      getFoodUnits(context);
      foodItemsList.addAll(RestaurantDemoData.foodItems);
      filterItemList.addAll(RestaurantDemoData.foodItems);
      foodPageLoading.value = false;
      if (from.isEmpty) {
        getSubCategory(context);
      }
      return;
    }
    http.get(ApiServices().getFoodItems,
    headers: {
      "token": authToken!
    }).timeout(new Duration(seconds: 3)).then((value) {
        getFoodUnits(context);
        final response = jsonDecode(value.body);
        print("Food Items Response ${value.body}");
        if (response["success"] == "true") {

          var product = FoodItemsModel.fromJson(response);

            product.products!.asMap().forEach((key, value) {
              FoodItemsList foodList = FoodItemsList(
                foodId: value.productId,
                foodImage: value.image,
                foodName: value.productName,
                  foodStatus: value.status,
                availablity: value.availablity
              );
              foodItemsList.value.add(foodList);
              filterItemList.value.add(foodList);
            });
          foodPageLoading.value = false;
            if(from.isEmpty)
              getSubCategory(context);
        }else {
          foodItemsList.value.clear();
          filterItemList.value.clear();
          foodPageLoading.value = false;
          // showSnackBar(response["message"]!, context);
        }
    });
  }

  void getFoodUnits(context) {
    unitList.clear();
    if (RestaurantDemoData.isDemoMode) {
      unitModel = RestaurantDemoData.unitModel;
      unitModel?.units?.forEach((element) {
        if (element.unit != null) unitList.add(element.unit!);
      });
      return;
    }
    http.get(ApiServices().foodUnitType,
    headers: {
      "token": authToken!
    }).then((value) {
      if (value.statusCode == 200) {
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          unitModel = FoodUnitModel.fromJson(response);
          unitModel?.units!.forEach((element) {
            unitList.add(element.unit!);
          });
        } else {
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getFoodItemDetails(context,String type, [String? foodId, ]) {
    sizeList.value.clear();
    addOns.value.clear();
    sessionList.value.clear();

    if (RestaurantDemoData.isDemoMode) {
      if (type == "delete") {
        RestaurantDemoData.foodItems.removeWhere((f) => f.foodId == foodId);
        RestaurantDemoData.foodDetailsMap.remove(foodId);
        foodPageLoading.value = true;
        getFoodItems(context, "");
        showSnackBar("Food item deleted", context);
        return;
      }
      final details = RestaurantDemoData.foodDetailsMap[foodProdId] ??
          RestaurantDemoData.foodDetailsMap.values.first;
      categoryDetailsList.clear();
      for (final element in RestaurantDemoData.categories) {
        categoryDetailsList.add(element.categoryName ?? "");
        if (element.id == details.category) {
          foodSelectCat = element.categoryName ?? "";
          foodCatID = element.id;
        }
      }
      subCategoryDetailsList.clear();
      for (final element in RestaurantDemoData.subCategories) {
        subCategoryDetailsList.add(element.subName ?? "");
        if (element.subCatId.toString() == details.subcategory) {
          foodSelectedSubCat = element.subName ?? "";
          foodSubCatID = element.subCatId;
        }
      }
      if (foodSubCatID == null && RestaurantDemoData.subCategories.isNotEmpty) {
        foodSubCatID = RestaurantDemoData.subCategories.first.subCatId;
      }
      foodReceipeType = details.receipeType ?? "0";
      foodUnitType = details.unitType ?? "1";
      foodListOrder = details.order ?? "1";
      categoryController.text = details.itemName ?? "";
      isSold.value = details.status ?? "1";
      quantityController.text = details.qty ?? "1";
      foodPriceController.text = details.price ?? "0";
      final rawAvail = (details.available ?? "1").replaceAll("[", "").replaceAll("]", "").replaceAll(" ", "");
      sessionList.value = rawAvail.isEmpty ? ["1"] : rawAvail.split(",");
      for (final a in details.addon ?? []) {
        addOns.value.add({
          "addon": a.addon ?? "",
          "id": a.addonId ?? "",
          "price": a.price ?? "",
        });
      }
      foodItemDetails.value = details;
      return;
    }

    Map<String,String> params = {
      "type": type,
      "item_id": type == "delete" ? foodId! : foodProdId
    };
    print("getFoodItemDetails Params: ${params}");
    print("Auth Token: ${authToken}");
    http.post(ApiServices().updateFoodItems,
    headers: {
      "token": authToken!
    },
      body: jsonEncode(params)
    ).then((value) {
        final response = jsonDecode(value.body);
        print("Food Items Response ${value.body}");
        if (response["success"] == "true") {
          if(type == "view") {
            categoryList.value.category!.forEach((element) {
              categoryDetailsList.add(element.categoryName!);
              if (element.id == response["category"]) {
                foodSelectCat = element.categoryName!;
                foodCatID = element.id;
              }
            });
            subCategoryList.value.forEach((element) {
              subCategoryDetailsList.add(element.subName!);
              if (element.subCatId.toString() == response["subcategory"]) {
                foodSelectedSubCat = element.subName!;
                foodSubCatID = element.subCatId;
              }
            });
            if(foodSubCatID == null){
              foodSubCatID = subCategoryList.value[0].subCatId!;
            }
            foodReceipeType = response["receipe_type"];
            foodUnitType = response["unit_type"];
            foodListOrder = response["order"];
            categoryController.text = response["item_name"];
            isSold.value = response["availablity"] ?? "1";
            quantityController.text = response["qty"];
            foodPriceController.text = response["price"];
            String tt = response["available"].toString().replaceAll("[", "");
            tt = tt.replaceAll("]", "");
            tt = tt.replaceAll(" ", "");
            sessionList.value = tt.split(",");

            FoodDetailsModel temp = FoodDetailsModel.fromJson(response);

            temp.size!.asMap().forEach((key, value) {
              Map<String, String> dummy = {
                "size": value.unit!,
                "id": value.unitId!,
                "price": value.price!
              };
              sizeList.value.add(dummy);
            });

            temp.addon!.asMap().forEach((key, value) {
              Map<String, String> dummy = {
                "addon": value.addon!,
                "id": value.addonId!,
                "price": value.price!
              };
              addOns.value.add(dummy);
            });

            foodItemDetails.value = FoodDetailsModel.fromJson(response);
          } else{
            foodPageLoading.value = true;
            getFoodItems(context,"");
            showSnackBar(response["message"]!, context);
          }

        }else {
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void vaildateEditFood(context,String type){
    if(categoryController.text == ""){
      showSnackBar("Enter food name", context);
    }else if(quantityController.text == ""){
      showSnackBar("Enter food quantity", context);
    } else if(foodPriceController.text == ""){
      showSnackBar("Enter food price", context);
    } else if(foodScreenType == "add" && pickedImage == ""){
      showSnackBar("Upload food image", context);
    } else if(sessionList.value.length == 0){
      showSnackBar("Please choose any one avilable session", context);
    }
    // else if(sizeList.value.length == 0){
    //   showSnackBar("Please add any Sizes", context);
    // }
    /*else if(addOns.value.length == 0){
      showSnackBar("Please add any AddOns", context);
    } */else{
      editFoodDetails(context,type);
    }
  }

  void editFoodDetails(context,String type){
    if (RestaurantDemoData.isDemoMode) {
      if (type == "add") {
        final newId = (1000 + RestaurantDemoData.foodItems.length + 1).toString();
        RestaurantDemoData.foodItems.add(
          FoodItemsList(
            foodId: newId,
            foodName: categoryController.text.trim(),
            foodImage: pickedImagePath.value,
            foodStatus: isSold.value,
            availablity: isSold.value,
          ),
        );
        RestaurantDemoData.foodDetailsMap[newId] = FoodDetailsModel(
          success: "true",
          category: foodCatID?.toString() ?? "1",
          subcategory: foodSubCatID?.toString() ?? "101",
          itemName: categoryController.text.trim(),
          receipeType: foodReceipeType?.toString() ?? "0",
          unitType: foodUnitType?.toString() ?? "1",
          qty: quantityController.text.trim(),
          price: foodPriceController.text.trim(),
          available: sessionList.value.map((e) => e.toString()).join(","),
          order: foodListOrder?.toString() ?? "1",
          status: isSold.value,
          image: pickedImagePath.value,
          size: [],
          addon: [],
        );
        showSnackBar("Food item added", context);
      } else {
        final idx = RestaurantDemoData.foodItems
            .indexWhere((f) => f.foodId == foodProdId);
        if (idx != -1) {
          RestaurantDemoData.foodItems[idx].foodName =
              categoryController.text.trim();
          RestaurantDemoData.foodItems[idx].availablity = isSold.value;
          RestaurantDemoData.foodItems[idx].foodStatus = isSold.value;
        }
        showSnackBar("Food item updated", context);
      }
      pickedImagePath.value = "";
      foodPageLoading.value = true;
      getFoodItems(context, "");
      navigator?.navigateScreen(HomeScreens.goBack, "");
      return;
    }

    final Map<String, dynamic> params;
    String available = sessionList.value.toString();
    available = available.replaceAll("[", "");
    available = available.replaceAll("]", "");
    if(type == "update") {
      params = {
        "type": type,
        "item_id": foodProdId,
        "category": foodCatID,
        "subcategory": foodSubCatID.toString(),
        "itemname": categoryController.text,
        "receipe_type": foodReceipeType,
        "unit_type": foodUnitType,
        "qty": quantityController.text,
        "baseprice": foodPriceController.text,
        "package_charge": appPreference.packageCharge! ? "1" : "0",
        "available": available,
        "availablity": isSold.value,
        "order": foodListOrder,
        // "size": jsonEncode(sizeList.value),
        "addon": jsonEncode(addOns.value),
        "item_image": pickedImage
      };
    }else{
      params = {
        "type": type,
        "item_id": foodProdId,
        "category": foodCatID,
        "subcategory": foodSubCatID.toString(),
        "itemname": categoryController.text,
        "receipe_type": foodReceipeType,
        "unit_type": foodUnitType,
        "qty": quantityController.text,
        "baseprice": foodPriceController.text,
        "package_charge": appPreference.packageCharge! ? "1" : "0",
        "available": available,
        "availablity": isSold.value,
        "order": foodItemsList.value.length == 0 ? 1 : foodItemsList.value.length,
        // "size": jsonEncode(sizeList.value),
        "addon": jsonEncode(addOns.value),
        "item_image": pickedImage
      };
    }
    print("Edit food details params ${params.toString()}");
     Map<String, String> header = {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      "token": authToken!,
    };

     http.Client client = http.Client();
     client.post(ApiServices().editFoodDetails,
         body: jsonEncode(params),
         headers: <String, String>{
           'Content-Type': 'application/json; charset=UTF-8',
           "token": authToken!,
         }
     ).then((value) {
        pickedImagePath.value = "";
        foodPageLoading.value = true;
        getFoodItems(context,"");
        navigator!.navigateScreen(HomeScreens.goBack, "");
    });


  }

  void setInititalDataFoodAdd(context){
    categoryList.value.category == null ?
    categoryDetailsList.clear() :
    categoryList.value.category!.forEach((element) {
      categoryDetailsList.add(element.categoryName!);
    });
    foodSelectCat = categoryList.value.category == null ? "" : categoryList.value.category![0].categoryName!;
    foodCatID = categoryList.value.category == null ? 0 : categoryList.value.category![0].id;
    subCategoryList.value.forEach((element) {
      subCategoryDetailsList.add(element.subName!);
    });
    foodSelectedSubCat = subCategoryList.value.length == 0 ? "" : subCategoryList.value[0].subName!;
    foodSubCatID = subCategoryList.value.length == 0 ? "" : subCategoryList.value[0].subCatId;
    foodReceipeType = "0";
    foodUnitType = "0";
    foodListOrder = "0";
    categoryController.text = "";
    quantityController.text = "";
    foodPriceController.text = "";
    isLoading.value = false;
  }

  void updateFoodStatus(context, String foodItemId, String status) {
    if (RestaurantDemoData.isDemoMode) {
      final idx = RestaurantDemoData.foodItems
          .indexWhere((f) => f.foodId == foodItemId);
      if (idx != -1) {
        RestaurantDemoData.foodItems[idx].foodStatus = status;
      }
      showSnackBar("Food status updated", context);
      return;
    }
    Map<String,String> params = {
      "item_id": foodItemId,
      "status": status
    };
    print("Update food status: ${params.toString()}");
    http.post(ApiServices().updateFoodStatus,
    headers: {
      "token": authToken!
    },
    body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("update food status response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          showSnackBar(response["message"]!, context);
        }else {
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getOffersList(context) {
    getFoodItems(context, "offer");
    if (RestaurantDemoData.isDemoMode) {
      offersList.value = OffersModel(
        success: "true",
        offers: List<Offers>.from(RestaurantDemoData.offers),
      );
      return;
    }
    http.get(ApiServices().getOffersList,

    headers: {
      "token": authToken!
    }).then((value) {
        print("getOffersList response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          offersList.value = OffersModel.fromJson(jsonDecode(value.body));
        }else {
          offersList.value.success = "false";
          offersList.value.error = "true";
          offersList.refresh();
          // showSnackBar(response["message"]!, context);
        }
    });
  }
  
  void updateOffer(context, String type, int selectedIndex, String offerOn, String offerIn, String availablity) {
    if (categoryController.text.trim().isEmpty) {
      showSnackBar("Please enter offer name", context);
      return;
    }
    if (RestaurantDemoData.isDemoMode) {
      if (type == "add") {
        RestaurantDemoData.offers.add(
          Offers(
            offerId: (RestaurantDemoData.offers.length + 1).toString(),
            offerName: categoryController.text.trim(),
            offerOn: offerOn,
            offerIn: offerIn,
            offerDetails: quantityController.text.trim(),
            minOrder: foodPriceController.text.trim(),
            maxDiscount: discountController.text.trim(),
            status: availablity,
            offerImage: offerImagePath.value,
          ),
        );
        showSnackBar("Offer added", context);
      } else {
        if (selectedIndex >= 0 && selectedIndex < RestaurantDemoData.offers.length) {
          final existing = RestaurantDemoData.offers[selectedIndex];
          existing.offerName = categoryController.text.trim();
          existing.offerOn = offerOn;
          existing.offerIn = offerIn;
          existing.offerDetails = quantityController.text.trim();
          existing.minOrder = foodPriceController.text.trim();
          existing.maxDiscount = discountController.text.trim();
          existing.status = availablity;
        }
        showSnackBar("Offer updated", context);
      }
      offersList.value = OffersModel();
      getOffersList(context);
      navigator?.navigateScreen(HomeScreens.goBack, "");
      return;
    }
    Map<String,String> params = {
      "type": type,
      "offer_name": categoryController.text,
      "offer_id": type == "update" ? offersList.value.offers![selectedIndex].offerId! : "",
      "offer_on": offerOn,
      "offer_in": offerIn,
      "offer_details": quantityController.text,
      "min_order": foodPriceController.text,
      "max_discount": discountController.text,
      "status": availablity,
      "offer_image": offerImage,
    };
    print("updateOffer: ${jsonEncode(params)}");
    http.post(ApiServices().updateOfferList,
    headers: {
      "token": authToken!
    },
    body: jsonEncode(params)).then((value) {
        showSnackBar("Offered Updated", context);
        offersList.value = OffersModel();
        getOffersList(context);
        navigator!.navigateScreen(HomeScreens.goBack, "");
    });
  }
  void updateOfferStatus(context, String offerId, String status) {
    if (RestaurantDemoData.isDemoMode) {
      final idx =
          RestaurantDemoData.offers.indexWhere((o) => o.offerId == offerId);
      if (idx != -1) {
        RestaurantDemoData.offers[idx].status = status;
      }
      showSnackBar("Offer status updated", context);
      return;
    }
    Map<String,String> params = {
      "offer_id": offerId,
      "status": status
    };
    print("Update offer status: ${params.toString()}");
    http.post(ApiServices().updateOfferStatus,
        headers: {
          "token": authToken!
        },
        body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("update offer status response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          showSnackBar(response["message"]!, context);
        }else {
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }
  void deleteOffers(context, String offerId) {
    if (RestaurantDemoData.isDemoMode) {
      RestaurantDemoData.offers.removeWhere((o) => o.offerId == offerId);
      offersList.value = OffersModel();
      getOffersList(context);
      showSnackBar("Offer deleted", context);
      return;
    }
    Map<String,String> param = {
      "type": "delete",
      "offer_id": offerId
    };
    http.post(ApiServices().offerDelete,
    headers: {
      "token": authToken!
    },
    body: jsonEncode(param)).then((value) {
      if(value.statusCode == 200) {
        print("updateOffer response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          offersList.value = OffersModel();
          getOffersList(context);
          showSnackBar(response["message"]!, context);
        }else {
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void filterItems(bool isAvailable, bool isSoldOut){
    if((isAvailable && isSoldOut) || (!isAvailable && !isSoldOut)){
      filterItemList.value = foodItemsList;
    }else if(isAvailable){
      filterItemList.value = foodItemsList.where((p0) => p0.availablity == '1').toList();
    }else if(isSoldOut){
      filterItemList.value = foodItemsList.where((p0) => p0.availablity == '0').toList();
    }
  }
}