import 'package:chinnaas_deliveryboy/model/order_details_model.dart';
import 'package:chinnaas_deliveryboy/styles/colors.dart';
import 'package:chinnaas_deliveryboy/view/screens/home/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderDetails extends StatefulWidget {
  final String? orderStatus;
  const OrderDetails({super.key, this.orderStatus});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  final controller = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();
    controller.getOrderDetails(widget.orderStatus);
  }

  Future<void> _openMapMarker({
    required double lat,
    required double lng,
    required String title,
  }) async {
    final location = Location.coords(lat, lng, title: title);
    try {
      await MapLauncher.marker(location).show(map: MapApp.google);
    } catch (_) {
      try {
        await MapLauncher.marker(location).show();
      } catch (_) {
        final Uri fallbackUri = Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
        );
        await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
      }
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Order Details"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(() {
        final details = controller.orderDetailsModel.value;
        if (details.success == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (details.success == "false") {
          return const Center(child: Text("No Data"));
        }

        final status = details.orderStatus ?? "";
        final isDelivered = status == "Delivered";

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "#${details.orderNo ?? ''}",
                                  style: const TextStyle(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Text(
                                "₹${details.orderAmount ?? '0'}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                status,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              if ((details.paymentMode ?? "").isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.infoSoft,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    details.paymentMode!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.infoColor,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${details.orderDate ?? ''} • ${details.orderedDuration ?? ''}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          if (status == "Picked Up" ||
                              status == "Driver Accepted") ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.warningSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.verified_user_rounded,
                                    size: 18,
                                    color: AppColors.warningColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Delivery OTP: ${details.otp ?? ''}",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.warningColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColors.primarySoft,
                            child: const Icon(
                              Icons.person_rounded,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Customer",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  details.customerName ?? "",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!isDelivered)
                            ElevatedButton.icon(
                              onPressed: () {
                                final rawPhone =
                                    details.customerContactno ?? "";
                                if (rawPhone.isEmpty) return;
                                _makePhoneCall(
                                  rawPhone.contains("+91")
                                      ? rawPhone
                                      : "+91$rawPhone",
                                );
                              },
                              icon: const Icon(Icons.phone_rounded, size: 18),
                              label: const Text("Call"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.infoColor,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(0, 40),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Route Addresses",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _AddressRow(
                            label: "Pickup Address",
                            address: details.pickupAddress?.address ?? "",
                            dotColor: AppColors.warningColor,
                            onMapTap: () {
                              final latVal = double.tryParse(
                                details.pickupAddress?.lat ?? "",
                              );
                              final lngVal = double.tryParse(
                                details.pickupAddress?.long ?? "",
                              );
                              if (latVal == null || lngVal == null) return;
                              _openMapMarker(
                                lat: latVal,
                                lng: lngVal,
                                title: details.pickupAddress?.address ??
                                    "Pickup Location",
                              );
                            },
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1, color: AppColors.borderColor),
                          ),
                          _AddressRow(
                            label: "Delivery Address",
                            address: details.deliveryAddress?.address ?? "",
                            dotColor: AppColors.successColor,
                            onMapTap: () {
                              final latVal = double.tryParse(
                                details.deliveryAddress?.lat ?? "",
                              );
                              final lngVal = double.tryParse(
                                details.deliveryAddress?.long ?? "",
                              );
                              if (latVal == null || lngVal == null) return;
                              _openMapMarker(
                                lat: latVal,
                                lng: lngVal,
                                title: details.deliveryAddress?.address ??
                                    "Delivery Location",
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Order Items",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          for (Items item in details.items ?? [])
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "${item.itemName ?? ''} × ${item.itemQty ?? '1'}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "₹${item.totalPrice ?? '0'}",
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  for (Addon addOn in item.addon ?? [])
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Text(
                                        "+ ${addOn.addon ?? ''} × ${addOn.addonQty ?? '1'}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!isDelivered)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: AppColors.borderColor),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: AppColors.successColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      if (status == "Assigned to Driver") {
                        controller.updateOrders(
                          context,
                          details.orderId!,
                          "Driver Accepted",
                          "new",
                        );
                      } else if (status == "Driver Accepted") {
                        controller.updateOrders(
                          context,
                          details.orderId!,
                          "Picked Up",
                          "active",
                        );
                      } else if (status == "Picked Up") {
                        controller.updateOrders(
                          context,
                          details.orderId!,
                          "Delivered",
                          "pickup",
                        );
                      }
                      Get.back();
                    },
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: Text(
                      status == "Assigned to Driver"
                          ? "Accept Order"
                          : status == "Driver Accepted"
                              ? "Confirm Pick-Up"
                              : "Mark as Delivered",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}

class _AddressRow extends StatelessWidget {
  final String label;
  final String address;
  final Color dotColor;
  final VoidCallback onMapTap;

  const _AddressRow({
    required this.label,
    required this.address,
    required this.dotColor,
    required this.onMapTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                address,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: "Open in Maps",
          onPressed: onMapTap,
          icon: const Icon(
            Icons.directions_rounded,
            color: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }
}
