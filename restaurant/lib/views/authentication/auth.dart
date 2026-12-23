import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/navigators/auth_navigator.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/homescreen/home.dart';

import 'auth_controller.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  AuthScreenState createState() => AuthScreenState();
}

class AuthScreenState extends State<Auth> implements AuthNavigator {
  final controller = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    controller.navigator = this;
    controller.isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 400)).then((value) {
      if (!mounted) return;
      controller.loginCheck(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Image.asset(
                    "assets/image/logo.png",
                    height: 88,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Restaurant Partner",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 24,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Sign in to manage your menu, orders, and sales",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        "Username",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        autofocus: false,
                        cursorColor: AppColors.primaryColor,
                        controller: controller.userNameController,
                        keyboardType: TextInputType.text,
                        textInputAction: TextInputAction.next,
                        enableSuggestions: false,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.account_circle_outlined,
                            color: AppColors.textSecondary,
                          ),
                          hintText: "Enter username",
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        "Password",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => TextFormField(
                          autofocus: false,
                          cursorColor: AppColors.primaryColor,
                          obscureText: !controller.isVisible.value,
                          controller: controller.passwordController,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.lock_outline_rounded,
                              color: AppColors.textSecondary,
                            ),
                            hintText: "Enter password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.isVisible.value
                                    ? Icons.visibility_rounded
                                    : Icons.visibility_off_rounded,
                                color: AppColors.textSecondary,
                              ),
                              onPressed: () {
                                controller.isVisible.toggle();
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Obx(
                        () => ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: controller.isLoading.value
                              ? null
                              : () => controller.checkNetwork(
                                    context,
                                    controller.vaildateInputs,
                                  ),
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  "Sign In",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void navigateScreen(AuthScreens screen, String param) {
    if (screen == AuthScreens.home) {
      Get.offAll(
        () => Home(),
        transition: Transition.rightToLeft,
      );
    }
  }
}
