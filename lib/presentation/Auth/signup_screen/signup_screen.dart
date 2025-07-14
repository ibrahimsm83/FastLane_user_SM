import 'package:fastline_user/presentation/Auth/signup_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../export_fastilne_user.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final controller = Get.put(ImagePickerController());

  bool isExpanded = false;

  // Dummy options
  final List<String> options = ['Night Club', 'Lounge', 'Pub','Bar','BLive Music Venue','Beach/Pool Club'];

  // Track selected options
  final Set<String> selectedOptions = {};
  final _formKey = GlobalKey<FormState>();

  FocusNode node = FocusNode();
  FocusNode node0 = FocusNode();
  FocusNode node1 = FocusNode();
  FocusNode node2 = FocusNode();
  FocusNode node3 = FocusNode();

  final _clubNameController = TextEditingController();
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
    _clubNameController.clear();
    _phoneNumberController.clear();
    _addressController.clear();
  }

  void showPickerDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text("Camera"),
              onTap: () {
                controller.pickImage(ImageSource.camera);
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo),
              title: Text("Gallery"),
              onTap: () {
                controller.pickImage(ImageSource.gallery);
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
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
                            _clubNameController.text="Hanton";
                            _phoneNumberController.text="025896125585";
                            _emailController.text = "abc@gmail.com";
                            _passwordController.text = "Abcd@1234";
                            _addressController.text = "Los Angeles ";
                          },
                          child: AppLogoView(),
                        ),
                        SizedBox(height: 25),
                        CustomTitleDesWidget(title: AppStrings.kSignup,),
                        SizedBox(height: 15),
                        Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 21.0),
                              child: Text("Personal Info",style: getmediumStyle(color: ColorManager.kWhiteColor,fontSize: 16),),
                            )),
                        SizedBox(height: 10),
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
                        SizedBox(height: 20),
                        Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 21.0),
                              child: Text("Club Info",style: getmediumStyle(color: ColorManager.kWhiteColor,fontSize: 16),),
                            )),
                        SizedBox(height: 10),
                        CustomeTextFormField(
                          hintText: AppStrings.kClubName,
                          prefixIcon: CustomPrefixIcon(
                            iconPath: ImageAssets.kClub
                          ),
                          focusNode: node,
                          controller: _clubNameController,
                          validator: (String? val) {
                            if (val == null || val.isEmpty) {
                              return AppStrings.enterFullName;
                            }
                            return null;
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
                        SizedBox(height: 25),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 21),
                          child: Container(
                            decoration: BoxDecoration(
                                color:ColorManager.kAppBlackColor,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: ColorManager.kHintTextColor)
                              // boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                            ),
                            child: ExpansionTile(

                              title: Text(
                                'Club Type',
                                style: getmediumStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                              leading: SvgPicture.asset(ImageAssets.kClub),
                              trailing: AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 300),
                                child: Icon(
                                  isExpanded ? Icons.keyboard_arrow_up : Icons.add_circle,
                                  color: ColorManager.primary,
                                ),
                              ),

                              onExpansionChanged: (expanded) {
                                setState(() {
                                  isExpanded = expanded;
                                });
                              },
                              children: options.map((option) {
                                return CheckboxListTile(
                                  dense: true,
                                  checkColor: ColorManager.kBlackColor,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                                  title: Text(
                                    option,
                                    style: getmediumStyle(color: Colors.white60,fontSize: 12),
                                  ),
                                  value: selectedOptions.contains(option),
                                  onChanged: (bool? value) {
                                    setState(() {
                                      if (value == true) {
                                        selectedOptions.add(option);
                                      } else {
                                        selectedOptions.remove(option);
                                      }
                                    });
                                  },
                                  activeColor: ColorManager.primary,
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                        SizedBox(height: 25),

                        Obx(() {
                          final images = controller.selectedImages;
                          final itemCount = images.length < 6 ? images.length + 1 : 6;
                          return Container(
                            height: 260,
                            child: GridView.builder(
                              padding: EdgeInsets.all(12),
                              itemCount: itemCount,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                              ),
                              itemBuilder: (context, index) {
                                if (index < images.length) {
                                  return Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: FileImage(images[index]),
                                            fit: BoxFit.cover,
                                          ),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      Positioned(
                                        top: 4,
                                        right: 4,
                                        child: GestureDetector(
                                          onTap: () => controller.removeImage(index),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.black54,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(Icons.close,
                                                color: Colors.white, size: 20),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                } else {
                                  return GestureDetector(
                                    onTap: () => showPickerDialog(context),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:ColorManager.kAppBlackColor,
                                        border: Border.all(color: ColorManager.primaryDark),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SvgPicture.asset(ImageAssets.kUploadImageIcon),
                                          SizedBox(height: 10.0),
                                          Text("Upload Image",style: getmediumStyle(color: ColorManager.kHintTextColor,fontSize: 12),),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          );
                        }),
                        SizedBox(height: 25),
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
                        SizedBox(height: 40),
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
