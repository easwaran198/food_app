import 'package:chinnaas_deliveryboy/view/authentication/auth_controller.dart';
import 'package:get/get.dart';

import '../preference/app_preference.dart';

class InititalBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AppPreference>(()=> AppPreference(), fenix: true);
    Get.lazyPut<AuthController>(()=> AuthController(), fenix: true);
  }
}