import 'package:get/get.dart';
import '../export_fastilne_user.dart';

class EventDetailsController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final Rx<EventDetails> eventDetails = EventDetails.empty().obs;
  // final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
  }

  void fetchEventDetails(int eventId) async {
    isLoading.value = true;
    try {
      final response = await networkManager.getRequest(
        'event/event/$eventId/detail',
      );
      if (response.data['status'] == 1 &&
          response.data['data'] != null &&
          (response.data['data'] as List).isNotEmpty) {
        final firstData = response.data['data'][0];
        eventDetails.value = EventDetails.fromJson(firstData);

        print(eventDetails.value);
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
