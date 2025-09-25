import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../export_fastilne_user.dart';

class ForgotPasswordController extends GetxController {
  final NetworkManagers networkManager = Get.find();

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void sentOTP() async {
    if (formKey.currentState!.validate()) {
      // Get.toNamed(AppRoutes.kOtpVerifyScreen);
      final data = {
        'user_email': emailController.text.trim(),
      };
      // TODO: Call API here
      try {
        final response = await networkManager.postRequest(
          '/user/forgot_password',
          data, // Convert model to JSON
        );

        if (response.data['status'] == 1 && response.data['data'] != null) {
          await SharedPreferencesHelper.saveUserId(response.data['data']["id"]);
          Get.toNamed(AppRoutes.kOtpVerifyScreen);

          // Show success message
          GetToast.show('Success', responce: response);
        } else {
          // Handle API error response
          GetToast.show("Error", responce: response);
        }
      } catch (e) {
        GetToast.show(
          "Error",
          e: e,
        );
      }

      clearFields();
    }
  }

  ///Verify Otp
  void verifyOTP({
    required int otpCode,
  }) async {
    //id,user_verified_code,type,user_device_type,user_device_token

    final data = {
      'id': await SharedPreferencesHelper.getUserId(),
      'user_verified_code': otpCode,
      'type': "forgot",
      'user_device_type': Platform.isIOS ? 'ios' : 'android',
      'user_device_token': await SharedPreferencesHelper.getDeviceToken(),
    };
    // TODO: Call API here
    try {
      final response = await networkManager.postRequest(
        '/user/user_verification_code',
        data, // Convert model to JSON
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final userInfo = UserData.fromJson(response.data['data']);
        // Save userInfo in SharedPreferences
        await SharedPreferencesHelper.saveUserInfo(userInfo);

        // Save auth token separately (optional but useful for API headers)
        if (userInfo.authorization != null) {
          await SharedPreferencesHelper.saveAuthToken(userInfo.authorization!);
        }

        Get.toNamed(
          AppRoutes.kChangeOrResetPasswordScreen,
          arguments: {'isChangePassword': false},
        );

        // Show success message
        GetToast.show('Success', responce: response);
      } else {
        // Handle API error response
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show(
        "Error",
        e: e,
      );
    }
  }

  /// Resent Otp
  void resendOTP() async {
    //id,user_verified_code,type,user_device_type,user_device_token

    final data = {
      'id': await SharedPreferencesHelper.getUserId(),
    };
    // TODO: Call API here
    try {
      final response = await networkManager.postRequest(
        '/user/re_send_code',
        data, // Convert model to JSON
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        // Show success message
        GetToast.show('Success', responce: response);
      } else {
        // Handle API error response
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show(
        "Error",
        e: e,
      );
    }
  }

  ///Reset/Update Password
  void updatePassword({
    String? oldPassword, // Optional for reset
    required bool isChangePassword, // Optional for reset
    required String newPassword}) async {

    // Prepare query parameters
    final Map<String, dynamic> queryParams = {
      'user_new_password': newPassword,
    };

    // Only add old password if provided
    if (oldPassword != null && oldPassword.isNotEmpty) {
      queryParams['user_old_password'] = oldPassword;
    }

    // TODO: Call API here
    try {
      final response = await networkManager.putRequest(
        '/user/update_password',
        isMultipart: true,
        query:queryParams,
        // Convert model to JSON
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        ///Get user info from sharedPreference
        final user = await SharedPreferencesHelper.getUserInfo();

         if (user != null) {
           Get.offAllNamed(AppRoutes.kDashboardScreen);
         }
        //   if (user.userIsProfileComplete ?? false) {
        //     Get.offAllNamed(AppRoutes.kDashboardScreen);
        //   } else {
        //     Get.offAllNamed(AppRoutes.kDateOfBirthAndGenderScreen);
        //   }
        // }
        // Show success message
        GetToast.show('Success', responce: response);
      } else {
        // Handle API error response
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show(
        "Error",
        e: e,
      );
    }
  }

  void clearFields() {
    emailController.clear();
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
