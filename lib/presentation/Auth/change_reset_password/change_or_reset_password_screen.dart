import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/forgot_password_controller.dart';
import '../../../export_fastilne_user.dart';

class ChangeOrResetPasswordScreen extends StatefulWidget {
  bool isChangePassword;

  // ResetPasswordScreen({super.key,this.isChangePassword=false});

  ChangeOrResetPasswordScreen({super.key})
    : isChangePassword = Get.arguments?['isChangePassword'] ?? false;

  @override
  State<ChangeOrResetPasswordScreen> createState() =>
      _ChangeOrResetPasswordScreenState();
}

class _ChangeOrResetPasswordScreenState
    extends State<ChangeOrResetPasswordScreen> {
  final ForgotPasswordController _forgotPasswordController = Get.put(
    ForgotPasswordController(),tag: "change"
  );
  final _formKey = GlobalKey<FormState>();

  final _newPasswordController = TextEditingController();
  final _oldPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool isPasswordMismatch = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // if (kDebugMode) {
    //   _newPasswordController.text = "Abcd@1234";
    //   _confirmPasswordController.text = "Abcd@1234";
    // }
    return GetBuilder<ForgotPasswordController>(
      tag: "change",
      builder: (controller) {
        return Scaffold(
          backgroundColor: ColorManager.kAppBlackColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.kHintTextColor,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed:() {
                    if (widget.isChangePassword == false) {
                      // Direct OtpSendScreen par le jao
                       Get.offNamed(AppRoutes.kLogin);
                      //Get.offAllNamed(AppRoutes.kLogin);
                    } else {
                      // normal back
                      Get.back();
                    }
                  },
                      //() => Get.back(),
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
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          //SizedBox(height: 80),
                          AppLogoView(),
                          SizedBox(height: widget.isChangePassword ? 50 : 50),
                          CustomTitleDesWidget(
                            title:
                                widget.isChangePassword
                                    ? AppStrings.kChangedPassword
                                    : AppStrings.kResetPassword,
                          ),
                          widget.isChangePassword
                              ? Column(
                                children: [
                                  SizedBox(height: 32),
                                  CustomeTextFormField(
                                    prefixIcon: CustomPrefixIcon(
                                      iconPath: ImageAssets.kLock,
                                    ),
                                    controller: _oldPasswordController,
                                    obscureText: true,
                                    hintText: AppStrings.kEnterOldPassword,
                                    validator: (String? val) {
                                      if (val == null || val.isEmpty) {
                                        return AppStrings.kEnterOldPassword;
                                      } else if (val.isValidPassword) {
                                        return null;
                                      }
                                      return AppStrings.passwordvalidator;
                                    },
                                  ),
                                ],
                              )
                              : SizedBox.shrink(),
                          SizedBox(height: 30),
                          CustomeTextFormField(
                            controller: _newPasswordController,
                            prefixIcon: CustomPrefixIcon(
                              iconPath: ImageAssets.kLock,
                            ),
                            obscureText: true,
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
                          SizedBox(height: 30),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 18),
                            child: CustomeTextFormField(
                              controller: _confirmPasswordController,
                              obscureText: true,
                              hintText: AppStrings.enterConfirmPassword,
                              prefixIcon: CustomPrefixIcon(
                                iconPath: ImageAssets.kLock,
                              ),
                              validator: (String? val) {
                                if (val == null || val.isEmpty) {
                                  return AppStrings.enterConfirmPassword;
                                } else if (!val.isValidPassword) {
                                  return AppStrings.passwordvalidator;
                                } else if (val != _newPasswordController.text) {
                                  setState(() {
                                    isPasswordMismatch = true;
                                  });
                                  return AppStrings.kPasswordDidNotMatch;
                                }

                                setState(() {
                                  isPasswordMismatch = false;
                                });
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: 50),
                          // if (isPasswordMismatch)
                          // Align(
                          //   alignment: Alignment.topRight,
                          //   child: Padding(
                          //     padding: const EdgeInsets.only(bottom: 34,right: 25),
                          //     child: Text(
                          //       AppStrings.kPasswordDidNotMatch,
                          //       textAlign: TextAlign.end,
                          //       style: TextStyle(
                          //           color: ColorManager.primaryDark,
                          //           fontFamily: FontConstants.fontFamily,
                          //           fontWeight: FontWeightManager.medium,
                          //           decoration: TextDecoration.underline,
                          //           fontStyle: FontStyle.italic,
                          //           fontSize: ScreenUtil().setSp(AppSize.s12)),
                          //     ),
                          //   ),
                          // ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 21),
                            child: CustomButton(
                              text:
                                  widget.isChangePassword
                                      ? AppStrings.kChangePassword
                                      : AppStrings.kUpdate,
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  if (widget.isChangePassword) {
                                    _forgotPasswordController.updatePassword(
                                      isChangePassword: widget.isChangePassword,
                                      oldPassword:
                                          _oldPasswordController.text.trim(),
                                      newPassword:
                                          _confirmPasswordController.text
                                              .trim(),
                                    );
                                  } else {
                                    _forgotPasswordController.updatePassword(
                                      isChangePassword: widget.isChangePassword,
                                      newPassword:
                                          _confirmPasswordController.text
                                              .trim(),
                                    );
                                  }

                                  // showDialog(
                                  //   context: context,
                                  //   builder:
                                  //       (_) => CustomConfirmationDialog(
                                  //         icon: ImageAssets.kCheckIcon,
                                  //         title: 'Successfully!',
                                  //         message:
                                  //             'Password updated successfully.',
                                  //         primaryButtonText: 'Ok',
                                  //         onPrimaryPressed: () {
                                  //           Navigator.pop(context);
                                  //           widget.isChangePassword
                                  //               ? Get.back()
                                  //               : Get.offAllNamed(
                                  //                 AppRoutes.kLogin,
                                  //               );
                                  //         },
                                  //       ),
                                  // );
                                }
                              },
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
