import 'dart:io';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../export_fastilne_user.dart';

class LoginController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final splashController = Get.find<SplashController>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final rememberMe = false.obs;

  // final formKey = GlobalKey<FormState>();

  void toggleRememberMe(bool? val) {
    if (val != null) rememberMe.value = val;
  }

  void formatEmail() {
    emailController.text = emailController.text.replaceAll(" ", "");
  }

  @override
  void onInit() {
    _loadSavedCredentials();
    super.onInit();
  }

  void _loadSavedCredentials() async {
    final isSaved = await SharedPreferencesHelper.isRemembered();
    if (isSaved) {
      rememberMe.value = true;
      emailController.text = await SharedPreferencesHelper.getSavedEmail() ?? '';
      passwordController.text = await SharedPreferencesHelper.getSavedPassword() ?? '';
    }
  }

  ///Login
  void login(GlobalKey<FormState> formKey) async {
    if (formKey.currentState!.validate()) {
      final data = {
        'user_email': emailController.text.trim(),
        'user_password': passwordController.text.trim(),
        'user_device_type': Platform.isIOS ? 'ios' : 'android',
        'user_device_token': await SharedPreferencesHelper.getDeviceToken(),
      };
      try {
        final response = await networkManager.postRequest(
          withAuth: false,
          '/user/user_login',
          data, // Convert model to JSON
        );

        if (response.data['status'] == 1 && response.data['data'] != null) {
          await  fetchAppInfo();
          if (rememberMe.value) {
            await SharedPreferencesHelper.saveRememberMeCredentials(
              emailController.text.trim(),
              passwordController.text.trim(),
            );
          } else {
            await SharedPreferencesHelper.clearRememberMeCredentials();
          }

          final userInfo = UserData.fromJson(response.data['data']);
          // Save userInfo in SharedPreferences
          splashController.userInfo.value=userInfo;
          await SharedPreferencesHelper.saveUserInfo(userInfo);
          await SharedPreferencesHelper.saveUserId(userInfo.id);
          if (userInfo.authorization != null) {
            await SharedPreferencesHelper.saveAuthToken(
                userInfo.authorization!);
          }
          Get.offAllNamed(AppRoutes.kDashboardScreen);
          // if (userInfo.userIsProfileComplete ?? false) {
          //
          // } else {
          //   Get.offAllNamed(AppRoutes.kDateOfBirthAndGenderScreen);
          // }

          // Show success message
          // GetToast.show('Success', responce: response);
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
  }

  Future<void> fetchAppInfo() async {
    try {
      final response = await networkManager
          .getRequest('user/project_env/Abcd@1234', withAuth: false);
      if (response.data['status'] == 1 && response.data['data'] != null) {
        final appInfo = AppInfoModel.fromJson(response.data['data']);
        await SharedPreferencesHelper.saveAppInfo(appInfo);
      }
      // You can optionally cache it here using SharedPreferences
    } catch (e) {
      debugPrint("App Info Load Error: $e");
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
