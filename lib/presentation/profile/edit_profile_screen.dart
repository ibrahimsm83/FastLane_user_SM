

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../export_fastilne_user.dart';
import 'edit_club_profile_controller.dart';

class EditClubProfileScreen extends StatelessWidget {
   EditClubProfileScreen({super.key});

   final controller = Get.put(EditClubProfileController());
  final _clubNameController = TextEditingController(text:"Hanton" );
  final _phoneNumberController = TextEditingController(text: "025896125585");
  final _addressController = TextEditingController(text: "Los Angeles ");
  final _emailController = TextEditingController(text: "abc@gmail.com");

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
        title: Text(
          "Edit Profile",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body:SingleChildScrollView(
        child: Container(
          width: AppSize.sizeWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Profile Image with overlay
              Obx(() => Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: controller.profileImage.value != null
                        ? FileImage(controller.profileImage.value!)
                        : NetworkImage('https://i.pravatar.cc/300') as ImageProvider,
                  ),
                  GestureDetector(
                    onTap: () => showProfileImagePicker(context),//controller.pickImage(source, forProfile: true),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: ColorManager.primary,
                      child: const Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),
              Text(
                "Harrisonjack 235",
                style: getsemiboldStyle(
                  color: ColorManager.kWhiteColor,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 24),
        
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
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
                    controller: _phoneNumberController,
                    validator: (String? val) {
                      if (val == null || val.isEmpty) {
                        return AppStrings.enterPhoneNumber;
                      }
                      return null;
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
                        color: ColorManager.kAppBlackColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: ColorManager.kHintTextColor),
                      ),
                      child: Obx(() => ExpansionTile(
                        title: Text(
                          'Club Type',
                          style: getmediumStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                        leading: SvgPicture.asset(ImageAssets.kClub),
                        trailing: AnimatedRotation(
                          turns: controller.isExpanded.value ? 0.5 : 0,
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            controller.isExpanded.value ? Icons.keyboard_arrow_up : Icons.add_circle,
                            color: ColorManager.primary,
                          ),
                        ),
                        onExpansionChanged: (expanded) {
                          controller.setExpanded(expanded);
                        },
                        children: controller.options.map((option) {
                          return Obx(() => CheckboxListTile(
                            dense: true,
                            checkColor: ColorManager.kBlackColor,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                            title: Text(
                              option,
                              style: getmediumStyle(color: Colors.white60, fontSize: 12),
                            ),
                            value: controller.selectedOptions.contains(option),
                            onChanged: (bool? value) {
                              controller.toggleOption(option, value ?? false);
                            },
                            activeColor: ColorManager.primary,
                          ));
                        }).toList(),
                      )),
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
                ],
              ),

              /// Update button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: CustomButton(
                  text: AppStrings.kUpdate,
                  onTap:
                   () {
                    showDialog(
                      context: context,
                      builder:
                          (_) => CustomConfirmationDialog(
                        icon: ImageAssets.kCheckIcon,
                        title: 'Profile Updated!',
                        message: 'Profile Updated successfully.',
                        primaryButtonText: 'Ok',
                        onPrimaryPressed: () {
                          Navigator.pop(context);
                          Get.offAllNamed(AppRoutes.kDashboardScreen);
                        },
                      ),
                    );
                  }

                ),
              ),
              const SizedBox(height: 15),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                  vertical: 10.0,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder:
                          (_) => CustomConfirmationDialog(
                        icon: ImageAssets.kDeleteIcon,
                        title: 'Delete Account!',
                        message:
                        'Are you sure you want to delete your account?',
                        primaryButtonText: 'Yes',
                        secondaryButtonText: 'No',
                        onSecondaryPressed: () => Navigator.pop(context),
                        onPrimaryPressed: () {
                          Navigator.pop(context);
                          showDialog(
                            context: context,
                            builder:
                                (_) => CustomConfirmationDialog(
                              icon: ImageAssets.kDeleteIcon,
                              title: 'Account Deleted!',
                              message: 'Account deleted successfully.',
                              primaryButtonText: 'Ok',
                              onPrimaryPressed: () {
                                Navigator.pop(context);
                                Get.offAllNamed(AppRoutes.kLogin);
                              },
                            ),
                          );
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFEF5356),
                    // shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                    child: const Text(
                      'Delete Account',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 50,),
            ],
          ),
        ),
      ) ,
    );
  }


   void showProfileImagePicker(BuildContext context) {
     showModalBottomSheet(
       context: context,
       builder: (_) => SafeArea(
         child: Wrap(
           children: [
             ListTile(
               leading: Icon(Icons.camera_alt),
               title: Text("Camera"),
               onTap: () {
                 controller.pickImage(ImageSource.camera, forProfile: true);
                 Get.back();
               },
             ),
             ListTile(
               leading: Icon(Icons.photo),
               title: Text("Gallery"),
               onTap: () {
                 controller.pickImage(ImageSource.gallery, forProfile: true);
                 Get.back();
               },
             ),
           ],
         ),
       ),
     );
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

}
