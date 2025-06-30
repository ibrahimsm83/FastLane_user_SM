import 'package:flutter/material.dart';

import '../export_fastilne_user.dart';

class TopIconMultilineField extends StatelessWidget {
  final String iconPath;
  final String? hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;

  const TopIconMultilineField({
    super.key,
    required this.iconPath,
    this.hintText,
    this.controller,
    this.focusNode,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSize.sizeWidth(context) * 0.06),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: ColorManager.kTextFieldFillColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: ColorManager.kHintTextColor,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top-Left Icon
          CustomPrefixIcon(iconPath: iconPath),

          const SizedBox(height: 8),

          /// The actual multi-line field
          TextFormField(
            controller: controller,
            focusNode: focusNode,
            maxLines: 6,
            validator: validator,
            style: getRegularStyle(color: ColorManager.kWhiteColor),
            decoration: InputDecoration(
              alignLabelWithHint: true,
              hintText: hintText,
              hintStyle: getlightStyle(color: ColorManager.kHintTextColor),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
