import 'package:get/get.dart';
import '../core/export_core.dart';
import '../export_fastilne_user.dart';
import '../utils/toast_service.dart';

class NotificationController extends GetxController {
  final NetworkManagers networkManager = Get.find();

  // final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = true.obs;
  var notificationList = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotificationList(); // Fetch data when controller is initialized
  }

  Future<void> fetchNotificationList() async {
    isLoading.value = true;
    try {
      final response = await networkManager.getRequest(
        'event/notifications_list',
        withLoader: false,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final data = response.data['data'] as List;
        notificationList.value =
            data.map((e) => NotificationModel.fromJson(e)).toList();
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    } finally {
      isLoading.value = false;
    }
  }

  void markAsRead(int notificationID) async {
    try {
      final response = await networkManager.postRequest(
        'event/notifications/$notificationID/read',
        withLoader: false,
        {},
      );

      if (response.data['status'] == 1) {
        final index = notificationList.indexWhere(
          (n) => n.id == notificationID,
        );
        if (index != -1) {
          final oldItem = notificationList[index];
          notificationList[index] = NotificationModel(
            id: oldItem.id,
            userId: oldItem.userId,
            eventId: oldItem.eventId,
            title: oldItem.title,
            message: oldItem.message,
            type: oldItem.type,
            isRead: 1,
            createdAt: oldItem.createdAt,
            updatedAt: oldItem.updatedAt,
            eventImage: oldItem.eventImage,
          );
        }
      } else {
        GetToast.show("Error", responce: response.data['message']);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    }
  }
}
