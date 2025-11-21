import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingWelcomeScreen extends StatefulWidget {
  const OnBoardingWelcomeScreen({super.key});

  @override
  State<OnBoardingWelcomeScreen> createState() =>
      _OnBoardingWelcomeScreenState();
}

class _OnBoardingWelcomeScreenState extends State<OnBoardingWelcomeScreen> {
  final PageController _pageController = PageController();

  final List<OnboardData> pages = [
    OnboardData(
      title: "Streamline Entry & Control",
      subtitle: "Seamless Entry. Zero Chaos.",
      description:
          "Take control of your lines and entrances. Fast Lane gives verified guests direct access through private lanes, keeping crowds organized and your brand experience flawless.",
    ),
    OnboardData(
      title: "Earn More. Do Less.",
      subtitle: "Monetize Every Moment",
      description:
          "Earn from Fast Lane passes and digital ticketing with automated payouts. Whether it’s a table reservation, concert ticket, or club entry we handle the transactions, you enjoy the profits.",
    ),
    OnboardData(
      title: "Elevate the Experience",
      subtitle: "Partner with Purpose",
      description:
          "Fast Lane is building a new standard for nightlife connecting venues, artists, and fans through technology. Be part of the network shaping the future of how people experience the night.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top image (non-scrollable)
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.50,
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset(
                  ImageAssets.kOnboardingImage2,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 100, // adjust this for the size of the shadow
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black,
                          // change this to Colors.black87 for a darker effect
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Title, description, dot (scrollable)
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: pages.length,
              itemBuilder: (_, index) {
                final data = pages[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          data.title,
                          style: getboldStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 24,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          data.subtitle,
                          style: getboldStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          data.description,
                          style: getRegularStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SmoothPageIndicator(
            controller: _pageController,
            count: pages.length,
            effect: ExpandingDotsEffect(
              dotColor: Colors.white54,
              activeDotColor: ColorManager.primaryDark,
              dotHeight: 6,
              dotWidth: 14,
            ),
          ),
          const SizedBox(height: 50),
          // Next button (fixed)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21),
            child: CustomButton(
              text: AppStrings.kNext,
              onTap: () {
                final index = _pageController.page?.round() ?? 0;
                if (index == pages.length - 1) {
                  Get.offNamed(AppRoutes.kLogin);
                  // Navigate to next screen
                } else {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                }
                //
              },
            ),
          ),
          SizedBox(height: AppSize.sizeHeight(context) * 0.12),
        ],
      ),
    );
  }
}

class OnboardData {
  final String title;
  final String subtitle;
  final String description;

  OnboardData({required this.title,required this.subtitle, required this.description});
}
