import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controller/splash_controller.dart';
import '../../export_fastilne_user.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final splashController = Get.find<SplashController>();
  Timer? _timer;

  _startDelay() {
    _timer = Timer(Duration(seconds: 2), _goNext);
  }

  void _goNext() async {
    bool isLoggedIn = await splashController.isUserLoggedIn();
    if (isLoggedIn && splashController.userInfo.value != null) {
      Get.offAllNamed(AppRoutes.kDashboardScreen);
    } else {
      Get.offNamed(AppRoutes.kOnboardingScreen); // login/signup screen
    }
  }

  void _loadAndNavigate() async {
    await splashController.fetchAppInfo(context); // ⬅️ API Call
    _startDelay(); // Wait for 2 sec and navigate
  }


  @override
  void initState() {
    super.initState();
    _loadAndNavigate();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>   Scaffold(
            backgroundColor: ColorManager.kAppBlackColor,
            body: SafeArea(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppSize.sizeWidth(context) * 0.2),
                  child: SvgPicture.asset(
                    ImageAssets.kAppSplashIcon,
                  ),
                ),
              ),
            ),
      );
}
