import 'dart:convert';
import 'dart:io';

import 'package:chinnaas_customer/base_controller.dart';
import 'package:chinnaas_customer/config/api_client.dart';
import 'package:chinnaas_customer/navigators/auth_navigator.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:chinnaas_customer/view/screens/profile/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

import '../../../../styles/colors.dart';

class SignInController extends BaseController {
  bool _googleSignInInitialized = false;
  AuthNavigator? navigator;
  TextEditingController phoneNumberController = TextEditingController();
 String? userType,otp;
 String? name, email, image;
  String? fcmToken;
  final FirebaseAuth auth = FirebaseAuth.instance;
  late Stream<String> _tokenStream;
  signInWithGoogle(context) async {
    // Trigger the authentication flow
    try {
      if (!_googleSignInInitialized) {
        await GoogleSignIn.instance.initialize();
        _googleSignInInitialized = true;
      }
      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      await FirebaseAuth.instance
          .signInWithCredential(credential)
          .then((value) {
             name = value.additionalUserInfo?.profile!["name"] ?? "";
             email = value.additionalUserInfo?.profile!["email"] ?? "";
             image = value.additionalUserInfo?.profile!["picture"] ?? "";

             socialLogin(context, "google");

        // Get.offAll(
        //     () => GetLocation(),arguments: {"from": "auth",},
        //     transition: Transition.rightToLeft);
      });
    } catch (e) {
      print(e);
    }
  }


  fbLogin(context) async {
    // final result = await FacebookAuth.instance.login();
    final result = await FacebookAuth.instance.login(permissions:['email','public_profile']);
    switch (result.status) {
      case LoginStatus.success:
        // get the user data
        // final userData = await FacebookAuth.instance.getUserData();
        final userData = await FacebookAuth.instance.getUserData(fields:"email,name,picture.width(800).height(800)");
        name = userData["name"] ?? "";
        email = userData["email"] ?? "";
        // image = userData["picture"] ?? "";
        dynamic img = userData["picture"];
        dynamic img1 = img["data"];
        image = img1["url"].toString();
        socialLogin(context, "facebook");
        break;
      case LoginStatus.cancelled:
        print("login cancelled");
        break;
      case LoginStatus.failed:
        print(result.message);
        break;
      default:
        print("login failed");
    }


  }

  signOut() async {
    if (_googleSignInInitialized) {
      await GoogleSignIn.instance.disconnect();
    }
    await FirebaseAuth.instance.signOut().then((value) {});
  }

  void vaildatePhoneNumber(context){
    isLoading.value = true;
    var phoneNumber = phoneNumberController.text;
    if(phoneNumber == "" || phoneNumber.length < 10){
      isLoading.value = false;
      showSnackBar("enter_valid_phone_number".tr, context);
    }else{
      sendOTP(context);
      // appPreference.phoneNumber = phoneNumber;
      // navigator!.navigateScreen(AuthScreens.otpPage, "");
    }
  }

  void socialLogin(context, String type) async {
    http.Response response = await http.get(Uri.parse(image!));
    final bytes = response.bodyBytes;
    String imageByte = base64Encode(bytes);

    Map<String,String> params = {
      "username": name!,
      "email": email!,
      "user_profile_image": imageByte,
      "type": type,
      "devicekey": fcmToken!
    };

    print("socialLogin request: $params");

    http.post(ApiServices().socialLogin,
        body: jsonEncode(params)).then((value) {
        print("socialLogin response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          appPreference.accessToken = response["token"];
          // appPreference.phoneNumber = response["phonenumber"];
          // appPreference.userName = response["username"];
          // appPreference.email = response["email"];
          // appPreference.deliveryAddress = response["location"];
          if((response["username"] == null || response["username"].toString().isEmpty)){
            Get.to(() => ProfileScreen("login"),
                transition: Transition.rightToLeft);
          }else {
            appPreference.userName = response["username"];
            appPreference.email = response["emailid"];
            if(response["phonenumber"].toString().isEmpty){
              isLoading.value = false;
              Get.to(() => ProfileScreen("login"),
                  transition: Transition.rightToLeft);
            }else {
              appPreference.phoneNumber = response["phonenumber"];
              isLoading.value = false;
              if (response["location"].toString().isEmpty) {
                navigator!.navigateScreen(AuthScreens.getLoc, "");
              }
              else {
                appPreference.deliveryAddress = response["location"];
                navigator!.navigateScreen(AuthScreens.home, "");
              }
            }
          }
          // isLoading.value = false;
          // navigator!.navigateScreen(AuthScreens.otpPage, "");
        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
    });
  }

 void sendOTP(context) async {
    Map<String,String> params = {
      "dialcode": "+91",
      "mobileno": phoneNumberController.text
    };

    http.post(ApiServices().sendOTP,
     body: jsonEncode(params)).then((value) {
      if(value.statusCode == 200) {
        print("sendOTP response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          appPreference.accessToken = response["token"]?.toString();
          appPreference.userId = response["userid"]?.toString();
          userType = response["type"]?.toString();
          appPreference.phoneNumber = phoneNumberController.text;
          isLoading.value = false;
          otp = response["otp"]?.toString() ?? "";
          if(response["token"] != null && response["token"].toString().isNotEmpty) {
            getAdminStatus(context, "login");
          }else{
            navigator!.navigateScreen(AuthScreens.otpPage, otp ?? "");
          }

        }else {
          isLoading.value = false;
          showSnackBar(response["message"]!, context);
        }
      }else{
        showSnackBar(value.reasonPhrase!, context);
      }
    });
  }

  void getProfile(context){
    http.get(ApiServices().getProfile,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
        print("getProfile response ${value.body}");
        final response = jsonDecode(value.body);
        if (response["success"] == "true") {
          appPreference.userName = response["name"];
          appPreference.email = response["emailid"];
          appPreference.deliveryAddress = response["location"];
          isLoading.value = false;
          if(response["location_type"].toString().isEmpty)
            navigator!.navigateScreen(AuthScreens.getLoc, "");
          else
            navigator!.navigateScreen(AuthScreens.home, "");
        }else {
          if(response["message"] == "Invalid Token")
          showSnackBar("Session Expired", context);
          appPreference.removePreference();
          isLoading.value = false;
        }
    });
  }

