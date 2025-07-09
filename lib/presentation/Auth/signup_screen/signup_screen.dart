import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
    super.initState();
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
                        SizedBox(height: 40),
                        GestureDetector(
                          onTap: () {
                            _userNameController.text="jhon";
                            _phoneNumberController.text="025896125585";
                            _emailController.text = "abc@gmail.com";
                            _passwordController.text = "Abcd@1234";
                            _addressController.text = "Los Angeles ";
                          },
                          child: AppLogoView(),
                        ),
                        SizedBox(height: 25),
                        CustomTitleDesWidget(title: AppStrings.kSignup,),
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          hintText: AppStrings.kFullName,
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kUser
                          ),
                          focusNode: node,
                          controller: _userNameController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.enterFullName;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          hintText: AppStrings.kPhoneNumber,
                          keyboardType: TextInputType.phone,
                          prefixIcon:  CustomPrefixIcon(
                              iconPath: ImageAssets.kPhone
                          ),
                          focusNode: node0,
                          controller: _phoneNumberController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.enterPhoneNumber;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          hintText: AppStrings.kEmailHintText,
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kEmailIcon,
                          ),
                          focusNode: node1,
                          controller: _emailController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.enterEmailAddress;
                            } else if (val.isValidEmail) {
                              return null;
                            }
                            return 'Invalid Email';
                          },
                        ),
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          focusNode: node2,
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
                        SizedBox(height: 25),
                        CustomeTextFormField(
                          hintText: AppStrings.kAddress,
                          prefixIcon: CustomPrefixIcon(
                              iconPath: ImageAssets.kLocation
                          ),
                          focusNode: node3,
                          controller: _addressController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.enterYourAddress;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 21),
                          child: CustomButton(
                            text: AppStrings.kSignup,
                            onTap: () {
                              if (_formKey.currentState!.validate()) {
                                Get.back();
                                // print(_emailController.text);
                                // print(_passwordController.text);
                                // Get.offAllNamed(AppRoutes.kHomeScreen);
                                CustomSnacksBar.showSnackBar(
                                  context,
                                  "SignUp Successfully",
                                  icon: Icon(
                                    Icons.check,
                                    color: ColorManager.kWhiteColor,
                                  ),
                                );

                              }
                            },
                          ),
                        ),

                        Spacer(),
                        // 👈 This now works due to IntrinsicHeight
                        BottomTextSpan(
                          text1: AppStrings.kAlreadyHaveAn,
                          text2: AppStrings.kSignIn,
                          //onTap: ()=>Get.toNamed(AppRoutes.kHomeScreen),
                          onTap: () =>Get.back(),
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
}
