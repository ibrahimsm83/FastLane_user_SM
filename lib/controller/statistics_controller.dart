import 'package:get/get.dart';
import '../export_fastilne_user.dart';

class StatisticsController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final Rx<EventStats> eventStats = EventStats.empty().obs;

  // final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = true.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  // }

  void fetchEventStatusDetails(int eventId) async {
    isLoading.value = true;
    try {
      final response = await networkManager.getRequest(
        'event/statistics/$eventId',
      );
      if (response.data['status'] == 1 && response.data['data'] != null) {
        eventStats.value = EventStats.fromJson(response.data['data']);
        print(eventStats.value);
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    } finally {
      isLoading.value = false;
    }
  }
}
