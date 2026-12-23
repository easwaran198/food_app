import 'package:chinnaas_customer/bindings/home_binding.dart';
import 'package:chinnaas_customer/navigators/auth_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/auth/opt_page/otp_page_controller.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PinCodeVerification extends StatefulWidget {
  const PinCodeVerification({Key? key}) : super(key: key);

  @override
  PinCodeVerificationState createState() => PinCodeVerificationState();
}

class PinCodeVerificationState extends State<PinCodeVerification>
    implements AuthNavigator {
  final controller = Get.find<OtpPageController>();

  late final PinInputController _pinInputController;

  @override
  void initState() {
    controller.navigator = this;
    controller.passingParams = Get.arguments;
    final passedOtp = (controller.passingParams?["otp"] ?? "").toString();
    controller.pinCoderController.text = passedOtp;
    _pinInputController = PinInputController(text: passedOtp);
    super.initState();
  }

  @override
  void dispose() {
    _pinInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("OTP Verification"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.accentColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.sms_outlined,
                  size: 36,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                "Verify Your Mobile Number",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Enter the 4-digit verification code sent to +91 ${controller.appPreference.phoneNumber}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),
              MaterialPinField(
                length: 4,
                pinController: _pinInputController,
                keyboardType: const TextInputType.numberWithOptions(
                    signed: true, decimal: true),
                textInputAction: TextInputAction.done,
                theme: MaterialPinTheme(
                  shape: MaterialPinShape.outlined,
                  borderRadius: BorderRadius.circular(12),
                  cellSize: const Size(54, 56),
                  fillColor: AppColors.backgroundColorLight,
                  focusedBorderColor: AppColors.primaryColor,
                  borderColor: AppColors.borderColor,
                ),
                onChanged: (value) {
                  controller.pinCoderController.text = value;
                },
              ),
              const SizedBox(height: 28),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.checkNetwork(
                            context, controller.vaildatePinCode),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.white,
                            ),
                          )
                        : const Text(
                            "Verify & Continue",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  navigateScreen(AuthScreens screen, String param) {
    if (screen == AuthScreens.getLoc) {
      Get.offAll(
        () => GetLocation(),
        arguments: {"from": "auth"},
        transition: Transition.rightToLeft,
        binding: HomeBinding(),
      );
    } else if (screen == AuthScreens.home) {
      Get.offAll(
        () => MainScreen(),
        transition: Transition.rightToLeft,
        binding: HomeBinding(),
      );
    }
  }
}
