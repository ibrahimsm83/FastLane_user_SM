import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../export_fastilne_user.dart';
import '../model/attendence_model.dart';
import 'my_events_controller.dart';

class EventDetailsController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final Rx<EventDetails> eventDetails = EventDetails.empty().obs;
  List<Ticket>? tickets;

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

  Future<void> deleteAccount(BuildContext context,int eventId) async {
    try {
      // API call
      final response = await networkManager.deleteRequest(
        'event/event_delete/${eventId}', // <-- API endpoint
        withAuth: true, // Auth required if token check hoti hai
      );

      if (response.data['status'] == 1) {
        // SharedPreferences clear

        showDialog(
          context: context,
          builder: (_) => CustomConfirmationDialog(
            icon: ImageAssets.kDeleteIcon,
            title: 'Event Deleted!',
            message: 'Event deleted successfully.',
            primaryButtonText: 'Ok',
            onPrimaryPressed: ()async  {
              Get.back();
              Get.find<MyEventsController>().fetchMyEventsList();
              // Optionally log out the user or redirect to login screen
              Get.offAllNamed(AppRoutes.kDashboardScreen);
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




}
