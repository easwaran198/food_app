import 'package:restuarant/base_controller.dart';
import 'package:restuarant/config/api_client.dart';
import 'package:restuarant/constants.dart';
import 'package:restuarant/navigators/home_navigator.dart';


class HomeController extends BaseController{

  HomeNavigator? navigator;

  @override
  void onReady() {
    authToken = appPreference.accessToken;
    super.onReady();
  }



}