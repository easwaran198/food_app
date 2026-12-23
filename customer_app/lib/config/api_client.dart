import 'package:http/http.dart' as http;

import '../constants.dart';


class ApiServices{
  final apiClient = http.Client();
  final sendOTP = Uri.parse("${URL}sendotp");
  final verifyOTP = Uri.parse("${URL}verifyotp");
  final socialLogin = Uri.parse("${URL}sociallogin");
  final updateLocation = Uri.parse("${URL}update_location");
  final getLocation = Uri.parse("${URL}get_location");

  //Home APIs

  final getRestaurantType = Uri.parse("${URL}restaurant_type");
  final getNearByShops = Uri.parse("${URL}other_shop");
  final getPopularShops = Uri.parse("${URL}getpopular_shop");
  final getShopDetails = Uri.parse("${URL}shop_details");
  final getSearchResult = Uri.parse("${URL}search_shop");

  final getCategories = Uri.parse("${URL}categorylist");
  final updateCart = Uri.parse("${URL}update_cart");
  final getCart = Uri.parse("${URL}cartlist");
  final deleteCartItem = Uri.parse("${URL}delete_cart");
  final clearCart = Uri.parse("${URL}clearcart");

  //Promo code
  final getAvailableCodes  = Uri.parse("${URL}available_offers");
  final getPromoCodes  = Uri.parse("${URL}getpromo_code");
  final applyOffer  = Uri.parse("${URL}apply_offer");

  final addReview  = Uri.parse("${URL}add_review");

  //Order
  final placeOrder  = Uri.parse("${URL}placeorder");
  final getOrdersList  = Uri.parse("${URL}getorders");
  final cancelOrder  = Uri.parse("${URL}cancel_order");
  final getOrderDetails  = Uri.parse("${URL}order_details");
  final cardPayment  = Uri.parse("${URL}payment");

  //Profile
  final getProfile  = Uri.parse("${URL}getprofile");
  final updateProfile  = Uri.parse("${URL}editprofile");

  final getFAQ  = Uri.parse("${URL}faq_list");
  final getSettings  = Uri.parse("${URL}setting");
  final getAdminStatus  = Uri.parse("${URL}admin_popup");

}