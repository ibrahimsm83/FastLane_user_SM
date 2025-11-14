import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';
import '../../../controller/signup_controller.dart';
import '../../../export_fastilne_user.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final controller = Get.put(SignupController());
  final phoneMaskFormatter = MaskFormatterExtensions.phoneUS;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) {
        return GestureDetector(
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
                          key: controller.formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: 40),
                              GestureDetector(
                                onTap: () {
                                  // controller.clubNameController.text = "Hanton";
                                  // controller.phoneNumberController.text =
                                  //     "025896125585";
                                  // controller.emailController.text =
                                  //     "abc@gmail.com";
                                  // controller.passwordController.text =
                                  //     "Abcd@1234";
                                  // controller.addressController.text =
                                  //     "Los Angeles ";
                                },
                                child: AppLogoView(),
                              ),
                              const SizedBox(height: 25),
                              CustomTitleDesWidget(title: AppStrings.kSignup),

                              // ---------- Personal Info ----------
                              const SizedBox(height: 15),
                              _sectionTitle("Personal Info"),
                              const SizedBox(height: 10),

                              CustomeTextFormField(
                                hintText: AppStrings.kEmailHintText,
                                prefixIcon: CustomPrefixIcon(
                                  iconPath: ImageAssets.kEmailIcon,
                                ),
                                focusNode: controller.node1,
                                controller: controller.emailController,
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return AppStrings.enterEmailAddress;
                                  } else if (val.isValidEmail) {
                                    return null;
                                  }
                                  return 'Invalid Email';
                                },
                              ),
                              const SizedBox(height: 25),

                              CustomeTextFormField(
                                hintText: AppStrings.kPhoneNumber,
                                keyboardType: TextInputType.phone,
                                prefixIcon: CustomPrefixIcon(
                                  iconPath: ImageAssets.kPhone,
                                ),
                                focusNode: controller.node0,
                                controller: controller.phoneNumberController,
                                inputFormatters: [phoneMaskFormatter],
                                validator:
                                    (val) =>
                                        val == null || val.isEmpty
                                            ? AppStrings.enterPhoneNumber
                                            : null,
                              ),
                              const SizedBox(height: 25),

                              CustomeTextFormField(
                                controller: controller.passwordController,
                                obscureText: true,
                                focusNode: controller.node2,
                                prefixIcon: CustomPrefixIcon(
                                  iconPath: ImageAssets.kLock,
                                ),
                                hintText: AppStrings.kEnterPassword,
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return AppStrings.enterPassword;
                                  } else if (val.isValidPassword) {
                                    return null;
                                  }
                                  return AppStrings.passwordvalidator;
                                },
                              ),
                              const SizedBox(height: 25),
                              CustomeTextFormField(
                                controller: controller.confirmPasswordController,
                                obscureText: true,
                                focusNode: controller.node4,
                                hintText: AppStrings.enterConfirmPassword,
                                prefixIcon: CustomPrefixIcon(
                                  iconPath: ImageAssets.kLock,
                                ),
                                validator: (String? val) {
                                  if (val == null || val.isEmpty) {
                                    return AppStrings.enterConfirmPassword;
                                  } else if (!val.isValidPassword) {
                                    return AppStrings.passwordvalidator;
                                  } else if (val != controller.passwordController.text) {
                                    // setState(() {
                                    controller.isPasswordMismatch = true;
                                    // });
                                    return AppStrings.kPasswordDidNotMatch;
                                  }

                                  // setState(() {
                                  controller.isPasswordMismatch = false;
                                  // });
                                  return null;
                                },
                              ),

                              // ---------- Club Info ----------
                              const SizedBox(height: 20),
                              _sectionTitle("Club Info"),
                              const SizedBox(height: 10),

                              CustomeTextFormField(
                                hintText: AppStrings.kClubName,
                                prefixIcon: CustomPrefixIcon(
                                  iconPath: ImageAssets.kClub,
                                ),
                                focusNode: controller.node,
                                controller: controller.clubNameController,
                                validator:
                                    (val) =>
                                        val == null || val.isEmpty
                                            ? "Enter Club Name"
                                            : null,
                              ),
                              const SizedBox(height: 25),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSize.sizeWidth(context) * 0.06,
                                ),
                                child: GooglePlacesAutoCompleteTextFormField(
                                  style: TextStyle(color: Colors.white),
                                  predictionsStyle: const TextStyle(
                                    color: Colors.black,
                                  ),
                                  textEditingController:
                                      controller.addressController,
                                  googleAPIKey:AppStrings.kGoogleMapApiKey,
                                     // "AIzaSyB8lNsYi8H2935_nJ4pH5P6j9jzfm-NfQ4",
                                  debounceTime: 400,
                                  //countries: ["pk"],
                                  // restrict to Pakistan
                                  fetchCoordinates: true,
                                  focusNode: controller.node3,
                                  validator:
                                      (val) =>
                                          val == null || val.isEmpty
                                              ? AppStrings.enterYourAddress
                                              : null,
                                  decoration: InputDecoration(
                                    labelText: AppStrings.kAddress,
                                    prefixIcon: CustomPrefixIcon(
                                      iconPath: ImageAssets.kLocation,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      borderSide: BorderSide(
                                        color: ColorManager.kHintTextColor,
                                        width: 1.5,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      borderSide: BorderSide(
                                        color: ColorManager.kHintTextColor,
                                        width: 1.5,
                                      ),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      borderSide: BorderSide(
                                        color: ColorManager.primary,
                                        width: 1.5,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      borderSide: BorderSide(
                                        color: ColorManager.kRedColor,
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                  onPlaceDetailsWithCoordinatesReceived: (
                                    prediction,
                                  ) {
                                    final lat =
                                        double.tryParse(
                                          prediction.lat ?? '0',
                                        ) ??
                                        0.0;
                                    final lng =
                                        double.tryParse(
                                          prediction.lng ?? '0',
                                        ) ??
                                        0.0;
                                    controller.setAddress(
                                      prediction.description ?? '',
                                      lat: lat,
                                      lng: lng,
                                    );
                                  },
                                  onSuggestionClicked: (prediction) {
                                    controller.setAddress(
                                      prediction.description ?? '',
                                    );
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),

                              // CustomeTextFormField(
                              //   hintText: AppStrings.kAddress,
                              //   prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kLocation),
                              //   focusNode: controller.node3,
                              //   controller: controller.addressController,
                              //   validator: (val) =>
                              //   val == null || val.isEmpty ? AppStrings.enterYourAddress : null,
                              // ),
                              const SizedBox(height: 25),

                              // ---------- Club Type ----------
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 21,
                                ),
                                child: Obx(() {
                                  return Container(
                                    decoration: BoxDecoration(
                                      color: ColorManager.kAppBlackColor,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: ColorManager.kHintTextColor,
                                      ),
                                    ),
                                    child: ExpansionTile(
                                      title: Text(
                                        'Club Type',
                                        style: getmediumStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                      ),
                                      leading: SvgPicture.asset(
                                        ImageAssets.kClub,
                                      ),
                                      trailing: AnimatedRotation(
                                        turns:
                                            controller.isExpanded.value
                                                ? 0.5
                                                : 0,
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        child: Icon(
                                          controller.isExpanded.value
                                              ? Icons.keyboard_arrow_up
                                              : Icons.add_circle,
                                          color: ColorManager.primary,
                                        ),
                                      ),
                                      onExpansionChanged: (expanded) {
                                        controller.isExpanded.value = expanded;
                                      },
                                      children:
                                          controller.options.map((option) {
                                            return Obx(
                                              () => CheckboxListTile(
                                                dense: true,
                                                checkColor:
                                                    ColorManager.kBlackColor,
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                    ),
                                                title: Text(
                                                  option,
                                                  style: getmediumStyle(
                                                    color: Colors.white60,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                value: controller
                                                    .selectedOptions
                                                    .contains(option),
                                                onChanged:
                                                    (value) => controller
                                                        .toggleClubType(
                                                          option,
                                                          value ?? false,
                                                        ),
                                                activeColor:
                                                    ColorManager.primary,
                                              ),
                                            );
                                          }).toList(),
                                    ),
                                  );
                                }),
                              ),

                              // ---------- Image Upload ----------
                              const SizedBox(height: 25),
                              Obx(() {
                                return SizedBox(
                                  height: 160,
                                  child: GridView.builder(
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    padding: const EdgeInsets.all(12),
                                    itemCount:
                                        controller.imagesList.length < 3
                                            ? controller.imagesList.length + 1
                                            : 3,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 3,
                                          mainAxisSpacing: 12,
                                          crossAxisSpacing: 12,
                                        ),
                                    itemBuilder: (context, index) {
                                      if (index <
                                          controller.imagesList.length) {
                                        return Stack(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(
                                                    File(
                                                      controller
                                                          .imagesList[index]
                                                          .path,
                                                    ),
                                                  ),
                                                  fit: BoxFit.cover,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            Positioned(
                                              top: 4,
                                              right: 4,
                                              child: GestureDetector(
                                                onTap:
                                                    () => controller
                                                        .removeImage(index),
                                                child: Container(
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.black54,
                                                        shape: BoxShape.circle,
                                                      ),
                                                  child: const Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      } else {
                                        return

                                          GestureDetector(
                                          onTap: () {
                                            Utils.showImageSourceSheet(
                                              context: context,
                                              setFile:
                                                  controller
                                                      .setCameraDocumentFile,
                                            );
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  ColorManager.kAppBlackColor,
                                              border: Border.all(
                                                color: ColorManager.primaryDark,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                SvgPicture.asset(
                                                  ImageAssets.kUploadImageIcon,
                                                ),
                                                const SizedBox(height: 10.0),
                                                Text(
                                                  "Upload Image",
                                                  style: getmediumStyle(
                                                    color:
                                                        ColorManager
                                                            .kHintTextColor,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                );
                              }),

                              // ---------- Signup Button ----------
                              const SizedBox(height: 25),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 21,
                                ),
                                child: CustomButton(
                                  text: AppStrings.kSignup,
                                  onTap: () {
                                    controller.signupUser(context); // <-- direct call
                                    // if (controller.validateAll()) {
                                    //   // Get.back();
                                    //   // CustomSnacksBar.showSnackBar(
                                    //   //   context,
                                    //   //   "SignUp Successfully",
                                    //   //   icon: Icon(
                                    //   //     Icons.check,
                                    //   //     color: ColorManager.kWhiteColor,
                                    //   //   ),
                                    //   // );
                                    // }
                                  },
                                ),
                              ),
                              const SizedBox(height: 40),

                              const Spacer(),
                              BottomTextSpan(
                                text1: AppStrings.kAlreadyHaveAn,
                                text2: AppStrings.kSignIn,
                                onTap: () => Get.back(),
                              ),
                              const SizedBox(height: 10),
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
        );
      },
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 21.0),
        child: Text(
          title,
          style: getmediumStyle(color: ColorManager.kWhiteColor, fontSize: 16),
        ),
      ),
    );
  }
}
