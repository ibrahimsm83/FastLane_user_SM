import 'package:get/get.dart';

class FilterController extends GetxController {

  String googleApiKey="AIzaSyCN-orHhvX_VLrGkgwqrfU1RDUaSlyHUj0";
  // String googleApiKey="AIzaSyCymmgkhB3C_TdQc44guNOCufsGtqQe7U4";//Amarsidy map api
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
