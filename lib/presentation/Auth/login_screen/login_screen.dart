import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../controller/login_controller.dart';
import '../../../export_fastilne_user.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.put(LoginController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>(); // ✔ CORRECT

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // false return karne ka matlab hai "back button ko ignore karo"
        return false;
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); // hide keyboard
        },
        child: Scaffold(
          backgroundColor: ColorManager.kAppBlackColor,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(height: 60),
                            AppLogoView(),
                            SizedBox(height: 25),
                            CustomTitleDesWidget(title: AppStrings.kSignIn),
                            SizedBox(height: 45),
                            CustomeTextFormField(
                              hintText: AppStrings.kEmailHintText,
                              prefixIcon: CustomPrefixIcon(
                                iconPath: ImageAssets.kEmailIcon,
                              ),
                              focusNode:
                                  FocusNode()..addListener(
                                    () => controller.formatEmail(),
                                  ),
                              controller: controller.emailController,
                              validator: (String? val) {
                                controller.formatEmail();
                                if (val == null || val.isEmpty) {
                                  return AppStrings.enterEmailAddress;
                                } else if (val.isValidEmail) {
                                  return null;
                                }
                                return 'Invalid Email';
                              },
                            ),
                            SizedBox(height: 32),
                            CustomeTextFormField(
                              controller: controller.passwordController,
                              obscureText: true,
                              prefixIcon: CustomPrefixIcon(
                                iconPath: ImageAssets.kLock,
                              ),
                              hintText: AppStrings.kEnterPassword,
                              validator: (String? val) {
                                if (val == null || val.isEmpty) {
                                  return AppStrings.enterPassword;
                                } else if (val.isValidPassword) {
                                  return null;
                                }
                                return AppStrings.passwordvalidator;
                              },
                            ),
                            // SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Obx(
                                        () => Checkbox(
                                          value: controller.rememberMe.value,
                                          onChanged:
                                              controller.toggleRememberMe,
                                          activeColor: ColorManager.primary,
                                          checkColor: ColorManager.kWhiteColor,
                                        ),
                                      ),
                                      Text(
                                        AppStrings.kRememberMe,
                                        style: getsemiboldStyle(
                                          color: ColorManager.primary,
                                          fontSize: AppSize.s14,
                                          lineHeight: 11,
                                        ),
                                      ),
                                    ],
                                  ),

                                  GestureDetector(
                                    onTap:
                                        () => Get.toNamed(
                                          AppRoutes.kOtpSendScreen,
                                        ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        top: 20,
                                        right: 22,
                                        bottom: 20,
                                      ),
                                      child: Text(
                                        AppStrings.kForgotPassword,
                                        style: getsemiboldStyle(
                                          color: ColorManager.primary,
                                          fontSize: AppSize.s14,
                                          lineHeight: 11,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 40),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 21,
                              ),
                              child: CustomButton(
                                text: AppStrings.kSignIn,
                                onTap: () => controller.login(formKey),
                              ),
                            ),
                           // SizedBox(height: 30),
                           /* Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // _socialIcon(ImageAssets.kGoogleIcon),

                                GestureDetector(
                                  onTap: controller.isGoogleLoading.value
                                      ? null
                                      : () => controller.signInWithGoogle(),
                                  child: Obx(
                                        () => controller.isGoogleLoading.value
                                        ? const Padding(
                                      padding: EdgeInsets.all(12.0),
                                      child: CircularProgressIndicator(color: Colors.white),
                                    )
                                        : _socialIcon(ImageAssets.kGoogleIcon),
                                  ),
                                ),


                                if (Platform.isIOS) const SizedBox(width: 32),
                                if (Platform.isIOS)
                                  Obx(() => GestureDetector(
                                    onTap: controller.isAppleLoading.value
                                        ? null
                                        : () => controller.signInWithApple(),
                                    child: controller.isAppleLoading.value
                                        ? const Padding(
                                      padding: EdgeInsets.all(12.0),
                                      child: CircularProgressIndicator(color: Colors.white),
                                    )
                                        : _socialIcon(ImageAssets.kAppleIcon),
                                  )),
                                // _socialIcon(ImageAssets.kAppleIcon),


                              ],
                            ),*/
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.center,
                            //   children: [
                            //     _socialIcon(ImageAssets.kGoogleIcon),
                            //     if (Platform.isIOS) const SizedBox(width: 32),
                            //     if (Platform.isIOS)
                            //       _socialIcon(ImageAssets.kAppleIcon),
                            //   ],
                            // ),
                            Spacer(),
                            // 👈 This now works due to IntrinsicHeight
                            BottomTextSpan(
                              text1: AppStrings.kDontHaveAnAccount,
                              text2: AppStrings.kSignup,
                              onTap: () => Get.toNamed(AppRoutes.kSignupScreen),
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialIcon(String assetPath) {
    return Container(
      height: 50.75,
      width: 77.27,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        //color: Colors.white,
        borderRadius: BorderRadius.circular(0),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: SvgPicture.asset(assetPath),
    );
  }
}
