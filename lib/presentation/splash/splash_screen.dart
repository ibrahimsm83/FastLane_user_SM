import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../export_fastilne_user.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  _startDelay() {
    _timer = Timer(Duration(seconds: 2), _goNext);
  }

  _goNext() {
     Get.offNamed(AppRoutes.kOnboardingScreen);
  }

  @override
  void initState() {
    super.initState();
    _startDelay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>  SafeArea(
          child: Scaffold(
            backgroundColor: ColorManager.kAppBlackColor,
            body: Center(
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
