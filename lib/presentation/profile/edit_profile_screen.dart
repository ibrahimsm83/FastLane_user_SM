import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';
import '../../export_fastilne_user.dart';
import 'edit_club_profile_controller.dart';

class EditClubProfileScreen extends StatefulWidget {
 const  EditClubProfileScreen({super.key});

  @override
  State<EditClubProfileScreen> createState() => _EditClubProfileScreenState();
}

class _EditClubProfileScreenState extends State<EditClubProfileScreen> {
  final controller = Get.put(EditClubProfileController());

  // late TextEditingController _clubNameController;
  // late TextEditingController _phoneNumberController;
  // late TextEditingController _emailController;
  // late TextEditingController _addressController;
  //
   final splashController = Get.find<SplashController>();
  //
  // FocusNode node0 = FocusNode();
  // FocusNode node1 = FocusNode();
  // FocusNode node2 = FocusNode();
  // FocusNode node3 = FocusNode();
  final _formKey = GlobalKey<FormState>();

  // UserInfo? _userInfo;
  // bool _isInitialized = false;

  @override
  void initState() {
    // _clubNameController = TextEditingController(
    //   text: splashController.userInfo.value!.userName,
    // );
    // _phoneNumberController = TextEditingController(
    //   text: splashController.userInfo.value!.userPhone,
    // );
    // _emailController = TextEditingController(
    //   text: splashController.userInfo.value!.userEmail,
    // );
    // _addressController = TextEditingController(
    //   text: splashController.userInfo.value!.userAddress,
    // );
    //
    // ///Club type Setter
    // controller.setInitialClubTypes(
    //   splashController.userInfo.value!.userClubType,
    // );
    // _loadUserInfo(); // Call
    super.initState();
  }

