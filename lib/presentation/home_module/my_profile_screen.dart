

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../export_fastilne_user.dart';

class MyProfileScreen extends StatelessWidget {
   MyProfileScreen({super.key});


  final _clubNameController = TextEditingController(text:"Hanton" );
  final _phoneNumberController = TextEditingController(text: "025896125585");
  final _addressController = TextEditingController(text: "Los Angeles ");
  final _emailController = TextEditingController(text: "abc@gmail.com");


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body:Container(
        width: AppSize.sizeWidth(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Profile Image with overlay
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/300') as ImageProvider,
                ),
                  GestureDetector(
                    // onTap: _showImagePickerBottomSheet,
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
            ),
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
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(
                    iconPath: ImageAssets.kEmailIcon,
                  ),
                  controller: _emailController,

                ),
                SizedBox(height: 25),
                CustomeTextFormField(
                  hintText: AppStrings.kPhoneNumber,
                  keyboardType: TextInputType.phone,
                  readOnly: true,
                  prefixIcon:  CustomPrefixIcon(
                      iconPath: ImageAssets.kPhone
                  ),
                  controller: _phoneNumberController,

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
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(
                      iconPath: ImageAssets.kClub
                  ),
                  controller: _clubNameController,
                ),
                SizedBox(height: 25),

                CustomeTextFormField(
                  hintText: AppStrings.kAddress,
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(
                      iconPath: ImageAssets.kLocation
                  ),
                  controller: _addressController,
                ),
                SizedBox(height: 25),
              ],
            ),
          ],
        ),
      ) ,
    );
  }
}
