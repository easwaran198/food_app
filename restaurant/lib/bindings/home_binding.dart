import 'package:get/get.dart';
import 'package:restuarant/models/notification_model.dart';
import 'package:restuarant/views/category/category_controller.dart';
import 'package:restuarant/views/homescreen/home_controller.dart';
import 'package:restuarant/views/menu/orders/order_controller.dart';
import 'package:restuarant/views/menu/sales/sales_controller.dart';
import 'package:restuarant/views/others/notification_controller.dart';
import 'package:restuarant/views/profile/profile_controller.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(()=> ProfileController(), fenix: true);
    Get.lazyPut<HomeController>(()=> HomeController(), fenix: true);
    Get.lazyPut<CategoryController>(()=> CategoryController(), fenix: true);
    Get.lazyPut<OrderController>(()=> OrderController(), fenix: true);
    Get.lazyPut<SalesController>(()=> SalesController(), fenix: true);
    Get.lazyPut<NotificationModel>(()=> NotificationModel(), fenix: true);
    Get.lazyPut<NotificationController>(()=> NotificationController(), fenix: true);
  }
}