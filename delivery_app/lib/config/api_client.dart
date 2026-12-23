import 'package:http/http.dart' as http;

import '../constants.dart';


class ApiServices{
  final apiClient = http.Client();

  final loginDriver = Uri.parse("${URL}driverlogin");
  final getOrder = Uri.parse("${URL}driverorders");
  final updateOrders = Uri.parse("${URL}update_order");

  //Profile
  final getProfile = Uri.parse("${URL}driverprofile");
  final updateProfile = Uri.parse("${URL}updateprofile");
  final orderDetails = Uri.parse("${URL}order_details");

  //Report
  final reportDownload = Uri.parse("${URL}driverreport");
}