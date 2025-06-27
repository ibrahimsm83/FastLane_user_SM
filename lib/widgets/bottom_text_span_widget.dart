import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../export_fastilne_user.dart';

class BottomTextSpan extends StatelessWidget {
  final String text1;
  final String text2;
  final VoidCallback? onTap;

  const BottomTextSpan({
    super.key,
    required this.text1,
    required this.text2,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p14,
        vertical: AppPadding.p20,
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          text: text1,
          style: getRegularStyle(
            color: ColorManager.kHintTextColor,
            fontSize:AppSize.s16,
          ),
          children: [
            TextSpan(
              text: text2,
              style: TextStyle(
                color: ColorManager.primaryDark,
                decoration: TextDecoration.underline,
                fontFamily: FontConstants.fontFamily,
                fontWeight: FontWeightManager.bold,
                fontSize: AppSize.s16,
              ),
              recognizer: TapGestureRecognizer()..onTap = onTap,
            )
          ],
        ),
      ),
    );
  }
}
