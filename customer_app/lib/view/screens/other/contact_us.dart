import 'package:chinnaas_customer/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'otherController.dart';

class ContactUs extends StatelessWidget {
  ContactUs({Key? key}) : super(key: key);

  final controller = Get.find<OtherControllers>();

  Widget _contactTile({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Contact Us"),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _contactTile(
                    icon: Icons.phone_outlined,
                    iconColor: AppColors.primaryColor,
                    label: "Customer Support Phone",
                    value: controller.phoneNo ?? "",
                  ),
                  const SizedBox(height: 12),
                  _contactTile(
                    icon: Icons.email_outlined,
                    iconColor: Colors.blue,
                    label: "Support Email",
                    value: controller.email ?? "",
                  ),
                  const SizedBox(height: 12),
                  _contactTile(
                    icon: Icons.info_outline_rounded,
                    iconColor: AppColors.successColor,
                    label: "About",
                    value: controller.about ?? "",
                  ),
                ],
              ),
      ),
    );
  }
}
