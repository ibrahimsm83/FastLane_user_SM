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
  final isAppleLoading = false.obs;
  final isGoogleLoading = false.obs;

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
  /*

  /// 🟢 Sign in With Google
  Future<void> signInWithGoogle() async {
    try {
      isGoogleLoading.value = true; // same loader UI

      final user = await GoogleSignIn.instance.authenticate();

      if (user == null) {
        isGoogleLoading.value = false;
        return; // user canceled login
      }


      final googleEmail = user.email;
      final googleName = user.displayName ?? "";
      final googleId = user.id;

      // Step 2: Backend ko payload send
      final data = {
        "user_social_token": googleId,
        "user_name": googleName,
        "user_email": googleEmail,
        "user_profile_type": "user",
        "user_social_type": "google",
        "user_device_type": Platform.isIOS ? "ios" : "android",
        "user_device_token": await SharedPreferencesHelper.getDeviceToken(),
      };
      final response = await networkManager.postRequest(
        withAuth: false,
        '/user/user_social_login', // SAME API Apple jaisa
        data,
      );

      // Step 3: Backend response handle
      if (response.data['status'] == 1 && response.data['data'] != null) {
        await fetchAppInfo();

        final userInfo = UserData.fromJson(response.data['data']);
        splashController.userInfo.value = userInfo;

        await SharedPreferencesHelper.saveUserInfo(userInfo);
        await SharedPreferencesHelper.saveUserId(userInfo.id);
        if (userInfo.authorization != null) {
          await SharedPreferencesHelper.saveAuthToken(userInfo.authorization!);
        }

        if (response.data['message'] == "Login successfully") {
          Get.offAllNamed(AppRoutes.kDashboardScreen);
        } else {
          Get.toNamed(AppRoutes.kCompleteProfileScreen);
        }
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      print("Google Login Error: $e");
      // GetToast.show("Error", e: e);
      GetToast.show("Error", responce: e.toString());
    } finally {
      isGoogleLoading.value = false;
    }
  }
// 🍎 Sign in with Apple
  Future<void> signInWithApple() async {
    try {
      isAppleLoading.value = true;

      // Generate secure nonce
      final rawNonce = _generateNonce();
      final nonce = _sha256ofString(rawNonce);

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      print(credential);
      final appleEmail = credential.email ?? "";
      // final identityToken = credential.identityToken ?? "";
      final appleUserName = credential.givenName ?? "";
      final appleId = credential.userIdentifier ?? "";

      print(appleEmail);
      print(appleUserName);
      // print(identityToken);
      print(appleId);
      if (appleId.isEmpty) {
        GetToast.show("Error", responce: "Apple ID not found");
        return;
      }

      // Prepare payload for backend login/register
      final data = {
        "user_social_token": appleId,
        // "user_email": appleEmail,
        "user_name": appleUserName,
        "user_device_type": Platform.isIOS ? "ios" : "android",
        "user_social_type": "apple",
        "user_profile_type": "user",
        "user_device_token": await SharedPreferencesHelper.getDeviceToken(),
      };

      final response = await networkManager.postRequest(
        withAuth: false,
        '/user/user_social_login', // ✅ your API endpoint for Apple login
        data,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        await fetchAppInfo();

        final userInfo = UserData.fromJson(response.data['data']);
        splashController.userInfo.value = userInfo;

        await SharedPreferencesHelper.saveUserInfo(userInfo);
        await SharedPreferencesHelper.saveUserId(userInfo.id);

        if (userInfo.authorization != null) {
          await SharedPreferencesHelper.saveAuthToken(userInfo.authorization!);
        }
        if (response.data['message']=="Login successfully") {
          Get.offAllNamed(AppRoutes.kDashboardScreen);
        } else {
          Get.toNamed(AppRoutes.kCompleteProfileScreen);
        }
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (error) {
      debugPrint("Apple SignIn Error: $error");
      GetToast.show("Error", e: error);
    } finally {
      isAppleLoading.value = false;
    }
  }

*/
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
