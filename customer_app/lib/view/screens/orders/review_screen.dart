import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

import '../../../styles/colors.dart';
import 'order_controller.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({Key? key}) : super(key: key);

  @override
  _ReviewScreenState createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final controller = Get.find<OrderController>();
  dynamic passingParams;

  @override
  void initState() {
    passingParams = Get.arguments;
    controller.restName = passingParams!["restName"];
    controller.driverName = passingParams!["driverName"];
    controller.isReviewed = passingParams!["isReviewed"];
    controller.orderID = passingParams["orderID"];
    controller.shopId = passingParams["shopID"];
    controller.from = passingParams["from"];
    if (controller.isReviewed == "true") {
      controller.restRating = passingParams!["starRating"];
      controller.driverRating = passingParams!["driverReview"];
      controller.commentController.text = passingParams!["ratingComment"];
    } else {
      controller.restRating = "0";
      controller.driverRating = "0";
      controller.commentController.text = "";
    }
    super.initState();
  }

  Widget _ratingCard({
    required String title,
    required String subtitle,
    required double initialRating,
    required ValueChanged<double> onUpdate,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Center(
            child: RatingBar.builder(
              initialRating: initialRating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              unratedColor: AppColors.accentColor,
              itemPadding: const EdgeInsets.symmetric(horizontal: 5.0),
              itemBuilder: (context, _) => const Icon(
                Icons.star_rounded,
                color: AppColors.secondaryColor,
              ),
              onRatingUpdate: onUpdate,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColorLight,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text("Rate Your Order"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ratingCard(
              title: "Restaurant: ${controller.restName}",
              subtitle: "How was the food quality & packaging?",
              initialRating: double.tryParse(controller.restRating) ?? 0,
              onUpdate: (rating) {
                controller.restRating = rating.toString();
              },
            ),
            const SizedBox(height: 14),
            _ratingCard(
              title: controller.driverName.isEmpty
                  ? "Delivery Partner"
                  : "Delivery Partner: ${controller.driverName}",
              subtitle: "How was your delivery experience?",
              initialRating: double.tryParse(controller.driverRating) ?? 0,
              onUpdate: (rating) {
                controller.driverRating = rating.toString();
              },
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Additional Feedback",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    autofocus: false,
                    controller: controller.commentController,
                    textInputAction: TextInputAction.done,
                    maxLines: null,
                    minLines: 4,
                    keyboardType: TextInputType.multiline,
                    decoration: const InputDecoration(
                      hintText: "Share what you liked or what could be better...",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (controller.isReviewed != "true")
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => controller.addReview(context),
                  child: const Text(
                    "Submit Review",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
