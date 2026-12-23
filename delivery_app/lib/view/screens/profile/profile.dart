import 'package:chinnaas_deliveryboy/bindings/initial_binding.dart';
import 'package:chinnaas_deliveryboy/demo_data.dart';
import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/view/authentication/auth.dart';
import 'package:chinnaas_deliveryboy/view/screens/profile/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final controller = Get.find<ProfileController>();

  @override
  void initState() {
    super.initState();
    controller.isLoading.value = true;
    controller.getProfile(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Driver Profile"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/image/logo.png",
                          width: 96,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Delivery Partner",
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                controller.appPreference.currentLocation ??
                                    "Active Zone",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: const Text(
                            "Online Duty Status",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            controller.onlineStatus.value
                                ? "Receiving new delivery requests"
                                : "You are currently offline",
                            style: const TextStyle(fontSize: 12),
                          ),
                          value: controller.onlineStatus.value,
                          activeThumbColor: AppColors.primaryColor,
                          onChanged: (value) {
                            controller.onlineStatus.value = value;
                            controller.updateProfile(context);
                          },
                        ),
                        const Divider(height: 1, color: AppColors.borderColor),
                        SwitchListTile(
                          title: const Text(
                            "Push Notifications",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: const Text(
                            "Alerts for new order assignments",
                            style: TextStyle(fontSize: 12),
                          ),
                          value: controller.notificationStatus.value,
                          activeThumbColor: AppColors.primaryColor,
                          onChanged: (value) {
                            controller.notificationStatus.value = value;
                            controller.updateProfile(context);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: ListTile(
                      onTap: () {
                        DeliveryDemoData.isDemoMode = false;
                        controller.appPreference.removePreference();
                        Get.offAll(
                          () => const Auth(),
                          transition: Transition.rightToLeft,
                          binding: InititalBinding(),
                        );
                      },
                      leading: const Icon(
                        Icons.logout_rounded,
                        color: AppColors.errorColor,
                      ),
                      title: const Text(
                        "Log Out",
                        style: TextStyle(
                          color: AppColors.errorColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
