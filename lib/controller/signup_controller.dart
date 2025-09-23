import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../export_fastilne_user.dart';

class SignupController extends GetxController {
  final NetworkManagers networkManager = Get.find();

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final clubNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final addressController = TextEditingController();
  // final userNameController = TextEditingController();

  /// Selected address ko observable rakho
  var selectedAddress = ''.obs;

  /// LatLng
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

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

  // FocusNodes
  final node = FocusNode();
  final node0 = FocusNode();
  final node1 = FocusNode();
  final node2 = FocusNode();
  final node3 = FocusNode();

  // Form key
  final formKey = GlobalKey<FormState>();

  // Club Types
  final options = [
    'Night Club',
    'Lounge',
    'Pub',
    'Bar',
    'BLive Music Venue',
    'Beach/Pool Club',
  ];

  var selectedOptions = <String>{}.obs;
  var isExpanded = false.obs;

  // Images
  var imagesList = <File>[].obs;

  // List<File>? images;

  // Loading state
  var isLoading = false.obs;

  // ========= VALIDATION =========

  @override
  void onClose() {
    addressController.dispose();
    super.onClose();
  }

  bool validateForm() => formKey.currentState!.validate();

  bool validateClubType() {
    if (selectedOptions.isEmpty) {
      Get.snackbar(
        "Error",
        "Please select at least one club type",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  bool validateImages() {
    if (imagesList.isEmpty) {
      Get.snackbar(
        "Error",
        "Please upload at least one image",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  bool validateAll() {
    if (!validateForm()) return false;
    if (!validateClubType()) return false;
    if (!validateImages()) return false;
    return true;
  }

  // ========= API CALL =========
  Future<void> signupUser() async {
    if (!validateAll()) return;
    //user_name,user_phone,user_email,user_password,user_address,user_latitude,user_longitude,user_profile_type,user_device_token,user_device_type,user_image[],user_club_type[]

    // isLoading.value = true;
    try {
    // Convert images to multipart
    List<dio.MultipartFile> multipartImages = [];
    for (var img in imagesList) {
      multipartImages.add(
        await dio.MultipartFile.fromFile(
          img.path,
          filename: img.path.split('/').last,
        ),
      );
    }
    // user_name,user_phone,user_email,user_password,user_address,user_latitude,user_longitude,user_profile_type,user_device_token,user_device_type,user_image[],user_club_type[]
    // print(userNameController.text.trim(),);
    print(emailController.text.trim(),);
    print(passwordController.text.trim(),);
    print(clubNameController.text.trim(),);
    print(phoneNumberController.text.trim(),);
    print(selectedAddress.trim(),);
    print(latitude.value);
    print(longitude.value);
    print(selectedOptions);
    print(multipartImages);
    // Create FormData
    final formData = dio.FormData.fromMap({
       'user_name': clubNameController.text.trim(),
      'user_email': emailController.text.trim(),
      'user_password': passwordController.text.trim(),
      // 'club_name': clubNameController.text.trim(),
      'user_phone': phoneNumberController.text.trim(),
      'user_address': selectedAddress.value,
      'user_latitude': latitude.value,
      'user_longitude': longitude.value,
      'user_club_type[]': selectedOptions.toList(),
      'user_device_type': Platform.isIOS ? "ios" : "android",
      'user_device_token': await SharedPreferencesHelper.getDeviceToken(),
      'user_profile_type': 'club',
      'user_image[]': multipartImages, // ✅ Multipart images
    });

    // final data = {
    //   'user_name': userNameController.text.trim(),
    //   'user_email': emailController.text.trim(),
    //   'user_password': passwordController.text.trim(),
    //   'club_name': clubNameController.text.trim(),
    //   'user_phone': phoneNumberController.text.trim(),
    //   'user_address': selectedAddress,
    //   'user_latitude': latitude.value,
    //   'user_longitude': longitude.value,
    //   'user_club_type[]': selectedOptions.toList(),
    //   'user_device_type': Platform.isIOS ?"ios":"android",//android and ios
    //   'user_device_token':  await SharedPreferencesHelper.getDeviceToken(),
    //   'user_profile_type': 'club',
    //   'user_image[]': imagesList
    //   // If backend accepts images, you might need multipart/form-data
    // };


      isLoading.value = true;
      print(formData.toString());
      final response = await networkManager.postRequest(
        'user/user_signup',
        formData,
        isMultipart: true,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {

        print(response);
        // Save auth token & user id
        SharedPreferencesHelper.saveAuthToken(response.data['data']['authorization'],);

        // SharedPreferencesHelper.saveUserId(response.data['data']['id']);

        // Navigate to next screen
        // Get.toNamed(AppRoutes.kDoYouHaveAnyDisabilityScreen);
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    } finally {
      isLoading.value = false;
      clear();
    }
  }

  // ========= Helpers =========
  void setCameraDocumentFile(File? file) {
    if (file != null) {
      imagesList.add(file);
      update();
    }
  }

  void removeImage(int index) {
    imagesList.removeAt(index);
    update();
  }

  void toggleClubType(String option, bool value) {
    if (value) {
      selectedOptions.add(option);
    } else {
      selectedOptions.remove(option);
    }
  }

  void clear() {
    emailController.clear();
    passwordController.clear();
    clubNameController.clear();
    phoneNumberController.clear();
    addressController.clear();
    // userNameController.clear();
  }
}
