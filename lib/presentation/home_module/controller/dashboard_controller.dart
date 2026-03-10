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

  Future<void> ticketStatusUpdate(BuildContext context,int purchaseId) async {
    try {
      // API call
      final response = await _networkManager.putRequest(
        'event/ticket_status_update/${purchaseId}', // <-- API endpoint
        withAuth: true, // Auth required if token check hoti hai
      );

      if (response.data['status'] == 1) {
        // SharedPreferences clear
        GetToast.show("Success", responce: response);
        showDialog(
          context: context,
          builder: (_) => CustomConfirmationDialog(
            icon: ImageAssets.kCheckIcon,
            title: 'Mark Attendance!',
            message: 'Attendance mark successfully done.',
            primaryButtonText: 'Ok',
            onPrimaryPressed: ()async  {
              Get.back();
              Get.back();
              // Get.find<MyEventsController>().fetchMyEventsList();
              // Optionally log out the user or redirect to login screen
              // Get.offAllNamed(AppRoutes.kDashboardScreen);
            },
          ),
        );

      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    }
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