  void getAdminStatus(context, String from){
    http.get(ApiServices().getAdminStatus,
        headers: {
          "token": appPreference.accessToken!
        }).then((value) {
      print("getAdminStatus response ${value.body}");
      final response = jsonDecode(value.body);
      if (response["success"] == "true") {
        if(response["open_status"] == "1") {
          if (from == "success") {
            isLoading.value = false;
          } else if (from == "profile") {
            Get.to(() => ProfileScreen("login"),
                transition: Transition.rightToLeft);
          } else if (from == "loc") {
            navigator!.navigateScreen(AuthScreens.getLoc, "");
          } else if (from == "getProfile") {
            getProfile(context);
          } else if(from == "login"){
            navigator!.navigateScreen(AuthScreens.otpPage, otp!);
          }
        }else{
          isLoading.value = false;
          Get.defaultDialog(
              title: "Admin is Closed",
              textConfirm: "OK",
              content: Container(
                padding: EdgeInsetsDirectional.all(20),
                child: Text("Please check after some times.")
              ),
              confirm: InkWell(
                onTap: () {
                  if(Platform.isIOS){
                    exit(0);
                  }else {
                    SystemNavigator.pop();
                  }
                },
                child: Container(
                    padding: EdgeInsetsDirectional.all(10),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10)),
                  child: Text("OK", style: TextStyle(color: Colors.white))
                ),
              ),
          );
        }
      }else {
        if(response["message"] == "Invalid Token")
          showSnackBar("Session Expired", context);
        appPreference.removePreference();
        isLoading.value = false;
      }
    });
  }

  void checkLogin(context){
    print("Auth: ${appPreference.accessToken}");
    print("FCM Token: ${appPreference.deviceID!}");
    if(appPreference.accessToken == null || appPreference.accessToken!.isEmpty){
      if(appPreference.deviceID!.isEmpty) {
        if (Platform.isIOS)
          requestIOSPermission("login");
        else
          getFCMToken("login");
      }else {
        isLoading.value = false;

      }
    }else{
      if(appPreference.userName!.isEmpty || appPreference.phoneNumber!.isEmpty){
        if(appPreference.deviceID!.isEmpty){
          if(Platform.isIOS)
            requestIOSPermission("profile");
          else
            getFCMToken("profile");
        }else{
          getAdminStatus(context, "profile");
        }
      } else if(appPreference.deliveryAddress!.isEmpty){
        if(appPreference.deviceID!.isEmpty){
          if(Platform.isIOS)
            requestIOSPermission("location");
          else
            getFCMToken("location");
        }else{
          getAdminStatus(context, "loc");
        }
      } else{
        if(appPreference.deviceID!.isEmpty){
          if(Platform.isIOS)
            requestIOSPermission("",context);
          else
            getFCMToken("",context);
        }else{
          getAdminStatus(context, "getProfile");
        }

      }
    }
  }

  requestIOSPermission(String from,[context])  {
    FirebaseMessaging.instance
        .requestPermission(
      announcement: true,
      carPlay: true,
      criticalAlert: true,
    ).then((value) {

      if(appPreference.deviceID==null || appPreference.deviceID==""){
        context == null ? getFCMToken(from) : getFCMToken(from,context);
      }else{
        getAdminStatus(context, from);
      }
    });
  }

  Future<void> getFCMToken(String from,[context]) async {
    FirebaseMessaging.instance.getToken().then(setToken);
    _tokenStream = FirebaseMessaging.instance.onTokenRefresh;
    _tokenStream.listen(setToken);
    if(from == "login"){
      // getAdminStatus(context, "login");
      isLoading.value = false;
    }else if(from == "profile"){
      getAdminStatus(context, "profile");
      // Get.to(() => ProfileScreen("login"),
      //     transition: Transition.rightToLeft);
    }else if(from == "location"){
      getAdminStatus(context, "loc");
      // navigator!.navigateScreen(AuthScreens.getLoc, "");
    }else{
      getAdminStatus(context, "getProfile");
      // getProfile(context);
    }
  }

  void setToken(String? token) {
    appPreference.deviceID = token;
    Get.printInfo(info: "DeviceId-->> ${token ?? ""}");
  }
}
