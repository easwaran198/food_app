import 'package:chinnaas_customer/navigators/home_navigator.dart';
import 'package:chinnaas_customer/styles/colors.dart';
import 'package:chinnaas_customer/view/screens/location/get_location/get_location_controller.dart';
import 'package:chinnaas_customer/view/screens/mainscreen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';

class GetLocation extends StatefulWidget {
  const GetLocation({Key? key}) : super(key: key);

  @override
  GetLocationState createState() => GetLocationState();
}

class GetLocationState extends State<GetLocation> implements HomeNavigator {
  final passingParams = Get.arguments;
  String? from;

  final controller = Get.put(GetLocationController());
  bool isUserTapped = false;

  @override
  void initState() {
    controller.navigator = this;
    from = passingParams?["from"];
    if (from == "auth") {
      controller.isDeliveryAddress.value = true;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.locateLat == null) {
        controller.getLocation();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      appBar: AppBar(
        automaticallyImplyLeading: from != "auth",
        title: const Text("Set Delivery Location"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: TextField(
                autofocus: false,
                controller: controller.locationController,
                cursorColor: AppColors.primaryColor,
                onChanged: (value) {
                  isUserTapped = false;
                  controller.searchPlaces(value);
                },
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.textSecondary,
                  ),
                  suffixIcon: controller.locationController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () {
                            controller.locationController.clear();
                            controller.locationList.clear();
                          },
                        )
                      : null,
                  hintText: "Search area, street, or landmark...",
                  fillColor: AppColors.backgroundColorLight,
                  filled: true,
                ),
              ),
            ),
            Obx(
              () => controller.locationList.isNotEmpty
                  ? Container(
                      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      constraints: const BoxConstraints(maxHeight: 200),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.borderColor),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: controller.locationList.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (BuildContext context, int index) {
                          final item = controller.locationList[index];
                          return ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(
                              Icons.location_on_outlined,
                              color: AppColors.primaryColor,
                              size: 20,
                            ),
                            title: Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13.5,
                              ),
                            ),
                            onTap: () {
                              isUserTapped = true;
                              controller.selectPrediction(item);
                            },
                          );
                        },
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Obx(
                    () => FlutterMap(
                      mapController: controller.mapController,
                      options: MapOptions(
                        initialCenter: controller.mapCenter.value,
                        initialZoom: 15.0,
                        onTap: (_, latLng) => controller.onMapTapped(latLng),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.chinnaas.customer',
                        ),
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: controller.mapCenter.value,
                              width: 48,
                              height: 48,
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: AppColors.primaryColor,
                                size: 42,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Text(
                        "Tap anywhere on map to pin location",
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 16,
                    bottom: 16,
                    child: Obx(
                      () => ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.primaryColor,
                          elevation: 4,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        onPressed: controller.isLocating.value
                            ? null
                            : () => controller.getLocation(context),
                        icon: controller.isLocating.value
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primaryColor,
                                ),
                              )
                            : const Icon(Icons.my_location_rounded, size: 18),
                        label: Text(
                          controller.isLocating.value
                              ? "Locating..."
                              : "Use Current Location",
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Selected Address",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.currentLocationController,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.place_rounded,
                          color: AppColors.primaryColor),
                      hintText: "Tap map, search, or use current location",
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    "Save Address As",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (BuildContext context, int index) {
                        return Obx(() {
                          final selected = controller.isPlaceSelect[index];
                          return ChoiceChip(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: selected
                                    ? AppColors.primaryColor
                                    : AppColors.borderColor,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            selectedColor: AppColors.primaryColor,
                            backgroundColor: AppColors.backgroundColorLight,
                            label: Text(controller.place[index]),
                            selected: selected,
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                            onSelected: (_) {
                              final ind = controller.isPlaceSelect.indexOf(true);
                              if (ind != -1 && ind != index) {
                                controller.isPlaceSelect[ind] = false;
                              }
                              controller.isPlaceSelect[index] = !selected;
                              controller.isPlaceSelect.refresh();
                            },
                          );
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => Material(
                      color: Colors.transparent,
                      child: CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        activeColor: AppColors.primaryColor,
                        title: const Text(
                          "Set as default delivery address",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        value: controller.isDeliveryAddress.value,
                        onChanged: (newValue) {
                          controller.isDeliveryAddress.value =
                              newValue ?? false;
                        },
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: controller.isSaving.value
                            ? null
                            : () => controller.saveLocation(context, from),
                        child: controller.isSaving.value
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                "Save Location",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.w600),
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
    );
  }

  @override
  navigateScreen(Screens screen, String param) {
    if (screen == Screens.home) {
      Get.offAll(() => MainScreen(), transition: Transition.rightToLeft);
    }
  }
}
