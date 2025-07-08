import 'package:fastline_user/presentation/events_details_screen/model.dart';
import 'package:get/get.dart';

import '../../export_fastilne_user.dart';

class EventDetailsController extends GetxController {
  var isLoading = false.obs;
  var event = Rxn<EventDetailsModel>(); // Rxn for nullable

  Future<void> fetchEventById(String eventId) async {
    try {
      isLoading.value = true;

      // Simulate API call
      await Future.delayed(Duration(milliseconds:500)); // simulate delay

      // Replace with your real API response
      event.value = EventDetailsModel(
        id: eventId,
        name: 'Oliver Tree',
        location: 'Budapest, Hungary',
        price: 45.90,
        imageUrl: ImageAssets.kClub1,
        isFavorite: false,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleFavorite() {
    if (event.value != null) {
      event.value!.isFavorite.toggle();
    }
  }
}
