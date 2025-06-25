import 'package:flutter/material.dart';
import '../export_fastilne_user.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final FontWeight? fontWeight;
  final Color borderColor;
  final Function()? onTap;
  final TextStyle? style;

  const CustomButton({
    super.key,
    this.text,
    this.onTap,
    this.style,
    this.borderColor = Colors.transparent,
    this.fontWeight = FontWeight.normal,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: borderColor==Colors.transparent ?LinearGradient(
            colors: [ColorManager.secondary, ColorManager.primaryDark], // Static gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ):null,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Text(
              text ?? '',
              style: style ??
                  getsemiboldStyle(
                    color: Colors.black,
                   fontSize: 14
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
