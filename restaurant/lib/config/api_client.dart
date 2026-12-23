import '../constants.dart';
import 'package:http/http.dart' as http;

class ApiServices{
  final apiClient = http.Client(

  );
  final shopLogin = Uri.parse("${URL}vendor_login");
  final shopProfile = Uri.parse("${URL}vendor_getprofile");
  final editShopProfile = Uri.parse("${URL}vendor_editprofile");

  //Categories
  final getCategories = Uri.parse("${URL}categorylist");
  final updateCategories = Uri.parse("${URL}category_update");
  final deleteCategories = Uri.parse("${URL}category_delete");

  //SubCategories
  final getSubCategories = Uri.parse("${URL}subcategorylist");
  final updateSubCategories = Uri.parse("${URL}subcategory_update");
  final deleteSubCategories = Uri.parse("${URL}subcategory_delete");

  //FoodItems
  final getFoodItems = Uri.parse("${URL}itemlist");
  final updateFoodItems = Uri.parse("${URL}item_delete");
  final editFoodDetails = Uri.parse("${URL}item_update");
  final foodUnitType = Uri.parse("${URL}unit_list");
  final updateFoodStatus = Uri.parse("${URL}item_statuschange");

  //Offers
  final getOffersList = Uri.parse("${URL}offers_list");
  final updateOfferList = Uri.parse("${URL}offer_update");
  final offerDelete = Uri.parse("${URL}offer_delete");
  final updateOfferStatus = Uri.parse("${URL}offer_statuschange");

  //Orders
  final getOrders = Uri.parse("${URL}resorder");
  final changeOrderStatus = Uri.parse("${URL}change_order");
  final getSales = Uri.parse("${URL}sales_count");
  final getPaymentList = Uri.parse("${URL}payment_list");
  final getPaymentReport = Uri.parse("${URL}payment_report");
  final getOrderReport = Uri.parse("${URL}order_report");
  final getNotification = Uri.parse("${URL}vendor_notification");
}