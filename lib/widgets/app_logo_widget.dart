
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../presentation/resources/index_manager.dart';

class AppLogoView extends StatelessWidget {
  const AppLogoView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100.2.w,
      height: 100.02.h,
      //alignment: Alignment.center,
      child: SvgPicture.asset(
        ImageAssets.kAppLogoIcon,
      ),
    );
  }
}