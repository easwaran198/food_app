import 'dart:convert';

import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/models/popular_rest_model.dart';
import 'package:chinnaas_customer/models/promo_code_model.dart';
import 'package:chinnaas_customer/models/restaurant_model.dart';
import 'package:chinnaas_customer/models/restaurant_type_model.dart';
import 'package:chinnaas_customer/models/search_model.dart' as search;
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/view/screens/home/home_screen.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

class HomeController extends MainController{
  HomeNavigator? navigator;

  var category = <CategoryImage>[].obs;
  var restaurantModel = RestaurantModel().obs;
  var popularRestModel = PopularRestaurantModel().obs;
  var promoModel = PromoCodeModel().obs;
  var searchModel = search.SearchModel().obs;

  TextEditingController searchController = TextEditingController();

  String searchKey = "", selectedCatId = "";

  @override
  void onReady() {
    super.onReady();
  }

  void getRestuarantTypes(context){
    getPromoCode(context);
    http.get(ApiServices().getRestaurantType,
    headers: {
      "token": appPreference.accessToken!
    }).then((value) {
      RestaurantTypeModel restaurantTypeModel;
      if(value.statusCode == 200) {
        print("getRestuarantTypes response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          restaurantTypeModel = RestaurantTypeModel.fromJson(jsonDecode(value.body));
          category.value.clear();
          if(restaurantTypeModel.types!.length > 0){
            restaurantTypeModel.types!.forEach((element) {
              CategoryImage temp = CategoryImage(title: element.typeName!, image: element.img!, catId: element.id!);
              category.value.add(temp);
            });
            category.refresh();
            getNearByRestaurant(context);
            // isLoading.value = false;
          }

        }else {
          isLoading.value = false;
          showSnackBar("Not authorized", context);
          appPreference.removePreference();
          navigator!.navigateScreen(Screens.signOut, "");
        }
      }else{
        isLoading.value = false;
        showSnackBar("Not authorized", context);
        appPreference.removePreference();
        navigator!.navigateScreen(Screens.signOut, "");
      }
    });
  }

  void getPromoCode(context){
    http.get(ApiServices().getPromoCodes,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getPromoCode response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          promoModel.value = PromoCodeModel.fromJson(jsonDecode(value.body));
          // isLoading.value = false;
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getNearByRestaurant(context){
    http.get(ApiServices().getNearByShops,
    headers: {
      "token": appPreference.accessToken!
    }).then((value) {

        print("getNearByRestaurant response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          restaurantModel.value = RestaurantModel.fromJson(jsonDecode(value.body));
          getPopularRestaurant(context);
          // isLoading.value = false;
        }else {
          isLoading.value = false;
          restaurantModel.value.success = null;
          restaurantModel.refresh();
          showSnackBar("No Nearby Restarants", context);
          getPopularRestaurant(context);
        }
    });
  }

  void getPopularRestaurant(context){
    http.get(ApiServices().getPopularShops,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      if(value.statusCode == 200) {
        print("getPopularRestaurant response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          popularRestModel.value = PopularRestaurantModel.fromJson(jsonDecode(value.body));
          isLoading.value = false;
        }else {
          popularRestModel.value.success = null;
          popularRestModel.refresh();
          isLoading.value = false;
          popularRestModel.value.success = null;
          popularRestModel.refresh();
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getSearchResult(context){
    searchModel.value = search.SearchModel();
    final param = {
      "keyword": searchKey,
      "typeid": selectedCatId
    };
    http.post(ApiServices().getSearchResult,
        headers: {
          "token": appPreference.accessToken!
        },
    body: jsonEncode(param)).then((value) {
        print("getSearchResult response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          searchModel.value = search.SearchModel.fromJson(jsonDecode(value.body));
        } else {
          final fallback = _localShopFallback();
          if (fallback.isNotEmpty) {
            searchModel.value = search.SearchModel(
              success: "true",
              error: "false",
              nearbyshop: fallback,
            );
          } else {
            searchModel.value.success = "false";
            searchModel.value.error = "true";
            searchModel.refresh();
            showSnackBar(response["message"]!, context);
          }
        }
    });
  }

  List<search.Nearbyshop> _localShopFallback() {
    String? catTitle;
    if (selectedCatId.isNotEmpty) {
      for (final c in category) {
        if (c.catId == selectedCatId) {
          catTitle = c.title.toLowerCase();
          break;
        }
      }
    }
    final kw = searchKey.trim().toLowerCase();
    final seenIds = <String>{};
    final results = <search.Nearbyshop>[];

    void addIfMatches(String? id, String? name, String? image, String? types, String? review) {
      if (id == null || seenIds.contains(id)) return;
      final t = (types ?? "").toLowerCase();
      final n = (name ?? "").toLowerCase();
      final catMatch = catTitle == null || t.contains(catTitle);
      final kwMatch = kw.isEmpty || n.contains(kw) || t.contains(kw);
      if (catMatch && kwMatch) {
        seenIds.add(id);
        results.add(search.Nearbyshop(
          shopId: id,
          name: name ?? "",
          image: image ?? "",
          types: types ?? "",
          rating: (review == null || review.isEmpty) ? "later" : review,
          distance: "",
          duration: "",
          location: "",
          pricerange: "",
        ));
      }
    }

    for (final s in popularRestModel.value.popularshop ?? []) {
      addIfMatches(s.shopId, s.name, s.image, s.types, s.restaurantReview);
    }
    for (final s in restaurantModel.value.nearbyshop ?? []) {
      addIfMatches(s.shopId, s.name, s.image, s.types, s.restaurantReview);
    }
    return results;
  }


}