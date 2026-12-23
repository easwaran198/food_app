import 'package:chinnaas_deliveryboy/view/screens/home/home_controller.dart';
import 'package:chinnaas_deliveryboy/view/screens/profile/order_details_controller.dart';
import 'package:chinnaas_deliveryboy/view/screens/profile/profile_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<OrderDetailsController>(
        () => OrderDetailsController(),
        fenix: true);
  }
}
