

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/export_core.dart';
import '../export_fastilne_user.dart';

class SplashController extends GetxController {
  final NetworkManagers _networkManager = Get.find();
  final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = false.obs; // ✅ Add this

  Rxn<UserData> userInfo = Rxn<UserData>();


  Future<bool> isUserLoggedIn() async {
    final token = await SharedPreferencesHelper.getAuthToken();
    final user = await SharedPreferencesHelper.getUserInfo();
    if (user != null) {
      userInfo.value = user;
    }
    return token != null && token.isNotEmpty;
  }


  Future<void> fetchAppInfo(BuildContext context) async {
    try {
      isLoading.value = true;
      final response = await _networkManager
          .getRequest('user/project_env/Abcd@1234', withAuth: false,
        withLoader: false,
      );
      if (response.data['status'] == 1 && response.data['data'] != null) {
        final appInfo = AppInfoModel.fromJson(response.data['data']);
        imageBaseUrl.value = appInfo.appImageUrl ?? '';
        await SharedPreferencesHelper.saveAppInfo(appInfo);

      }
      // You can optionally cache it here using SharedPreferences
    } catch (e) {
      debugPrint("App Info Load Error: $e");
    }
    finally {
      isLoading.value = false; // ✅ stop loader
    }
  }

}