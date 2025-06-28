import 'package:flutter/material.dart';

import '../export_fastilne_user.dart';

class CustomConfirmationDialog extends StatelessWidget {
  final IconData icon;
  final Color iconBackgroundColor;
  final String title;
  final String message;

  final String primaryButtonText;
  final VoidCallback onPrimaryPressed;

  final String? secondaryButtonText;
  final VoidCallback? onSecondaryPressed;

  const CustomConfirmationDialog({
    super.key,
    required this.icon,
    required this.iconBackgroundColor,
    required this.title,
    required this.message,
    required this.primaryButtonText,
    required this.onPrimaryPressed,
    this.secondaryButtonText,
    this.onSecondaryPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.amber, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close button (top right)
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ),

            const SizedBox(height: 12),

            // Icon in circle
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconBackgroundColor,
              ),
              child: Icon(icon, size: 32, color: Colors.black),
            ),
            const SizedBox(height: 16),
            // Title
            Text(
              title,
              style: getsemiboldStyle(color: ColorManager.kWhiteColor,fontSize: 16),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Message
            Text(
              message,
              style:getRegularStyle(color: ColorManager.kSubtitleTextColor),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: _buildButton(
                    text: primaryButtonText,
                    onPressed: onPrimaryPressed,
                    isPrimary: true, // primary button style
                  ),
                ),
                if (secondaryButtonText != null && onSecondaryPressed != null)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: _buildButton(
                        text: secondaryButtonText!,
                        onPressed: onSecondaryPressed!,
                        isPrimary: false, // secondary button style
                      ),
                    ),
                  ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
    bool isPrimary = true,
  }) {
    return SizedBox(
      height: 45,
      child: isPrimary
          ? ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        onPressed: onPressed,
        child: Ink(
          decoration: BoxDecoration(
            gradient:  LinearGradient(
              colors: [ColorManager.secondary, ColorManager.primaryDark],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Center(
            child: Text(
              text,
              style: getboldStyle(color: ColorManager.kBlackColor
              ),
            ),
          ),
        ),
      )
          : OutlinedButton(
        style: OutlinedButton.styleFrom(
          side:  BorderSide(color:ColorManager.primaryDark),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

}
