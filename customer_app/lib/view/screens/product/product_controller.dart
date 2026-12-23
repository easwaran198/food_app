import 'dart:convert';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/constants.dart';
import 'package:chinnaas_customer/models/available_offer_model.dart';
import 'package:chinnaas_customer/models/cart_details_model.dart';
import 'package:chinnaas_customer/models/catgeory_model.dart';
import 'package:chinnaas_customer/models/location_model.dart';
import 'package:chinnaas_customer/models/shop_details_model.dart';
import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/view/screens/product/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:http/http.dart' as http;

class ProductController extends BaseController{
  HomeNavigator? navigator;

  var shopDetailsModel = ShopDetailsModel().obs;
  TabController? tabController;

  var placeOrderLoader = false.obs;



  List<String> categoryName = [];

  String shopId = "";

  var locationModel = LocationModel().obs;

  var quantity = "0".obs;
  var addOns = <Addons>[].obs;

  var deliveryOption = "1".obs;
  var selectedLoc = "0".obs;
  var selectedPayment = "1".obs;

  var cartItems = <CartItems>[].obs;

  var isBottomButtonVisible = true.obs;

  bool isCod = false, isCard = false;

  var overallQuantity = 0.obs;
  var availableOffers = AvailableOffersModel().obs;
  String razorPayKey="";


  TextEditingController orderNotesController = TextEditingController();

  CartDetails? cartDetails;

  var isOfferApplied = false.obs;
  var appliedOfferID = "".obs;
  var appliedOfferOn = "".obs;
  var isOfferLoader = false.obs;

  String subTotal = "", deliveryCharge = "", discountValue = "", grantTotal ="", taxAmount ="", offerId ="",bookingId = "",offerOn ="", offerType = "";

  String itemGST = "", deliveryGST = "", packageCharge = "", minPrice = "", maxPrice = "", orderid = "";

  @override
  void onReady() {
    super.onReady();
  }

