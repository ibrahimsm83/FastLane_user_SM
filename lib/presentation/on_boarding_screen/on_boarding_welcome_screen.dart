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
      title: "Welcome",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed ac pharetra sem. Donec consectetur libero nec urna ornare laoreet. Fusce id varius lectus.",
    ),
    OnboardData(
      title: "Celebrate",
      description:
          "Celebrate your wins and moments with us. Enjoy the experience through personalized interactions that bring joy to your screen.",
    ),
    OnboardData(
      title: "Join Now",
      description:
          "Be a part of our growing community. Start your journey with fun, freedom, and flair. Let's get started today!",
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
                            fontSize: 32,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          data.description,
                          style: getRegularStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 16,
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
  final String description;

  OnboardData({required this.title, required this.description});
}
