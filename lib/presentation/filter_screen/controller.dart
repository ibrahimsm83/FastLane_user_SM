import 'package:get/get.dart';

class FilterController extends GetxController {
  var selectedLocation = ''.obs;

  var selectedClubTypes = <String>[].obs;
  var selectedEntryType = ''.obs;

  void toggleClubType(String type) {
    if (selectedClubTypes.contains(type)) {
      selectedClubTypes.remove(type);
    } else {
      selectedClubTypes.add(type);
    }
  }

  void selectEntryType(String type) {
    selectedEntryType.value = type;
  }

  void resetFilters() {
    selectedClubTypes.clear();
    selectedEntryType.value = '';
  }
}
