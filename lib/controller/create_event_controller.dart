import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../core/network/network_managers.dart';
import '../export_fastilne_user.dart';
import 'my_events_controller.dart';

class CreateEventController extends GetxController {
  var ladiesFree = false.obs;
  var studentFriendly = false.obs;
  var isFreeEntry = false.obs; // false = Paid, true = Free
  // var perksMap = <String, List<String>>{}.obs; // ✅ perks per tier
  var perksMap = <String, List<String>>{}.obs;
  final NetworkManagers networkManager = Get.find();
  final MyEventsController myEventsController = Get.find();
  final DateFormat apiDateFormat = DateFormat("yyyy-MM-dd HH:mm");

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

  // RxList<File> selectedImages = <File>[].obs;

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

  // void setPerks(String tier, String perks) {
  //   if (perks.trim().isEmpty) return;
  //   // split by comma
  //   final list = perks.split(",").map((e) => e.trim()).toList();
  //   perksMap[tier] = list;
  // }
  void setPerks(String tier, String perks) {
    if (perks.trim().isEmpty) {
      // agar empty hua to pura clear kar do
      perksMap[tier] = [];
      return;
    }

    // split by comma
    final list = perks.split(",").map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    perksMap[tier] = list;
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
      final formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      dateController.text = formattedDate;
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

  // ✅ Validate & Save with extra checks
  void validateAndSaveEvent({required bool isEditEvent, required BuildContext context}) async {
    if (!formKey.currentState!.validate()) {
      // Get.snackbar("Validation Error", "Please fill all required fields.");
      return;
    }

    // ✅ Check image upload
    if (imagesList.isEmpty) {
      Get.snackbar(
        "Validation Error",
        "Please upload at least one image.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // ✅ If Paid Entry, ticket tiers required
    if (isFreeEntry.isFalse && selectedTiers.isEmpty) {
      Get.snackbar(
        "Validation Error",
        "Please select at least one ticket tier for Paid Entry.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Get.snackbar("Success", "Event saved successfully!",
    // );
    List<dio.MultipartFile> multipartImages = [];
    for (var img in imagesList) {
      multipartImages.add(
        await dio.MultipartFile.fromFile(
          img.path,
          filename: img.path.split('/').last,
        ),
      );
    }

    final startDateTime = combineDateAndTime(
      dateController.text.trim(),
      startTimeController.text.trim(),
    );

    final endDateTime = combineDateAndTime(
      dateController.text.trim(),
      endTimeController.text.trim(),
    );
    // ✅ Fields
    final Map<String, dynamic> fields = {
      'name': eventNameController.text.trim(),
      'start_datetime': startDateTime,
      'end_datetime': endDateTime,
      'description': descriptionController.text.trim(),
      'ladies_free': ladiesFree.value ? "1" : "0",
      'student_friendly': studentFriendly.value ? "1" : "0",
      'entry_type': isFreeEntry.value ? "free" : "paid",
    };
    fields['images[]'] = multipartImages;

    // ✅ Tickets
    int ticketIndex = 0;
    for (String tier in selectedTiers) {
      fields["tickets[$ticketIndex][tier]"] = tier.toLowerCase();
      fields["tickets[$ticketIndex][price]"] = pricingMap[tier] ?? "0";
      fields["tickets[$ticketIndex][limit]"] = limitMap[tier] ?? "0";
      // ✅ Multiple perks for this tier
      if (perksMap.containsKey(tier)) {
        for (var perk in perksMap[tier]!) {
          fields["tickets[$ticketIndex][perks][]"] =
          (fields["tickets[$ticketIndex][perks][]"] ?? [])..add(perk);
        }
      }
      ticketIndex++;
    }

    final formData = dio.FormData.fromMap(fields);

    final response = await networkManager.postRequest(
      'event/event_create',
      formData,
      isMultipart: true,
    );

    if (response.data['status'] == 1 && response.data['data'] != null) {
      final eventResponse = EventResponse.fromJson(response.data['data']);
      // Reset form after success
      resetForm();
      print(eventResponse);
      myEventsController.fetchMyEventsList();
      showDialog(
            context: context,
            builder: (_) => CustomConfirmationDialog(
              icon: ImageAssets.kCheckIcon,
              title: 'Successfully!',
              message: response.data['message'], //'Event has been created successfully.',
              primaryButtonText: 'Ok',
              onPrimaryPressed: () {

                Get.back();
              },
            ),
          );
    }

    // print("ibrahim----form data ---");
    for (var field in formData.fields) {
      print("${field.key}: ${field.value}");
    }

  }

  String combineDateAndTime(String date, String time) {
    try {
      // Parse the time
      final parsedTime = DateFormat("h:mm a").parse(time);

      // Format back in 24-hour
      final formattedTime = DateFormat("HH:mm").format(parsedTime);

      // Combine with date
      return "$date $formattedTime"; // e.g. 2025-10-10 18:45
    } catch (e) {
      print("Error parsing time: $e");
      return "$date $time";
    }
  }



  void resetForm() {
    // Text fields clear
    eventNameController.clear();
    descriptionController.clear();
    dateController.clear();
    startTimeController.clear();
    endTimeController.clear();

    // Observables clear
    ladiesFree.value = false;
    studentFriendly.value = false;
    isFreeEntry.value = false;

    // Images clear
    imagesList.clear();

    // Tickets clear
    selectedTiers.clear();
    pricingMap.clear();
    limitMap.clear();
    perksMap.clear();

    update();
  }
}
