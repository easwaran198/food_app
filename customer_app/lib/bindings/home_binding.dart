import 'package:chinnaas_customer/view/screens/home/home_controller.dart';
import 'package:chinnaas_customer/view/screens/location/address/address_controller.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_location_controller.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_controller.dart';
import 'package:chinnaas_customer/view/screens/orders/order_controller.dart';
import 'package:chinnaas_customer/view/screens/other/otherController.dart';
import 'package:chinnaas_customer/view/screens/product/product_controller.dart';
import 'package:chinnaas_customer/view/screens/profile/profile_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<GetLocationController>(()=> GetLocationController(), fenix: true);
    Get.lazyPut<MainController>(()=> MainController(), fenix: true);
    Get.lazyPut<HomeController>(()=> HomeController(), fenix: true);
    Get.lazyPut<ProductController>(()=> ProductController(), fenix: true);
    Get.lazyPut<OrderController>(()=> OrderController(), fenix: true);
    Get.lazyPut<ProfileController>(()=> ProfileController(), fenix: true);
    Get.lazyPut<AddressController>(()=> AddressController(), fenix: true);
    Get.lazyPut<OtherControllers>(()=> OtherControllers(), fenix: true);
  }
}