
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/export_core.dart';
import '../export_fastilne_user.dart';
import '../presentation/stripe_setup_screen/stripe_setup_screen.dart';
import '../utils/toast_service.dart';

class MyEventsController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  // final RxString imageBaseUrl = ''.obs;
  final RxBool isLoading = true.obs;
  var myEventsList = <EventListModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMyEventsList(); // Fetch data when controller is initialized
  }

  Future<void> fetchMyEventsList() async {
    isLoading.value = true;
    try {
      final response = await networkManager.getRequest('event/my_events',
        withLoader: false,
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {
        final data = response.data['data'] as List;
        myEventsList.value = data.map((e) => EventListModel.fromJson(e)).toList();
      } else {
        GetToast.show("Error", responce: response);
      }
    } catch (e) {
      GetToast.show("Error", e: e);
    } finally {
      isLoading.value = false;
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

}