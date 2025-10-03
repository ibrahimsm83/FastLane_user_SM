import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final NetworkManagers _networkManager = Get.find();
  var currentIndex = 0.obs;
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex.value);
  }

  void changeTab(int index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);
  }

  void onPageChanged(int index) {
    currentIndex.value = index;
  }
  void viewAll() {
    changeTab(1);
  }

  Future<void> logout() async {
    try {
      final response = await _networkManager.getRequest(
        'user/logout',
        withAuth: true,
      );
      if (response.data['status'] == 1 && response.data['data'] != null) {
        await SharedPreferencesHelper.deleteAuthToken();
        await SharedPreferencesHelper.deleteUserId();
        await SharedPreferencesHelper.deleteUserInfo();
        // await SharedPreferencesHelper.clearAll();
        Get.offAllNamed(AppRoutes.kLogin);
      }
    } catch (e) {
      debugPrint("App Info Load Error: $e");
    }
  }
}
