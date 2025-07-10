import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../export_fastilne_user.dart';

// ignore: must_be_immutable
class CustomPrefixIcon extends StatelessWidget {
  String iconPath;
  CustomPrefixIcon({super.key, required this.iconPath});
  @override
  Widget build(BuildContext context) {
    // Replace this with your desired custom icon widget
    return Container(
      padding: const EdgeInsets.all(12.0),
      child: SvgPicture.asset(iconPath,
          color: ColorManager.primaryDark), // Replace with your custom icon asset
    );
  }
}
