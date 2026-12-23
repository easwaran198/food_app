
import 'package:get/get.dart';
import 'package:restuarant/views/authentication/auth_controller.dart';

import '../models/notification_model.dart';
import '../preference/app_preference.dart';
import '../views/menu/sales/sales_controller.dart';

class MainBinding extends Bindings{
@override
void dependencies() {
  Get.lazyPut<AppPreference>(()=> AppPreference(), fenix: true);
  Get.lazyPut<AuthController>(()=> AuthController(), fenix: true);
  Get.lazyPut<SalesController>(()=> SalesController(), fenix: true);
  Get.lazyPut<NotificationModel>(()=> NotificationModel(), fenix: true);
}
}