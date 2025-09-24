

import 'package:get/get.dart';

import '../core/export_core.dart';
import '../export_fastilne_user.dart';

class SplashController extends GetxController {
  final NetworkManagers _networkManager = Get.find();
  final RxString imageBaseUrl = ''.obs;

  Rxn<UserData> userInfo = Rxn<UserData>();


  Future<bool> isUserLoggedIn() async {
    final token = await SharedPreferencesHelper.getAuthToken();
    final user = await SharedPreferencesHelper.getUserInfo();
    if (user != null) {
      userInfo.value = user;
    }
    return token != null && token.isNotEmpty;
  }

}