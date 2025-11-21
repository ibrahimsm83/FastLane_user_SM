import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // hide keyboard
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),
              // Top Image with curved bottom
              Image.asset(
                ImageAssets.kOnboardingImage1,
                fit: BoxFit.contain,
              ),
              // Text section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 23.0),
                child: Column(
                  children: [
                    Text(
                      "Welcome to Fast Lane Partners",
                      // AppStrings.kLoremIpsumDolorSitAmetConsectetur,
                      style: getsemiboldStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 20,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Grow Your Reach. Elevate the Experience.",
                      // AppStrings.kLoremIpsumDolorSitAmetConsectetur,
                      style: getRegularStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Whether you run a nightclub, host concerts, or organize private events Fast Lane helps you manage access, sell tickets, and connect with high-value guests, all in one platform.",
                      //AppStrings.kLoremIpsumDolorSitAmetConsecteturDesc,
                      style: getsemiboldStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),

              // Get Started Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: CustomButton(text: "Let’s Get Started", onTap: () {
                  Get.offNamed(AppRoutes.kOnboardingWelcomeScreen);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