  final phoneMaskFormatter = MaskFormatterExtensions.phoneUS;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // hide keyboard
      },
      child: Scaffold(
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
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: SizedBox(
              width: AppSize.sizeWidth(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Profile Image with overlay
                  Obx(
                    () => Stack(
                      alignment: Alignment.bottomRight,
                      children: [
              CircleAvatar(
              radius: 60,
              backgroundColor: Colors.black, // fallback bg color
              child: ClipOval(
                child: (splashController.userInfo.value?.userImages?.isNotEmpty ?? false)
                    ? CachedNetworkImage(
                  imageUrl: splashController.imageBaseUrl +
                      splashController.userInfo.value!.userImages!.first,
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

            // CircleAvatar(

                        //   radius: 60,
                        //   child: ClipOval(
                        //     child: CachedNetworkImage(
                        //       imageUrl:
                        //           splashController
                        //                       .userInfo
                        //                       .value
                        //                       ?.userImages
                        //                       ?.isNotEmpty ==
                        //                   true
                        //               ? splashController.imageBaseUrl +
                        //                   splashController
                        //                       .userInfo
                        //                       .value!
                        //                       .userImages!
                        //                       .first
                        //               : "https://i.pravatar.cc/150?img=2",
                        //       fit: BoxFit.cover,
                        //       width: 120,
                        //       height: 120,
                        //       placeholder:
                        //           (context, url) => const Center(
                        //             child: CircularProgressIndicator(
                        //               strokeWidth: 2,
                        //             ),
                        //           ),
                        //       errorWidget:
                        //           (context, url, error) => const Icon(
                        //             Icons.error,
                        //             size: 40,
                        //             color: Colors.red,
                        //           ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    controller.clubNameController.text,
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
                        hintText: AppStrings.kEmailHintText,
                        prefixIcon: CustomPrefixIcon(
                          iconPath: ImageAssets.kEmailIcon,
                        ),
                        controller:   controller.emailController,
                        readOnly: true,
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
                        prefixIcon: CustomPrefixIcon(
                          iconPath: ImageAssets.kPhone,
                        ),
                        focusNode: controller.node0,
                        controller:   controller.phoneNumberController,
                        inputFormatters: [phoneMaskFormatter],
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
                        hintText: AppStrings.kClubName,
                        focusNode: controller.node1,
                        prefixIcon: CustomPrefixIcon(
                          iconPath: ImageAssets.kClub,
                        ),
                        controller:   controller.clubNameController,
                        validator: (String? val) {
                          if (val == null || val.isEmpty) {
                            return AppStrings.enterFullName;
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 25),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSize.sizeWidth(context) * 0.06,
                        ),
                        child: GooglePlacesAutoCompleteTextFormField(
                          style: TextStyle(color: Colors.white),
                          predictionsStyle: const TextStyle(
                            color: Colors.black,
                          ),
                          textEditingController:controller.addressController,
                          // _addressController,
                          googleAPIKey:
                          "AIzaSyB8lNsYi8H2935_nJ4pH5P6j9jzfm-NfQ4",
                          debounceTime: 400,
                          //countries: ["pk"],
                          // restrict to Pakistan
                          fetchCoordinates: true,
                          focusNode: controller.node2,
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
                      //   prefixIcon: CustomPrefixIcon(
                      //     iconPath: ImageAssets.kLocation,
                      //   ),
                      //   controller: _addressController,
                      //   validator: (String? val) {
                      //     if (val == null || val.isEmpty) {
                      //       return AppStrings.enterYourAddress;
                      //     }
                      //     return null;
                      //   },
                      // ),
                      SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 21),
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorManager.kAppBlackColor,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: ColorManager.kHintTextColor,
                            ),
                          ),
                          child: Obx(
                            () => ExpansionTile(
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
                                  controller.isExpanded.value
                                      ? Icons.keyboard_arrow_up
                                      : Icons.add_circle,
                                  color: ColorManager.primary,
                                ),
                              ),
                              onExpansionChanged: (expanded) {
                                controller.setExpanded(expanded);
                              },
                              children:
                                  controller.options.map((option) {
                                    return Obx(
                                      () => CheckboxListTile(
                                        dense: true,
                                        checkColor: ColorManager.kBlackColor,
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
                                        value: controller.selectedOptions
                                            .contains(option),
                                        onChanged: (bool? value) {
                                          controller.toggleOption(
                                            option,
                                            value ?? false,
                                          );
                                        },
                                        activeColor: ColorManager.primary,
                                      ),
                                    );
                                  }).toList(),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Club Images",
                              style: getmediumStyle(
                                color: ColorManager.kWhiteColor,
                                fontSize: 16,
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.delete,
                                size: 20,
                                color: ColorManager.kWhiteColor,
                              ),
                              onPressed: controller.toggleEditMode,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 05),
                      Obx(() {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: GridView.builder(
                            itemCount:
                                controller.networkImageUrls.length +
                                controller.selectedImages.length +
                                ((controller.networkImageUrls.length +
                                            controller.selectedImages.length) <
                                        3
                                    ? 1
                                    : 0),
                            // controller.networkImageUrls.length + (controller.networkImageUrls.length < 6 ? 1 : 0),
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  mainAxisSpacing: 8,
                                  crossAxisSpacing: 8,
                                  childAspectRatio: 1,
                                ),
                            itemBuilder: (context, index) {
                              final totalNetwork =
                                  controller.networkImageUrls.length;

                              if (index < totalNetwork) {
                                return Obx(
                                  () => Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              controller
                                                  .networkImageUrls[index],
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                          placeholder:
                                              (context, url) => Center(
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                    ),
                                              ),
                                          errorWidget:
                                              (context, url, error) => Icon(
                                                Icons.error,
                                                color: Colors.red,
                                              ),
                                        ),
                                      ),
                                      if (controller.isEditMode.value)
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: GestureDetector(
                                            onTap:
                                                () => controller.deleteImage(
                                                  index,
                                                ),
                                            child: CircleAvatar(
                                              radius: 12,
                                              backgroundColor:
                                                  ColorManager.primary,
                                              child: Icon(
                                                Icons.close,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              }
                              // ✅ Case 2: Local picked images
                              else if (index <
                                  totalNetwork +
                                      controller.selectedImages.length) {
                                final fileIndex = index - totalNetwork;
                                final fileImage =
                                    controller.selectedImages[fileIndex];
                                return Obx(
                                  () => Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.file(
                                          fileImage,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                        ),
                                      ),
                                      if (controller.isEditMode.value)
                                        Positioned(
                                          top: 4,
                                          right: 4,
                                          child: GestureDetector(
                                            onTap:
                                                () => controller.removeImage(
                                                  fileIndex,
                                                ),
                                            child: CircleAvatar(
                                              radius: 12,
                                              backgroundColor:
                                                  ColorManager.primary,
                                              child: Icon(
                                                Icons.close,
                                                size: 16,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                );
                              } else {
                                return GestureDetector(
                                  onTap: () {
                                    Utils.showImageSourceSheet(
                                      context: context,
                                      setFile: controller.addNewImage,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: ColorManager.kAppBlackColor,
                                      border: Border.all(
                                        color: ColorManager.primaryDark,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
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
                                            color: ColorManager.kHintTextColor,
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
                      SizedBox(height: 25),
                    ],
                  ),

                  /// Update button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 21),
                    child: CustomButton(
                      text: AppStrings.kUpdate,
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          controller.updateUserProfileInfo(context: context);
                        }
                      },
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
                                onSecondaryPressed:
                                    () => Navigator.pop(context),
                                onPrimaryPressed: () {
                                  Navigator.pop(context);
                                  showDialog(
                                    context: context,
                                    builder:
                                        (_) => CustomConfirmationDialog(
                                          icon: ImageAssets.kDeleteIcon,
                                          title: 'Account Deleted!',
                                          message:
                                              'Account deleted successfully.',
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
                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
