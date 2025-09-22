import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import '../export_fastilne_user.dart';



class Utils {
  static void showImageSourceSheet({
    BuildContext? context,
    final Function(File)? setFile,
    bool isVideo = false,
  }) {
    showModalBottomSheet(
      context: context!,
      builder: (BuildContext context) {
        return ImagePickerBottomSheet(
          setFile: setFile,
          isVideo: isVideo,
        );
      },
    );
  }

  static Future openImagePicker({
    ImageSource? source,
    BuildContext? context,
    Function(File)? setFile,
    bool action = true,
  }) async {
    FocusScope.of(context!).unfocus();
    action == true ? Get.back() : null;
    try {
      final image =
          await ImagePicker().pickImage(source: source!, imageQuality: 50);
      if (image != null) {
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
        print(image.path);
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
        cropImage(image: image.path, setFile: setFile, context: context);
      }
    } catch (e) {
      print(e.toString() + "5455555555555555555555555555555555555555555");
    }
  }

  static void cropImage(
      {required String image,
      Function(File)? setFile,
      BuildContext? context}) async {
    try {
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: image,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        // set a default if needed
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Edit Image',
            toolbarColor: Colors.black,
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: false,
            initAspectRatio: CropAspectRatioPreset.original,
            //hideBottomControls: true,

          ),
          IOSUiSettings(
            title: 'Edit Image',
            aspectRatioLockEnabled: false,
            minimumAspectRatio: 1.0,
          ),
        ],
      );

      if (croppedFile != null) {
        final File _image = File(croppedFile.path);
        setFile?.call(_image);
      }
    } catch (e) {
      print('Crop error: $e');
    }
  }
}
