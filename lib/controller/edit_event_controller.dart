import 'dart:io';
import 'package:fastline_user/controller/event_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart' as dio;
import '../export_fastilne_user.dart';


class TicketEditModel {
  int? ticketId;

  TextEditingController tierController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController limitController = TextEditingController();
  TextEditingController perksController = TextEditingController();

  TicketEditModel({
    this.ticketId,
    String? tier,
    String? price,
    int? limit,
    List<String>? perks,
  }) {
    tierController.text = tier ?? "";
    priceController.text = price ?? "";
    limitController.text = limit?.toString() ?? "";
    perksController.text = perks?.join(", ") ?? "";
  }
}


class EditEventController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  final EventDetailsController eventDetailsController = Get.find();
  final splashController = Get.find<SplashController>();

  ///Ticket
  RxList<TicketEditModel> tickets = <TicketEditModel>[].obs;


  // Form key for validation
  final formKey = GlobalKey<FormState>();
  final RxBool isLoading = true.obs;

  var networkImageUrls = <String>[].obs;
  RxList<File> selectedImages = <File>[].obs;
  var isEditMode = false.obs;

  late TextEditingController eventNameController;
  late TextEditingController descriptionController;
  late TextEditingController dateController;
  late TextEditingController startTimeController;
  late TextEditingController endTimeController;

  final FocusNode node0 = FocusNode();
  final FocusNode node1 = FocusNode();
  final FocusNode node2 = FocusNode();
  final FocusNode node3 = FocusNode();
  final FocusNode node4 = FocusNode();

  // 🔹 Variables to store initial values for comparison later
  String? initialDateValue;
  String? initialStartTimeValue;
  String? initialEndTimeValue;

  @override
  void onInit() {
    super.onInit();
    _loadInitialImages();
    loadTickets();   // 👈 yahan call kar do
    final event = eventDetailsController.eventDetails.value;

    eventNameController = TextEditingController(text: event.name);
    descriptionController = TextEditingController(text: event.description);
    // ✅ Parse and format date only if it's not null
    String formattedDate = '';
    if (event.startDatetime != null && event.startDatetime!.isNotEmpty) {
      try {
        final parsedDate = DateTime.parse(event.startDatetime!);
        formattedDate = DateFormat('yyyy-MM-dd').format(parsedDate);
      } catch (e) {
        formattedDate = '';
      }
    }
    dateController = TextEditingController(text: formattedDate);

    // ✅ Similarly handle start and end time
    startTimeController = TextEditingController(
      text:
          event.startDatetime != null && event.startDatetime!.isNotEmpty
              ? DateFormat(
                'hh:mm a',
              ).format(DateTime.parse(event.startDatetime!))
              : '',
    );

    endTimeController = TextEditingController(
      text:
          event.endDatetime != null && event.endDatetime!.isNotEmpty
              ? DateFormat('hh:mm a').format(DateTime.parse(event.endDatetime!))
              : '',
    );

    // ✅ Save initial values for comparison
    initialDateValue = dateController.text;
    initialStartTimeValue = startTimeController.text;
    initialEndTimeValue = endTimeController.text;
  }

  void loadTickets() {
    final apiTickets = eventDetailsController.eventDetails.value.tickets ?? [];
    tickets.clear();
    for (var t in apiTickets) {

      tickets.add(
        TicketEditModel(
          ticketId: t.id,
          tier: t.tier,
          price: t.price,
          limit: t.limit,
          perks: t.perks,
        ),
      );
    }
  }



  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
  }

  Future<void> _loadInitialImages() async {
    networkImageUrls.clear();
    final splash = Get.find<SplashController>();
    final baseUrl = splash.imageBaseUrl.value;

    // final imageUrls = profile?.media ?? [];
    final imageUrls = eventDetailsController.eventDetails.value.images??[];


    if (imageUrls.isEmpty) return;

    for (final url in imageUrls) {
      try {
        final fullUrl = url.startsWith('http') ? url : '$baseUrl/$url';
        networkImageUrls.add(fullUrl);
      } catch (e) {
        print("Error processing image URL: $url → $e");
      }
    }
  }

  void deleteImage(int index) {
    if (index < networkImageUrls.length) {
      final fullUrl = networkImageUrls[index];

      // Base URL remove
      final relativeUrl = fullUrl
          .replaceFirst(
            '${Get.find<SplashController>().imageBaseUrl}/',
            '',
          ) // base URL remove
          .replaceFirst(RegExp(r'^/'), ''); // agar starting me / ho to hata de
      // Pehle UI se remove
      networkImageUrls.removeAt(index);

      // API call with rollback
      removeMedia(
        eventDetailsController.eventDetails.value.id ?? -1,
        relativeUrl,

        onFailure: () {
          // Rollback (image wapas add)
          networkImageUrls.insert(index, fullUrl);
        },
      );
    }
  }

  ///Remove Api
  void removeMedia(
    int eventId,
    String imageUrl, {
    VoidCallback? onFailure,
  }) async {
    try {
      isLoading.value = true;

      final response = await networkManager.deleteRequest(
        'event/remove_event_image?event_id=$eventId&filename=$imageUrl',
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        print("Image removed successfully: $imageUrl");
      } else {
        GetToast.show("Error", responce: response.data['message']);
        if (onFailure != null) onFailure();
      }
    } catch (e) {
      GetToast.show("Error", responce: e.toString());
      if (onFailure != null) onFailure();
    } finally {
      isLoading.value = false;
    }
  }

  void addNewImage(File file) {
    if (selectedImages.length + networkImageUrls.length < 3) {
      selectedImages.add(file);
    } else {
      Get.snackbar("Limit Reached", "You can upload maximum 3 images");
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
    }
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

  ///Update Event Api
  Future<void> updateEvent(BuildContext context) async {
    try {
      final event = eventDetailsController.eventDetails.value;

      Map<String, dynamic> updateData = {};

      // Compare and add changed fields only
      if (eventNameController.text.trim() != (event.name ?? "")) {
        updateData['name'] = eventNameController.text.trim();
      }
      if (descriptionController.text.trim() != (event.description ?? "")) {
        updateData['description'] = descriptionController.text.trim();
      }

      bool isDateChanged = dateController.text != initialDateValue;
      bool isStartTimeChanged =
          startTimeController.text != initialStartTimeValue;
      bool isEndTimeChanged = endTimeController.text != initialEndTimeValue;

      if (isDateChanged || isStartTimeChanged || isEndTimeChanged) {
        print("User updated date or time");
        final startDateTime = combineDateAndTime(
          dateController.text.trim(),
          startTimeController.text.trim(),
        );
        final endDateTime = combineDateAndTime(
          dateController.text.trim(),
          endTimeController.text.trim(),
        );

        // ✅ Validation check
        if (endDateTime!.isBefore(startDateTime!)) {
          Get.snackbar(
            "Validation Error",
            "End time must be after Start time.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }
        updateData['start_datetime'] = DateFormat(
          "yyyy-MM-dd HH:mm",
        ).format(startDateTime!);
        updateData['end_datetime'] = DateFormat(
          "yyyy-MM-dd HH:mm",
        ).format(endDateTime!); //endDateTime;
      }

      // ✅ Images (if new ones are picked)
      if (selectedImages.isNotEmpty) {
        List<dio.MultipartFile> multipartImages = [];
        for (var img in selectedImages) {
          multipartImages.add(
            await dio.MultipartFile.fromFile(
              img.path,
              filename: img.path.split('/').last,
            ),
          );
        }
        updateData['images[]'] = multipartImages;
      }

      // If nothing changed
      if (updateData.isEmpty) {
        Get.snackbar(
          "No Changes",
          "You have not updated any field.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      final formData = dio.FormData.fromMap(updateData);
      isLoading.value = true;
      final response = await networkManager.postRequest(
        'event/event_update/${event.id}',
        formData,
        isMultipart: true,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        showDialog(
          context: context,
          builder:
              (_) => CustomConfirmationDialog(
                icon: ImageAssets.kCheckIcon,
                title: 'Event Updated!',
                message: 'Event updated successfully.',
                primaryButtonText: 'Ok',
                onPrimaryPressed: () {
                  Get.back();
                  Future.delayed(const Duration(milliseconds: 300), () {
                    Get.offAllNamed(AppRoutes.kDashboardScreen);
                  });
                },
              ),
        );
      } else{
        GetToast.show("Error", responce: response.data['message']);
      }
    } catch (e) {
       GetToast.show("Error",e:e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  DateTime? combineDateAndTime(String date, String time) {
    try {
      // Date format from your dateController (assume yyyy-MM-dd)
      final parsedDate = DateFormat("yyyy-MM-dd").parse(date);

      // Parse time (e.g. "6:45 PM")
      final parsedTime = DateFormat("h:mm a").parse(time);

      return DateTime(
        parsedDate.year,
        parsedDate.month,
        parsedDate.day,
        parsedTime.hour,
        parsedTime.minute,
      );
    } catch (e) {
      print("Error parsing date/time: $e");
      return null;
    }
  }

  ///Update Tickets Method
  Future<void> updateSingleTicket(int index) async {

    final ticket = tickets[index];

    final perksList = ticket.perksController.text
        .split(",")
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final Map<String, dynamic> queryParams = {
      "tier": ticket.tierController.text.trim(),
      "price": ticket.priceController.text.trim(),
      "limit": ticket.limitController.text.trim(),
    };
    for (int i = 0; i < perksList.length; i++) {
      queryParams["perks[$i]"] = perksList[i];
    }

    try {

      isLoading.value = true;

      final response = await networkManager.putRequest(
        "event/ticket/${ticket.ticketId}/update",
        query: queryParams,
      );

      if (response.data['status'] == 1) {
Get.back();
 eventDetailsController.fetchEventDetails(eventDetailsController.eventDetails.value.id??0);



        Get.snackbar(
          "Success",
          "Ticket updated successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

      } else {

        GetToast.show("Error", responce: response.data['message']);

      }

    } catch (e) {

      GetToast.show("Error", responce: e.toString());

    } finally {

      isLoading.value = false;

    }
  }


  @override
  void onClose() {
    eventNameController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    super.onClose();
  }
}
