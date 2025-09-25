import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controller/forgot_password_controller.dart';
import '../../../export_fastilne_user.dart';

class OtpSendScreen extends StatefulWidget {
  const OtpSendScreen({super.key});

  @override
  State<OtpSendScreen> createState() => _OtpSendScreenState();
}

class _OtpSendScreenState extends State<OtpSendScreen> {
  final ForgotPasswordController _forgotPasswordController = Get.put(
    ForgotPasswordController(),
  );
  // final _formKey = GlobalKey<FormState>();
  // final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // if (kDebugMode) {
    //   _emailController.text = "user@gmail.com";
    // }
    return GetBuilder<ForgotPasswordController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorManager.kAppBlackColor,
          appBar: AppBar(
            backgroundColor: ColorManager.kAppBlackColor,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.kHintTextColor,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
                ),
              ),
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Form(
                      key: _forgotPasswordController.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppLogoView(),
                          SizedBox(height: 45),
                          CustomTitleDesWidget(
                            title: AppStrings.kForgotPasswordWithTill,
                            description: AppStrings.kEnterEmailAddressToGetA,
                          ),
                          SizedBox(height: 45),

                          CustomeTextFormField(
                            hintText: AppStrings.kEmailHintText,
                            prefixIcon: CustomPrefixIcon(
                              iconPath: ImageAssets.kEmailIcon,
                            ),
                            controller: _forgotPasswordController.emailController,
                            validator: (String? val) {
                              if (val == null || val.isEmpty) {
                                return AppStrings.enterEmailAddress;
                              } else if (val.isValidEmail) {
                                return null;
                              }
                              return 'Invalid Email';
                            },
                          ),
                          SizedBox(height: 50),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 21),
                            child: CustomButton(
                              text: AppStrings.kContinue,
                              onTap:_forgotPasswordController.sentOTP,
                              // onTap: () {
                              //   if (_formKey.currentState!.validate()) {
                              //     Get.toNamed(AppRoutes.kOtpVerifyScreen);
                              //   }
                              // },
                            ),
                          ),
                          SizedBox(height: 17),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
