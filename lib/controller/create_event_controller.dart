import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../core/network/network_managers.dart';
import '../export_fastilne_user.dart';
import '../presentation/stripe_setup_screen/stripe_setup_screen.dart';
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
  final RxBool isLoading = false.obs; // ✅ Add this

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
  void validateAndSaveEvent({required BuildContext context}) async {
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

    // // ✅ Start < End validation
    // if (endDateTime.isBefore(startDateTime)) {
    //   Get.snackbar(
    //     "Validation Error",
    //     "End time must be after Start time.",
    //     backgroundColor: Colors.red,
    //     colorText: Colors.white,
    //   );
    //   return;
    // }
    // ✅ Null check
    if (startDateTime == null || endDateTime == null) {
      Get.snackbar(
        "Validation Error",
        "Invalid date or time format.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
// ✅ Validation check
    if (endDateTime.isBefore(startDateTime)) {
      Get.snackbar(
        "Validation Error",
        "End time must be after Start time.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // ✅ Fields
    final Map<String, dynamic> fields = {
      'name': eventNameController.text.trim(),
      'start_datetime':DateFormat("yyyy-MM-dd HH:mm").format(startDateTime),
      'end_datetime':DateFormat("yyyy-MM-dd HH:mm").format(endDateTime),
      'description': descriptionController.text.trim(),
      'ladies_free': ladiesFree.value ? "1" : "0",
      'student_friendly': studentFriendly.value ? "1" : "0",
      'entry_type': isFreeEntry.value ? "free" : "paid",
    };
    fields['images[]'] = multipartImages;

    // ✅ Tickets
    int ticketIndex = 0;
    for (String tier in selectedTiers) {
      final price = double.tryParse(pricingMap[tier]?.toString() ?? '0') ?? 0;
      final limit = int.tryParse(limitMap[tier]?.toString() ?? '0') ?? 0;

      // 🔍 Validation: for Paid Entry, both price and limit must be > 0
      if (isFreeEntry.isFalse) {
        if (price <= 0 || limit <= 0) {
          Get.snackbar(
            "Validation Error",
            "For Paid Entry, each ticket must have a price and limit greater than 0.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return; // ⛔ stop validation process
        }
      }
      String formattedTier = tier.toLowerCase();

      if (tier.toLowerCase().contains(' ')) {
        formattedTier = formattedTier.replaceAll(' ', '_');
      }

      fields["tickets[$ticketIndex][tier]"] = formattedTier;
      fields["tickets[$ticketIndex][price]"] = price.toString();
      fields["tickets[$ticketIndex][limit]"] = limit.toString();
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
      Get.offAllNamed(AppRoutes.kDashboardScreen);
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

  Future<void> fetchStripeSetupUrl() async {
    try {
      isLoading.value = true;
      final response = await networkManager.getRequest(
        'event/stripe/connect',
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final stripeUrl = response.data['data']['url'];
        if (stripeUrl != null && stripeUrl.toString().isNotEmpty) {
          //   print(stripeUrl);
          //
          // //  await openStripeInChrome(stripeUrl);
          //      final Uri uri = Uri.parse(stripeUrl);
          //
          //   // if (platform.isAndroid) {
          //     AndroidIntent intent = AndroidIntent(
          //       action: 'action_view',
          //       data: uri.toString(),
          //       package: 'com.android.chrome', // ensures full browser context
          //       flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
          //     );
          //     await intent.launch();
          // }
          //   print(uri);
          // // ✅ Open Stripe setup in WebView
          Get.to(() => StripeSetupScreen(setupUrl: stripeUrl));
          // // ✅ Check if URL can be launched
          // if (!await launchUrl(
          //   uri,
          //   mode: LaunchMode.externalNonBrowserApplication,
          // )) {
          //   // fallback
          //   await launchUrl(uri, mode: LaunchMode.externalApplication);
          // }
          // if (await canLaunchUrl(url)) {
          //   await launchUrl(
          //     url,
          //     mode: LaunchMode.externalApplication, // opens in Safari / Chrome
          //   );
          // } else {
          //   Get.snackbar(
          //     "Error",
          //     "Could not launch Stripe setup link.",
          //     backgroundColor: Colors.red,
          //     colorText: Colors.white,
          //   );
          // }
        }
      } else {
        Get.snackbar(
          "Error",
          response.data['message'] ?? "Unable to fetch Stripe setup link.",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Stripe setup error: $e");
      Get.snackbar(
        "Error",
        "Something went wrong while fetching Stripe setup link.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }


  // Future<void> openStripeInChrome(String url) async {
  //   final Uri uri = Uri.parse(url);
  //
  //   // ✅ Force open in Chrome (Android only)
  //   const chromePackage = 'com.android.chrome';
  //
  //   try {
  //     final bool launched = await launchUrl(
  //       uri,
  //       mode: LaunchMode.externalApplication,
  //       webViewConfiguration: const WebViewConfiguration(enableJavaScript: true),
  //     );
  //
  //     if (!launched) {
  //       // fallback: open normally (maybe user doesn't have Chrome)
  //       await launchUrl(uri, mode: LaunchMode.externalApplication);
  //     }
  //   } catch (e) {
  //     debugPrint('Error launching Stripe URL: $e');
  //     // fallback again
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   }
  // }

  // ✅ Combine Date + Time into DateTime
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
