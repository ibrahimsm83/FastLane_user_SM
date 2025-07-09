import 'package:fastline_user/export_fastilne_user.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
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
}
