import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;
import 'splash_controller.dart';
import '../core/export_core.dart';
import '../export_fastilne_user.dart';

class EditClubProfileController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final splashController = Get.find<SplashController>();
  var isExpanded = false.obs;
  var isEditMode = false.obs;
  var selectedAddress = ''.obs;
  final RxBool isLoading = true.obs;
  var selectedOptions = <String>{}.obs;
  var networkImageUrls = <String>[].obs;
  RxList<File> selectedImages = <File>[].obs;

  /// LatLng
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;


  /// Text Controllers
  late TextEditingController clubNameController;
  late TextEditingController phoneNumberController;
  late TextEditingController emailController;
  late TextEditingController addressController;

  /// Focus Nodes
  final FocusNode node0 = FocusNode();
  final FocusNode node1 = FocusNode();
  final FocusNode node2 = FocusNode();
  // final FocusNode node3 = FocusNode();


  @override
  void onInit() {
    super.onInit();
    _loadInitialImages();
    // Initialize controllers with existing user info
    clubNameController = TextEditingController(
      text: splashController.userInfo.value?.userName ?? '',
    );
    phoneNumberController = TextEditingController(
      text: splashController.userInfo.value?.userPhone ?? '',
    );
    emailController = TextEditingController(
      text: splashController.userInfo.value?.userEmail ?? '',
    );
    addressController = TextEditingController(
      text: splashController.userInfo.value?.userAddress ?? '',
    );

    /// Set Club type
    setInitialClubTypes(splashController.userInfo.value?.userClubType ?? []);

    latitude.value = double.tryParse(
      splashController.userInfo.value?.userLatitude?.toString() ?? '0.0',
    ) ??
        0.0;
    longitude.value = double.tryParse(
      splashController.userInfo.value?.userLongitude?.toString() ?? '0.0',
    ) ??
        0.0;
  }

  @override
  void onClose() {
    clubNameController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    addressController.dispose();
    // node0.dispose();
    // node1.dispose();
    // node2.dispose();
    //  node3.dispose();
    super.onClose();
  }


  /// Update when suggestion clicked
  void setAddress(String address, {double? lat, double? lng}) {
    addressController.text = address;
    addressController.selection = TextSelection.fromPosition(
      TextPosition(offset: addressController.text.length),
    );
    selectedAddress.value = address;
    if (lat != null && lng != null) {
      latitude.value = lat;
      longitude.value = lng;
    }
  }

  final List<String> options = [
    'Night Club',
    'Lounge',
    'Pub',
    'Bar',
    'BLive Music Venue',
    'Beach/Pool Club',
  ];

  void toggleOption(String option, bool selected) {
    if (selected) {
      selectedOptions.add(option);
    } else {
      selectedOptions.remove(option);
    }
  }

  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
  }

  /// yahan splashController ki list set karni hai
  void setInitialClubTypes(List<String>? clubTypes) {
    if (clubTypes != null && clubTypes.isNotEmpty) {
      selectedOptions
        ..clear()
        ..addAll(clubTypes.where((type) => options.contains(type)));
    }
  }

  void setExpanded(bool expanded) {
    isExpanded.value = expanded;
  }

  Future<void> _loadInitialImages() async {
    final splash = Get.find<SplashController>();
    final baseUrl = splash.imageBaseUrl.value;

    // final imageUrls = profile?.media ?? [];
    final imageUrls = splashController.userInfo.value?.userImages ?? [];

    if (imageUrls.isEmpty) return;

    for (final url in imageUrls) {
      try {
        final fullUrl = url.startsWith('http') ? url : '$baseUrl/$url';
        networkImageUrls.add(fullUrl);
      } catch (e) {
        print("Error processing image URL: $url → $e");
      }
    }
  }

  void deleteImage(int index) {
    if (index < networkImageUrls.length) {
      final fullUrl = networkImageUrls[index];

      // Base URL remove
      final baseUrl = Get.find<SplashController>().imageBaseUrl;
      // final relativeUrl = fullUrl.replaceFirst(baseUrl, '');
      final relativeUrl = fullUrl
          .replaceFirst(
            '${Get.find<SplashController>().imageBaseUrl}/',
            '',
          ) // base URL remove
          .replaceFirst(RegExp(r'^/'), ''); // agar starting me / ho to hata de
      // Pehle UI se remove
      networkImageUrls.removeAt(index);

      // API call with rollback
      removeMedia(
        relativeUrl,
        onFailure: () {
          // Rollback (image wapas add)
          networkImageUrls.insert(index, fullUrl);
        },
      );
    }
  }

  ///Remove Api
  void removeMedia(String imageUrl, {VoidCallback? onFailure}) async {
    try {
      isLoading.value = true;

      final response = await networkManager.deleteRequest(
        'user/remove_media?filename=$imageUrl',
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        print("Image removed successfully: $imageUrl");
        await fetchProfileDetails(
          Get.find<SplashController>().userInfo.value!.id,
        );
      } else {
        GetToast.show("Error", responce: response.data['message']);
        if (onFailure != null) onFailure();
      }
    } catch (e) {
      GetToast.show("Error", responce: e.toString());
      if (onFailure != null) onFailure();
    } finally {
      isLoading.value = false;
    }
  }

  void addNewImage(File file) {
    if (selectedImages.length + networkImageUrls.length < 3) {
      selectedImages.add(file);
    } else {
      Get.snackbar("Limit Reached", "You can upload maximum 3 images");
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
    }
  }

  /// Profile Details Api
  Future<void> fetchProfileDetails(int userID) async {
    try {
      final response = await networkManager.getRequest(
        'user/profile_detail',
        withAuth: true,
        query: {'user_id': userID},
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final userInfo = UserData.fromJson(response.data['data']);
        // GetToast.show('Success', responce: response);
        await SharedPreferencesHelper.saveUserInfo(userInfo);
        Get.find<SplashController>().userInfo.value = userInfo;
        if (response.data['status'] == 1) {
          print("Profile updated successfully");
        } else {
          GetToast.show("Error", responce: response.data['message']);
        }
      }
    } catch (e) {
      GetToast.show("Error", responce: e.toString());
    }
  }

  ///Update Api
  Future<void> updateUserProfileInfo({
    required BuildContext context,
  }) async {
    try {
      final original = splashController.userInfo.value!;
      Map<String, dynamic> updateData = {};

      // Compare fields
      if (clubNameController.text.trim() != (original.userName ?? "")) {
        updateData['user_name'] = clubNameController.text.trim();
      }
      if (emailController.text.trim() != (original.userEmail ?? "")) {
        updateData['user_email'] = emailController.text.trim();
      }
      if (phoneNumberController.text.trim() != (original.userPhone ?? "")) {
        updateData['user_phone'] = phoneNumberController.text.trim();
      }
      if (addressController.text.trim() != (original.userAddress ?? "")) {
        updateData['user_address'] = addressController.text.trim();
      }
      if (selectedOptions.toList().toString() != (original.userClubType?.toString() ?? "")) {
        updateData['user_club_type[]'] = selectedOptions.toList();
      }
      // ✅ New
      final lat1 = latitude.value;
      final lat2 = double.tryParse(original.userLatitude?.toString() ?? '') ?? 0.0;

      final lng1 = longitude.value;
      final lng2 = double.tryParse(original.userLongitude?.toString() ?? '') ?? 0.0;

      const eps = 0.000001; // floating precision tolerance

      if ((lat1 - lat2).abs() > eps || (lng1 - lng2).abs() > eps) {
        updateData['user_latitude'] = lat1;
        updateData['user_longitude'] = lng1;
      }

      // Images → only if user added new ones
      if (selectedImages.isNotEmpty) {
        List<dio.MultipartFile> multipartImages = [];
        for (var img in selectedImages) {
          multipartImages.add(
            await dio.MultipartFile.fromFile(
              img.path,
              filename: img.path.split('/').last,
            ),
          );
        }
        updateData['user_image[]'] = multipartImages;
      }

      // Agar kuch bhi change nahi hua
      if (updateData.isEmpty) {
        Get.snackbar("No Changes", "You have not updated any field.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

        return;
      }


      final formData = dio.FormData.fromMap(updateData);

      isLoading.value = true;
      final response = await networkManager.postRequest(
        'user/update_profile', // 👈 yahan update ka API endpoint use karo
        formData,
        isMultipart: true,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final userInfo = UserData.fromJson(response.data['data']);
        await SharedPreferencesHelper.saveUserInfo(userInfo);
        splashController.userInfo.value = userInfo;

        showDialog(
          context: context,
          builder: (_) => CustomConfirmationDialog(
            icon: ImageAssets.kCheckIcon,
            title: 'Profile Updated!',
            message: 'Profile updated successfully.',
            primaryButtonText: 'Ok',
            onPrimaryPressed: () {
              Get.back();
              Future.delayed(Duration(milliseconds: 300), () {
                Get.offAllNamed(AppRoutes.kDashboardScreen);
              });
            },
          ),
        );
      } else {
        GetToast.show("Error", responce: response.data['message']);
      }
    } catch (e) {
      GetToast.show("Error", responce: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  ///Delete Account
  Future<void> deleteAccount(BuildContext context) async {
    try {
      // API call
      final response = await networkManager.deleteRequest(
        'user/delete_account', // <-- API endpoint
        withAuth: true, // Auth required if token check hoti hai
      );
      if (response.data['status'] == 1) {
        showDialog(
          context: context,
          builder:
              (_) => CustomConfirmationDialog(
            icon: ImageAssets.kDeleteIcon,
            title: "Account Deleted!",
            message: response.data['message'],//'Account deleted successfully.',
            primaryButtonText: 'Ok',
            onPrimaryPressed: () async{
              await SharedPreferencesHelper.clearAll();
                    Get.back();
              Future.delayed(Duration(milliseconds: 300), () {
                Get.offAllNamed(AppRoutes.kLogin);// Then go back to previous screen
              });
            },
          ),
        );
        // Success toast
        //GetToast.show('Account deleted successfully');
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    }
  }

}
