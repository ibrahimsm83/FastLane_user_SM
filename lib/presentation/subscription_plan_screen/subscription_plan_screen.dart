import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/subscription_plan_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubscriptionPlanScreen extends StatelessWidget {
  final controller = Get.put(SubscriptionPlanController());

  SubscriptionPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.kHintTextColor,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title: Text(
          "subscription plan",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
          children: [
            _buildPlanTile(
              context,
              label: 'Monthly',
              price: '\$9.99',
              selected: controller.selectedPlan.value == 'Monthly',
              onTap: () => controller.selectPlan('Monthly'),
            ),
            const SizedBox(height: 16),
            _buildPlanTile(
              context,
              label: 'Yearly',
              price: '\$59.99',
              subtitle: '\$4.99 / Month',
              selected: controller.selectedPlan.value == 'Yearly',
              onTap: () => controller.selectPlan('Yearly'),
            ),
          ],
        )),
      ),
    );
  }

  Widget _buildPlanTile(
      BuildContext context, {
        required String label,
        required String price,
        String? subtitle,
        required bool selected,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF1B1E14),
          borderRadius: BorderRadius.circular(8),
          border: selected
              ? Border.all(color: const Color(0xFFE6C64B), width: 1.5)
              : Border.all(color: Colors.transparent),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: getmediumStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            Column(
              children: [
                Text(
                  price,
                  style: getsemiboldStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
                if (subtitle != null)
                  const SizedBox(height: 4),
                if (subtitle != null)
                  Text(
                    subtitle,
                    style: getRegularStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
