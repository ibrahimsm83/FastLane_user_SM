import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../export_fastilne_user.dart';

class MyProfileScreen extends StatelessWidget {
  AppInfoModel appInfo;

  MyProfileScreen({super.key, required this.appInfo});

  final phoneMaskFormatter = MaskFormatterExtensions.phoneUS;

  final splashController = Get.find<SplashController>();

  @override
  Widget build(BuildContext context) {
    final profileImage = (appInfo.appImageUrl != null &&
        splashController.userInfo.value?.userImages?.isNotEmpty == true)
        ? '${appInfo.appImageUrl!.trim().endsWith('/') ? appInfo.appImageUrl!.trim() : '${appInfo.appImageUrl!.trim()}/'}${splashController.userInfo.value?.userImages?.first}'
        : null; // null if no image
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: AppSize.sizeWidth(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Profile Image with overlay
          Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.black,
              child: ClipOval(
                child: (profileImage != null)
                    ? CachedNetworkImage(
                  imageUrl: profileImage,
                  fit: BoxFit.cover,
                  width: 120,
                  height: 120,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 120,
                    height: 120,
                    color: Colors.black,
                    alignment: Alignment.center,
                    child: const Text(
                      "No Image",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
                    : Container(
                  width: 120,
                  height: 120,
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: const Text(
                    "No Image",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              splashController.userInfo.value!.userName ?? '',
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
                    child: Text(
                      "Personal Info",
                      style: getmediumStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                CustomeTextFormField(
                  hintText: splashController.userInfo.value!.userEmail,
                  hintStyle: TextStyle(color: Colors.white),
                  onTap: () {},
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(
                    iconPath: ImageAssets.kEmailIcon,
                  ),

                  //controller: _emailController,
                ),
                SizedBox(height: 25),
                CustomeTextFormField(
                  hintText: splashController.userInfo.value!.userPhone,
                  keyboardType: TextInputType.phone,
                  hintStyle: TextStyle(color: Colors.white),
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kPhone),
                  // controller: _phoneNumberController,
                  inputFormatters: [phoneMaskFormatter],
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 21.0),
                    child: Text(
                      "Club Info",
                      style: getmediumStyle(
                        color: ColorManager.kWhiteColor,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                CustomeTextFormField(
                  hintText: splashController.userInfo.value!.userName,
                  hintStyle: TextStyle(color: Colors.white),
                  readOnly: true,
                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kClub),
                  // controller: _clubNameController,
                ),
                SizedBox(height: 25),
                CustomeTextFormField(
                  hintText: splashController.userInfo.value!.userAddress,
                  readOnly: true,
                  hintStyle: TextStyle(color: Colors.white),
                  prefixIcon: CustomPrefixIcon(iconPath: ImageAssets.kLocation),
                ),
                SizedBox(height: 25),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
