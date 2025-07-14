import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditClubProfileController extends GetxController {
  var isExpanded = false.obs;
  var selectedOptions = <String>{}.obs;

  final List<String> options = [
    'Night Club',
    'Lounge',
    'Pub',
    'Bar',
    'BLive Music Venue',
    'Beach/Pool Club'
  ];

  void toggleOption(String option, bool selected) {
    if (selected) {
      selectedOptions.add(option);
    } else {
      selectedOptions.remove(option);
    }
  }

  void setExpanded(bool expanded) {
    isExpanded.value = expanded;
  }

  // 🔹 For Profile Avatar Image
  var profileImage = Rxn<File>();

  // 🔹 For Grid Images
  RxList<File> selectedImages = <File>[].obs;

  final ImagePicker _picker = ImagePicker();

  // 🔁 Unified Image Picker for both profile and grid
  Future<void> pickImage(ImageSource source, {bool forProfile = false}) async {
    final pickedFile = await _picker.pickImage(source: source, imageQuality: 75);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      if (forProfile) {
        profileImage.value = file;
      } else {
        if (selectedImages.length < 6) {
          selectedImages.add(file);
        }
      }
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
    }
  }
}
