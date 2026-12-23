import 'package:get_storage/get_storage.dart';
import 'package:restuarant/preference/preference_helper.dart';

class AppPreference extends PreferenceHelper {
  var pref = GetStorage("chinnaasRestuarantPref");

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
  String? get password => pref.read("password") ?? "";
  @override
  set password(String? _password) {
    pref.write("password", _password);
  }

  @override
  String? get name => pref.read("name") ?? "";
  @override
  set name(String? _name) {
    pref.write("name", _name);
  }

  @override
  String? get userName => pref.read("userName") ?? "";
  @override
  set userName(String? _userName) {
    pref.write("userName", _userName);
  }

  @override
  String? get location => pref.read("location") ?? "";
  @override
  set location(String? _location) {
    pref.write("location", _location);
  }

  @override
  String? get gst => pref.read("gst") ?? "";
  @override
  set gst(String? _gst) {
    pref.write("gst", _gst);
  }

  @override
  String? get email => pref.read("email") ?? "";
  @override
  set email(String? _email) {
    pref.write("email", _email);
  }

  @override
  String? get deviceID => pref.read("deviceID") ?? "";
  @override
  set deviceID(String? _deviceID) {
    pref.write("deviceID", _deviceID);
  }

  @override
  String? get packageChargeValue => pref.read("packageChargeValue") ?? "";
  @override
  set packageChargeValue(String? _packageChargeValue) {
    pref.write("packageChargeValue", _packageChargeValue);
  }

  @override
  String? get eligibleOrderValue => pref.read("eligibleOrderValue") ?? "";
  @override
  set eligibleOrderValue(String? _eligibleOrderValue) {
    pref.write("eligibleOrderValue", _eligibleOrderValue);
  }

  @override
  bool? get packageCharge => pref.read("packageCharge") ?? false;
  @override
  set packageCharge(bool? _packageCharge) {
    pref.write("packageCharge", _packageCharge);
  }

  @override
  bool? get storeStatus => pref.read("storeStatus") ?? false;
  @override
  set storeStatus(bool? _storeStatus) {
    pref.write("storeStatus", _storeStatus);
  }

}