import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateEventController extends GetxController {
  var isFreeEntry = false.obs;

  void toggleEntry(bool freeSelected) {
    isFreeEntry.value = freeSelected;
  }


  RxList<File> selectedImages = <File>[].obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImages.add(File(pickedFile.path));
    }
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }

  // Reactive set of selected tiers
  var selectedTiers = <String>{}.obs;

  // For example, pricing & limits could be stored here
  var pricingMap = <String, String>{}.obs;
  var limitMap = <String, String>{}.obs;

  void toggleTier(String tier, bool selected) {
    if (selected) {
      selectedTiers.add(tier);
    } else {
      selectedTiers.remove(tier);
    }
  }

  void setPricing(String tier, String pricing) {
    pricingMap[tier] = pricing;
  }

  void setLimit(String tier, String limit) {
    limitMap[tier] = limit;
  }


}
