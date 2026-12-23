import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:restuarant/styles/colors.dart';
import 'package:restuarant/views/menu/sales/sales_controller.dart';

class Payment extends StatelessWidget {
  Payment({super.key});

  final controller = Get.find<SalesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment History"),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppColors.borderColor),
        ),
      ),
      body: Obx(
        () => controller.paymentLists.value.success == null
            ? const Center(child: CircularProgressIndicator())
            : (controller.paymentLists.value.success == "false" &&
                        controller.paymentLists.value.error == "true") ||
                    (controller.paymentLists.value.payments ?? []).isEmpty
                ? const Center(
                    child: Text(
                      "No Payments yet",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.paymentLists.value.payments!.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final p = controller.paymentLists.value.payments![index];
                      final isSettled = (p.orderStatus ?? "")
                          .toLowerCase()
                          .contains("settled");
                      final amountStr = (p.amount ?? "").isEmpty
                          ? "₹0.00"
                          : "₹${double.tryParse(p.amount!)?.toStringAsFixed(2) ?? p.amount!}";

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: isSettled
                                    ? AppColors.successSoft
                                    : AppColors.warningSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                isSettled
                                    ? Icons.check_circle_rounded
                                    : Icons.schedule_rounded,
                                color: isSettled
                                    ? AppColors.successColor
                                    : AppColors.warningColor,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "#${p.orderNo ?? ''}",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    p.orderDate ?? "",
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  amountStr,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSettled
                                        ? AppColors.successSoft
                                        : AppColors.warningSoft,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    p.orderStatus ?? "",
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isSettled
                                          ? AppColors.successColor
                                          : AppColors.warningColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
