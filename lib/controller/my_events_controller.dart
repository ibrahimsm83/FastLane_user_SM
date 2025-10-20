
import 'package:get/get.dart';
import '../core/export_core.dart';
import '../export_fastilne_user.dart';
import '../utils/toast_service.dart';

class MyEventsController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  // final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = true.obs;
  var myEventsList = <EventListModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMyEventsList(); // Fetch data when controller is initialized
  }

  Future<void> fetchMyEventsList() async {
    isLoading.value = true;
    try {
      final response = await networkManager.getRequest('event/my_events',
        withLoader: false,
      );


      if (response.data['status'] == 1 && response.data['data'] != null) {
        final data = response.data['data'] as List;
        myEventsList.value = data.map((e) => EventListModel.fromJson(e)).toList();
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