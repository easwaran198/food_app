import 'package:chinnaas_customer/preference/preference_helper.dart';
import 'package:get_storage/get_storage.dart';

class AppPreference extends PreferenceHelper {
  var pref = GetStorage("chinnaasSharedPref");

  removePreference() {
    pref.erase();
  }

  @override
  String? get accessToken => pref.read("accessToken");
  @override
  set accessToken(String? _accessToken) {
    pref.write("accessToken", _accessToken);
  }

  @override
  String? get phoneNumber => pref.read("phoneNumber") ?? "";
  @override
  set phoneNumber(String? _phoneNumber) {
    pref.write("phoneNumber", _phoneNumber);
  }

  @override
  String? get userId => pref.read("userId") ?? "";
  @override
  set userId(String? _userId) {
    pref.write("userId", _userId);
  }

  @override
  String? get preferredLocation => pref.read("preferredLocation") ?? "";
  @override
  set preferredLocation(String? preferredLocation) {
    pref.write("preferredLocation", preferredLocation);
  }

  @override
  String? get preferredLat => pref.read("preferredLat") ?? "";
  @override
  set preferredLat(String? preferredLat) {
    pref.write("preferredLat", preferredLat);
  }

  @override
  String? get preferredLng => pref.read("preferredLng") ?? "";
  @override
  set preferredLng(String? preferredLng) {
    pref.write("preferredLng", preferredLng);
  }

  @override
  bool? get isCartAdded => pref.read("isCartAdded") ?? false;
  @override
  set isCartAdded(bool? isCartAdded) {
    pref.write("isCartAdded", isCartAdded);
  }

  @override
  String? get userName => pref.read("userName") ?? "";
  @override
  set userName(String? userName) {
    pref.write("userName", userName);
  }

  @override
  String? get email => pref.read("email") ?? "";
  @override
  set email(String? email) {
    pref.write("email", email);
  }

  @override
  String? get deliveryAddress => pref.read("deliveryAddress") ?? "";
  @override
  set deliveryAddress(String? deliveryAddress) {
    pref.write("deliveryAddress", deliveryAddress);
  }

  @override
  String? get deviceID => pref.read("deviceID") ?? "";
  @override
  set deviceID(String? _deviceID) {
    pref.write("deviceID", _deviceID);
  }

}