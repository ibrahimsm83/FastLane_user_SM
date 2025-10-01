import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreateEventController extends GetxController {

  var ladiesFree = false.obs;
  var studentFriendly = false.obs;
  var isFreeEntry = false.obs; // false = Paid, true = Free


  // Form key for validation
  final formKey = GlobalKey<FormState>();

  // Text Controllers
  final eventNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();
  final startTimeController = TextEditingController();
  final endTimeController = TextEditingController();

  // Focus Nodes
  final node = FocusNode();
  final node1 = FocusNode();
  final node2 = FocusNode();
  final node3 = FocusNode();
  final node4 = FocusNode();


  // var isFreeEntry = false.obs;
  // Images
  var imagesList = <File>[].obs;


  void toggleEntry(bool freeSelected) {
    isFreeEntry.value = freeSelected;
  }


  RxList<File> selectedImages = <File>[].obs;

  // final ImagePicker _picker = ImagePicker();


  void setCameraDocumentFile(File? file) {
    if (file != null) {
      imagesList.add(file);
      update();
    }
  }

  void removeImage(int index) {
    imagesList.removeAt(index);
    update();
  }



  bool validateImages() {
    if (imagesList.isEmpty) {
      Get.snackbar(
        "Error",
        "Please upload at least one image",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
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



  // Date Picker
  Future<void> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      dateController.text = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
    }
  }

  // Time Picker
  Future<void> selectTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final formattedTime = picked.format(context);
      if (isStartTime) {
        startTimeController.text = formattedTime;
      } else {
        endTimeController.text = formattedTime;
      }
    }
  }

  // Validate & Save
  void saveEvent({required bool isEditEvent}) {
    if (!formKey.currentState!.validate()) {
      Get.snackbar("Validation Error", "Please fill all required fields.");
      return;
    }
  }
}