  void getShopDetails(context) async{
    Map<String,String> param = {
      "shop_id": shopId
    };
    print("Shop Details: ${param}");
    http.post(ApiServices().getShopDetails,
    headers: {
      "token": appPreference.accessToken!,
    }, body: jsonEncode(param)
    ).then((value) {
      if(value.statusCode == 200) {
        print("getShopDetails response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          var temp = ShopDetailsModel.fromJson(jsonDecode(value.body));
          temp.shopItems?.forEach((element) {
            categoryName.add(element.categoryName!);
          });
          if(appPreference.isCartAdded!){
            getCartDetails(context, "initial").then((val) {
              shopDetailsModel.value = ShopDetailsModel.fromJson(jsonDecode(value.body));
            });
          }else{
            shopDetailsModel.value = ShopDetailsModel.fromJson(jsonDecode(value.body));
          }
          shopID = shopDetailsModel.value.shopId;

        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
    });

  }


  void updateCart(context, int prodIndex, int foodIndex){
    if(quantity.value != "0") {
      if (cartItems.length > 0) {
        var temp = cartItems.where((p0) => p0.productId ==
            shopDetailsModel.value.shopItems?[prodIndex].products?[foodIndex]
                .itemId);
        if (temp.length > 0) {
          var temp1 = temp.first;
          temp1.quantity = quantity.value;
          temp1.addOns = addOns.value;
          temp1.deliveryOption = deliveryOption.value;
          int ind = cartItems.indexOf(temp.first);
          cartItems.value.removeAt(ind);
          cartItems.value.insert(ind, temp1);
          cartItems.refresh();
          updateCartAPI(context, temp1,"view");
        }else{
          CartItems item = CartItems(
            productId: shopDetailsModel.value.shopItems?[prodIndex]
                .products?[foodIndex].itemId,
            quantity: quantity.value,
            deliveryOption: deliveryOption.value,
            addOns: addOns.value,
          );
          cartItems.value.add(item);
          cartItems.refresh();
          updateCartAPI(context, item,"view");
        }
      } else {
        CartItems item = CartItems(
          productId: shopDetailsModel.value.shopItems?[prodIndex]
              .products?[foodIndex].itemId,
          quantity: quantity.value,
          deliveryOption: deliveryOption.value,
          addOns: addOns.value,
        );
        cartItems.value.add(item);
        cartItems.refresh();
        updateCartAPI(context, item,"view");
      }
    }else{
      showSnackBar("Please choose the quantity", context);
    }
  }

  void updateCartAPI(context, CartItems items, String from, [String? cartId]){

    //

    List<String> addid = [];
    List<String> addQu = [];

    items.addOns?.forEach((element) {
      addid.add(element.addonId!);
      addQu.add(element.quantity!);
    });

    String addonTemp = addid.toString().replaceAll("[", "");
    addonTemp = addonTemp.replaceAll("]", "");

    String addonTemp1 = addQu.toString().replaceAll("[", "");
    addonTemp1 = addonTemp1.replaceAll("]", "");

    Map<String,String> param;
    if(items.quantity!.toString() == "0"){
      deleteCartItem(context, cartId!);
    }
    else{
    if(addonTemp.isNotEmpty) {
      param = {
        "productid": items.productId!.toString(),
        "qty": items.quantity!.toString(),
        "addon": "${addonTemp}",
        "addon_qty": "${addonTemp1}"
      };
    }else{
      param = {
        "productid": items.productId!.toString(),
        "qty": items.quantity!.toString(),
      };
    }

    print("Update Cart API Params: ${param}");

    if(from == "view") {
      if (cartItems.value.length == 1) {
        overallQuantity.value = int.parse(items.quantity!);
      } else {
        overallQuantity.value = overallQuantity.value + int.parse(items.quantity!);
      }
    }

    print("updateCartAPI Params: ${param}");

    http.post(ApiServices().updateCart,
        headers: {
          "token": appPreference.accessToken!
        },
        body: jsonEncode(param)
    ).then((value) {
      print("updateCartAPI response: ${value.body}");
          appPreference.isCartAdded = true;
      isBottomButtonVisible.value = true;
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          if(from == "view") {
            showSnackBar("Cart updated", context);
            navigator!.navigateScreen(Screens.goBack, "");
          }else{
            getCartDetails(context, "");
          }
        }else{
          isLoading.value = false;
          Get.snackbar("Error Alert",response["message"]! ,snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.white);
          showSnackBar(response["message"]!, context);
        }
    });}
  }

  Future<void> getCartDetails(context,String from) async{
    http.get(ApiServices().getCart,
        headers: {
          "token": appPreference.accessToken!
    }).then((value) {
      print("getCartDetails response: ${value.body}");
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        cartDetails = CartDetails.fromJson(jsonDecode(value.body));
        shopID = cartDetails!.vendorId!;
        isCod = cartDetails!.cod! == 0 ? false : true;
        isCard = cartDetails!.onlinePayment! == 0 ? false : true;
        List<CartItems> temp = [];
        appPreference.isCartAdded = true;
        isBottomButtonVisible.value = true;
        if (isOfferApplied.value) {
          applyOffer(context, appliedOfferID.value, appliedOfferOn.value);
          if (from == "cart") {
            navigator!.navigateScreen(Screens.cartDetails, "");
          }
        }
        else {
        cartDetails!.cart?.forEach((element) {
          List<Addons> addonTemp = [];
          if (element.addon!.length > 0) {
            element.addon?.forEach((element1) {
              Addons tt = Addons(
                  addonId: element1.addonid!,
                  quantity: element1.addonQuantity!
              );
              addonTemp.add(tt);
              addOns.value.add(tt);
            });
          }

          CartItems item = CartItems(
              productId: element.productid,
              quantity: element.qty,
              deliveryOption: "0",
              addOns: addonTemp
          );
          overallQuantity = overallQuantity + int.parse(element.qty!);
          temp.add(item);
        });
        cartItems.value.addAll(temp);
        cartItems.refresh();
        subTotal = cartDetails!.subTotal!.toString();
        discountValue = "";
        minPrice = cartDetails!.minOrderAmt!;
        maxPrice = cartDetails!.free_shipping!;
        grantTotal = cartDetails!.grandTotal!.toString();
        taxAmount = cartDetails!.taxAmt!.toString();
        deliveryCharge = cartDetails!.deliverycharge!.toString();
        itemGST = cartDetails!.itemGst!.toString();
        deliveryGST = cartDetails!.deliverychargeGst!.toString();
        packageCharge = cartDetails!.packingCharge!.toString();
        if (from == "cart") {
          navigator!.navigateScreen(Screens.cartDetails, "");
        }
        isLoading.value = false;
      }
        } else {
        appPreference.isCartAdded = false;
        isBottomButtonVisible.value = false;
        isLoading.value = false;
        if (!response["message"].toString().contains("No Records Found")) {
          showSnackBar(response["message"]!, context);
        }
      }
    });
  }

