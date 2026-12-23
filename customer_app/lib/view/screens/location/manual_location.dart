import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManualLocaion extends StatelessWidget {
  const ManualLocaion({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Search Location"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Enter Delivery Area",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Type your street, neighborhood, or city to browse nearby restaurants.",
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              const TextField(
                cursorColor: AppColors.primaryColor,
                decoration: InputDecoration(
                  hintText: "Find location...",
                  prefixIcon: Icon(Icons.search_rounded,
                      color: AppColors.primaryColor),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Get.offAll(() => MainScreen(),
                      transition: Transition.rightToLeft),
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
