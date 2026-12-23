import 'package:chinnaas_customer/view/screens/auth/auth_page/sign_in_controller.dart';
import 'package:chinnaas_customer/view/screens/auth/opt_page/otp_page_controller.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_location_controller.dart';
import 'package:get/get.dart';

import '../preference/app_preference.dart';
import '../view/screens/profile/profile_controller.dart';

class MainBinding extends Bindings{
@override
void dependencies() {
  Get.lazyPut<AppPreference>(()=> AppPreference(), fenix: true);
  Get.lazyPut<SignInController>(()=> SignInController(), fenix: true);
  Get.lazyPut<OtpPageController>(()=> OtpPageController(), fenix: true);
  Get.lazyPut<ProfileController>(()=> ProfileController(), fenix: true);
  // Get.lazyPut<GetLocationController>(()=> GetLocationController(), fenix: true);
}
}