  void deleteCartItem(context, String cartId){
    isLoading.value = true;
    var param = {
      "cartid": cartId,
    };

    print("deleteCartItem Params ${param}");

    http.post(ApiServices().deleteCartItem,
    headers: {
      "token": appPreference.accessToken!
    },
    body: jsonEncode(param)).then((value) {
      if(value.statusCode == 200) {
        print("deleteCartItem response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          getCartDetails(context, "");
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
    });

  }

  void getAvailableOffers(context){
    http.get(ApiServices().getAvailableCodes,
    headers: {
      "token": appPreference.accessToken!
    }).then((value) {
      if(value.statusCode == 200) {
        print("getAvailableOffers response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
         availableOffers.value = AvailableOffersModel.fromJson(jsonDecode(value.body));
        }else {
          isLoading.value = false;
          availableOffers.value.success = "false";
          availableOffers.refresh();
        }
      }else{
        availableOffers.value.success = "false";
        availableOffers.refresh();
        // isLoading.value = false;
        // showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void applyOffer(context, String id, String offer_on){
    var param = {
      "offer_id": id,
      "offer_on": offer_on
    };
    print("applyOffer Params ${param}");
    http.post(ApiServices().applyOffer,
        headers: {
          "token": appPreference.accessToken!
        },
    body: jsonEncode(param)).then((value) {
        print("applyOffer response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          offerId = response["offer_id"].toString();
          offerOn = response["offer_id"].toString();
          offerType = response["offer_type"].toString();
          subTotal = response["sub_total"].toString();
          grantTotal = response["grand_total"].toString();
          taxAmount = response["tax_amt"].toString();
          discountValue = response["offer_discount"].toString();
          deliveryCharge = response["deliverycharge"].toString();
          // itemGST = cartDetails!.itemGst!.toString();
          // deliveryGST = cartDetails!.deliverychargeGst!.toString();
          packageCharge = response["packing_charge"].toString();
          isOfferLoader.value = false;
          isLoading.value = false;
          // isOfferApplied.value = false;
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
    });
  }

  void getLocations(context){
    http.get(ApiServices().getLocation,
    headers: {
      "token": appPreference.accessToken!
    }).then((value) {
      if(value.statusCode == 200) {
        print("getLocations response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          selectedLoc.value = response["locations"][0]["location_id"];
          locationModel.value = LocationModel.fromJson(jsonDecode(value.body));
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        isLoading.value = false;
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  Future<void> placeOrder(context) async{

    var params = {
      "vendor_id": shopID,
      "order_type": deliveryOption.value,
      "order_notes":orderNotesController.text,
      "address": selectedLoc.value,
      "payment_mode": selectedPayment.value,
      "apply_id": offerId,
      "offer_on": offerOn,
      "offer_type": offerType,
      "sub_total": subTotal,
      "offer_discount": discountValue,
      "tax_amt": taxAmount,
      "delivery_charge": deliveryCharge,
      "packing_charge": packageCharge,
      "grand_total": grantTotal
    };

    print("Place Order Params: ${params}");

    http.post(ApiServices().placeOrder,
        headers: {
          "token": appPreference.accessToken!
        },
    body: jsonEncode(params)).then((value) {
        print("placeOrder response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          appPreference.isCartAdded = false;
          isBottomButtonVisible.value = true;
           bookingId = response["orderid"];
           orderid = response['oid'];
          isOfferApplied.value = false;
          appliedOfferID.value = "";
          appliedOfferOn.value = "";
          placeOrderLoader.value = false;
          if(selectedPayment.value == "2"){
            navigator!.navigateScreen(Screens.openCheckout, "");
          }else {
            navigator!.navigateScreen(Screens.orderPlaced, "");
          }
        }else {
          placeOrderLoader.value = false;
          showSnackBar(response["message"]!, context);
        }

    });
  }

  void cardPayment(context, String paymentId, String status){
    placeOrderLoader.value = true;
    var params = {
      "orderid": bookingId,
      "payment_status": status,
      "paymentid": paymentId
    };
    print("cardPayment params: ${params}");
    http.post(ApiServices().cardPayment,
        headers: {
          "token": appPreference.accessToken!
        },
        body: jsonEncode(params)).then((value) {
      final response = jsonDecode(value.body);
      print("cardPayment response: ${jsonDecode(value.body)}");
      if (response["success"] == "true") {
        placeOrderLoader.value = false;
        bookingId = response["orderid"];
        orderid = response['oid'];
        if(status == "failure" ){
          showSnackBar("Payment failed", context);
          navigator!.navigateScreen(Screens.home, "");
        }else {
          navigator!.navigateScreen(Screens.orderPlaced, "");
        }
      }else {
        placeOrderLoader.value = false;
        showSnackBar(response["message"]!, context);
    }
    });
  }

  void clearCart(context){
    isLoading.value = true;
    http.post(ApiServices().clearCart,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      final response = jsonDecode(value.body);
      print("Clear cart response: ${response}");
      if (response["success"] == "true") {
        showSnackBar("Cart Cleared", context);
        appPreference.isCartAdded = false;
        isBottomButtonVisible.value = false;
        isLoading.value = false;
      }
    });
  }

  void getPaymentKey(){
    http.get(ApiServices().getSettings,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
          print("getPaymentKey response");
        print("getPrivacy response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          print("razorPayKey: ${response['razorpay_key']}");
          razorPayKey = response['razorpay_key'];
        }else {
          // showSnackBar(response["message"]!, context);
        }
    });
  }
@override
  void dispose() {
  isOfferApplied.value = false;
  appliedOfferID.value = "";
  appliedOfferOn.value = "";
    super.dispose();
  }

}