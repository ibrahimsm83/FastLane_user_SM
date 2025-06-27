import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../export_fastilne_user.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final _formKey = GlobalKey<FormState>();

  FocusNode node = FocusNode();
  FocusNode node0 = FocusNode();
  FocusNode node1 = FocusNode();
  FocusNode node2 = FocusNode();
  FocusNode node3 = FocusNode();

  final _userNameController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _addressController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    node.addListener(() {
      if (!node.hasFocus) {
        formatNickname();
      }
    });

    super.initState();
  }

  void formatNickname() {
    _emailController.text = _emailController.text.replaceAll(" ", "");
  }

  void clear(){
    _emailController.clear();
    _passwordController.clear();
    _userNameController.clear();
    _phoneNumberController.clear();
    _addressController.clear();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.kAppBlackColor,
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
                        SizedBox(height: 60),
                        GestureDetector(
                          onTap: () {
                            _userNameController.text="jhon";
                            _phoneNumberController.text="025896125585";
                            _emailController.text = "abc@gmail.com";
                            _passwordController.text = "Abcd@1234";
                          },
                          child: AppLogoView(),
                        ),
                        SizedBox(height: 25),
                        CustomTitleDesWidget(title: AppStrings.kSignup,),
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          hintText: AppStrings.kEnterPhoneNumber,
                          keyboardType: TextInputType.phone,
                          prefixIcon: Image.asset(ImageAssets.kFlagImage),
                          focusNode: node1,
                          controller: _phoneNumberController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.kEnterPhoneNumber;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 45),
                        CustomeTextFormField(
                          hintText: AppStrings.kEmailHintText,
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kEmailIcon,
                          ),
                          focusNode: node,
                          controller: _emailController,
                          validator: (String? val) {
                            formatNickname();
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
                          controller: _passwordController,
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
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20,right: 22,bottom: 20),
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
                        SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 21),
                          child: CustomButton(
                            text: AppStrings.kSignIn,
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                print(_emailController.text);
                                print(_passwordController.text);
                                // Get.offAllNamed(AppRoutes.kHomeScreen);
                                CustomSnacksBar.showSnackBar(
                                  context,
                                  "Login Successfully",
                                  icon: Icon(
                                    Icons.check,
                                    color: ColorManager.kWhiteColor,
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _socialIcon(ImageAssets.kGoogleIcon),
                            if (Platform.isIOS) const SizedBox(width: 32),
                            if (Platform.isIOS)
                              _socialIcon(ImageAssets.kAppleIcon),
                          ],
                        ),
                        Spacer(),
                        // 👈 This now works due to IntrinsicHeight
                        BottomTextSpan(
                          text1: AppStrings.kDontHaveAnAccount,
                          text2: AppStrings.kSignup,
                          //onTap: ()=>Get.toNamed(AppRoutes.kHomeScreen),
                          onTap: () {},
                          //=> Get.toNamed(AppRoutes.kSignupScreen),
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
