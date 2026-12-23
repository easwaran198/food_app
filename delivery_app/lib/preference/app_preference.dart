import 'package:chinnaas_deliveryboy/preference/preference_helper.dart';
import 'package:get_storage/get_storage.dart';

class AppPreference extends PreferenceHelper {
  var pref = GetStorage("chinnaasSharedPref");

  void removePreference() {
    pref.erase();
  }

  @override
  String? get accessToken => pref.read("accessToken");
  @override
  set accessToken(String? value) {
    pref.write("accessToken", value);
  }

  @override
  String? get phoneNumber => pref.read("phoneNumber") ?? "";
  @override
  set phoneNumber(String? value) {
    pref.write("phoneNumber", value);
  }

  @override
  String? get userId => pref.read("userId") ?? "";
  @override
  set userId(String? value) {
    pref.write("userId", value);
  }

  @override
  String? get currentLocation => pref.read("currentLocation") ?? "";
  @override
  set currentLocation(String? value) {
    pref.write("currentLocation", value);
  }

  @override
  String? get deviceID => pref.read("deviceID") ?? "";
  @override
  set deviceID(String? value) {
    pref.write("deviceID", value);
  }
}
