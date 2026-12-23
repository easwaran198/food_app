import 'package:chinnaas_customer/bindings/home_binding.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/location/address/address_controller.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_locatoion.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressScreen extends StatelessWidget {
  AddressScreen({Key? key}) : super(key: key);

  final controller = Get.find<AddressController>();

  IconData _iconForType(String? type) {
    switch (type?.toLowerCase()) {
      case 'office':
      case 'work':
        return Icons.work_outline_rounded;
      case 'home':
        return Icons.home_outlined;
      default:
        return Icons.location_on_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    controller.getLocations(context);
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        title: const Text("Manage Addresses"),
      ),
      body: Obx(
        () => controller.locationModel.value.success == null
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 4, bottom: 12),
                      child: Text(
                        "SAVED ADDRESSES",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    if ((controller.locationModel.value.locations ?? [])
                        .isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: const Column(
                          children: [
                            Icon(Icons.location_off_outlined,
                                size: 40, color: AppColors.textSecondary),
                            SizedBox(height: 10),
                            Text(
                              "No saved addresses yet",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Add your home or work address for faster checkout.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:
                            controller.locationModel.value.locations!.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (BuildContext context, int index) {
                          final loc =
                              controller.locationModel.value.locations![index];
                          final type = loc.locationType ?? "other";
                          final title = type.isNotEmpty
                              ? "${type[0].toUpperCase()}${type.substring(1)}"
                              : "Address";
                          final isDefault =
                              controller.appPreference.deliveryAddress !=
                                      null &&
                                  controller.appPreference.deliveryAddress ==
                                      loc.locationType;
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isDefault
                                    ? AppColors.successColor
                                    : AppColors.borderColor,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              leading: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.accentColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _iconForType(type),
                                  color: AppColors.primaryColor,
                                ),
                              ),
                              title: Row(
                                children: [
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  if (isDefault) ...[
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.successColor
                                            .withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        "Default",
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.successColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  loc.location ?? "",
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: AppColors.textSecondary,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                              trailing: isDefault
                                  ? const Icon(Icons.check_circle_rounded,
                                      color: AppColors.successColor)
                                  : null,
                            ),
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: AppColors.primaryColor, width: 1.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Get.to(
                          () => GetLocation(),
                          arguments: {"from": "home"},
                          transition: Transition.rightToLeft,
                          binding: HomeBinding(),
                        ),
                        icon: const Icon(Icons.add_location_alt_outlined,
                            color: AppColors.primaryColor),
                        label: const Text(
                          "Add New Address",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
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
}
