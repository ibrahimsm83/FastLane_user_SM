import 'dart:io';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../controller/splash_controller.dart';
import '../../core/export_core.dart';
import '../../export_fastilne_user.dart';

class EditClubProfileController extends GetxController {
  final NetworkManagers networkManager = Get.find();
  var isExpanded = false.obs;
  var isEditMode = false.obs;
  final RxBool isLoading = true.obs;
  var selectedOptions = <String>{}.obs;
  var networkImageUrls = <String>[].obs;
  RxList<File> selectedImages = <File>[].obs;

  @override
  void onInit() {
    super.onInit();
    // profile = Get.find<SplashController>().userInfo.value?.userProfile;
    _loadInitialImages();
    // _storeOriginalData();
  }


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

  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
  }
  /// yahan splashController ki list set karni hai
  void setInitialClubTypes(List<String>? clubTypes) {
    if (clubTypes != null && clubTypes.isNotEmpty) {
      selectedOptions
        ..clear()
        ..addAll(clubTypes.where((type) => options.contains(type)));
    }
  }

  void setExpanded(bool expanded) {
    isExpanded.value = expanded;
  }


  Future<void> _loadInitialImages() async {
    final splash = Get.find<SplashController>();
    final baseUrl = splash.imageBaseUrl.value;
    // final imageUrls = profile?.media ?? [];
    final imageUrls = Get.find<SplashController>().userInfo.value?.userImages ?? [];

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
      final baseUrl = Get.find<SplashController>().imageBaseUrl;
      // final relativeUrl = fullUrl.replaceFirst(baseUrl, '');
      final relativeUrl = fullUrl
          .replaceFirst('${Get.find<SplashController>().imageBaseUrl}/',
          '') // base URL remove
          .replaceFirst(RegExp(r'^/'), ''); // agar starting me / ho to hata de
      // Pehle UI se remove
      networkImageUrls.removeAt(index);

      // API call with rollback
      removeMedia(relativeUrl, onFailure: () {
        // Rollback (image wapas add)
        networkImageUrls.insert(index, fullUrl);
      });
    }
  }

  void removeMedia(String imageUrl, {VoidCallback? onFailure}) async {
    try {
      isLoading.value = true;

      final response = await networkManager.deleteRequest(
        'user/remove_media?filename=$imageUrl',
      );

      if (response.data['status'] == 1 && response.data['data'] != null) {

        print("Image removed successfully: $imageUrl");
        // await fetchProfileDetails();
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
    print("-------ibrahim-----1");
    if (selectedImages.length + networkImageUrls.length < 3) {
      print("-------ibrahim-----2$selectedImages");
      selectedImages.add(file);
      print("-------ibrahim-----3$selectedImages");

    } else {
      Get.snackbar("Limit Reached", "You can upload maximum 3 images");
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
    }
  }
}
