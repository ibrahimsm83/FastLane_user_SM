

import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileDetailsController extends GetxController {
  final NetworkManagers _networkManager = Get.find();
  final splashController = Get.find<SplashController>();
  final RxBool isLoading = false.obs;


  late int userId;



  // @override
  // void onInit() {
  //   super.onInit();
  // }

  void setUserId(int id) {
    userId = id;
    profileDetails(); // fetch when userId is set
    // viewProfile();
  }

  Future<void> profileDetails({int? userID}) async {
    isLoading.value = true;
    try {
      final response = await _networkManager.getRequest(
        'user/profile_detail',
        withAuth: true,
        query: {
          'user_id': userID??userId,
        },
      );
      if (response.data['status'] == 1 && response.data['data'] != null) {
        // final appInfoModel = await SharedPreferencesHelper.getAppInfo();
        // if (appInfoModel != null) {
        //   imageBaseUrl.value = appInfoModel.appImageUrl ?? '';
        // }
        // userProfileMap.value = response.data['data']['user_profile'] ?? {};
         final userDetails = UserData.fromJson(response.data['data']);
        // print("------user Details ----screen---1-----${userDetails.userProfile!.media}");
        // userInfo.value = userDetails;
         splashController.userInfo.value=userDetails;
        // print("------user Details ----screen---2-----${userInfo.value}");

      }
    } catch (e) {
      debugPrint("Profile Detail Fetch Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

}