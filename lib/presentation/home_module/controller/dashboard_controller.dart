import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final NetworkManagers _networkManager = Get.find();
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void navigateToFilter(String filterName) {
    // e.g. you can use this to navigate to filter results
    // Get.toNamed('/filterResults', arguments: {"filter": filterName});
    Get.toNamed(AppRoutes.kAllClubsAndEventsScreen,);
  }

  void viewAll(String section) {
    Get.toNamed(AppRoutes.kAllClubsAndEventsScreen,
        //arguments: {"section": section}
    );
  }


  Future<void> logout() async {
    try {
      final response = await _networkManager
          .getRequest('user/logout', withAuth: true);
      if (response.data['status'] == 1 && response.data['data'] != null) {
        // await SharedPreferencesHelper.deleteAuthToken();
        // await SharedPreferencesHelper.deleteUserId();
        // await SharedPreferencesHelper.deleteUserInfo();
        await SharedPreferencesHelper.clearAll();
        Get.offAllNamed(AppRoutes.kLogin);
      }
    } catch (e) {
      debugPrint("App Info Load Error: $e");
    }
  }

}
