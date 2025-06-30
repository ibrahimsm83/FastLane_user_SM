import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../export_fastilne_user.dart';

class ContactUsScreen extends StatefulWidget {
  ContactUsScreen({Key? key}) : super(key: key);

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _userNameController = TextEditingController();

  final _emailController = TextEditingController();

  final _messageController = TextEditingController();
  final _subjectController = TextEditingController();

  FocusNode node0 = FocusNode();

  FocusNode node1 = FocusNode();
  FocusNode node2 = FocusNode();
  FocusNode node3 = FocusNode();

  @override
  Widget build(BuildContext context) {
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
              onPressed: () => Get.back(),
              icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title:  Text(
          AppStrings.kContactUs,// AppStrings.kAboutUs,
          style:getboldStyle(color: ColorManager.kWhiteColor,fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 31),
                CustomeTextFormField(
                  hintText: AppStrings.kEnterName,
                  prefixIcon:
                  CustomPrefixIcon(iconPath: ImageAssets.kUser),
                  focusNode: node0,
                  controller: _userNameController,
                  validator: (String? val) {
                    if (val == null || val.isEmpty) {
                      return AppStrings.kEnterName;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 21),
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
                SizedBox(height: 21),
                CustomeTextFormField(
                  hintText: AppStrings.kEnterSubject,
                  prefixIcon:
                  CustomPrefixIcon(iconPath: ImageAssets.kSubject),
                  focusNode: node2,
                  controller: _subjectController,
                  validator: (String? val) {
                    if (val == null || val.isEmpty) {
                      return AppStrings.kEnterSubject;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 21),
                // TopIconMultilineField(
                //   iconPath: ImageAssets.kMessage,
                //   hintText: AppStrings.kWriteMessage,
                //   controller: _messageController,
                //   focusNode: node3,
                //   validator: (val) {
                //     if (val == null || val.isEmpty) {
                //       return AppStrings.kWriteMessage;
                //     }
                //     return null;
                //   },
                // ),
                CustomeTextFormField(
                  hintText: AppStrings.kWriteMessage,
                  maxLines: 6,
                  // // prefixIcon:   CustomPrefixIcon(iconPath: ImageAssets.kMessage) ,
                  // prefixIcon:   Padding(
                  //   padding: const EdgeInsets.only(top: 12, left: 12, right: 8),
                  //   child: Align(
                  //     alignment: Alignment.topLeft,
                  //     child: CustomPrefixIcon(iconPath: ImageAssets.kMessage,
                  //
                  //     ),
                  //   ),
                  // ),
                  focusNode: node3,
                  controller: _messageController,
                  validator: (String? val) {
                    if (val == null || val.isEmpty) {
                      return AppStrings.kWriteMessage;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 21),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: CustomButton(
                text: AppStrings.kSubmit,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      builder: (_) => CustomConfirmationDialog(
                        icon: Icons.check,
                        iconBackgroundColor: Colors.amber,
                        title: 'Message Sent!',
                        message: 'Your form has been submitted successfully.',
                        primaryButtonText: 'Ok',
                        onPrimaryPressed: () {
                          Navigator.pop(context);
                          Get.offAllNamed(AppRoutes.kDashboardScreen);
                        },
                      ),
                    );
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
  }

  Widget _buildCircleIcon(String asset) {
    return Container(
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: SvgPicture.asset(
            asset,
            height: 18,
          ),
        ),
      ),
    );
  }
}
