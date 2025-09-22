import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../export_fastilne_user.dart';
import '../utils/utils.dart';

class ImagePickerBottomSheet extends StatelessWidget {
  final Function(File)? setFile;
  final bool isVideo;

  ImagePickerBottomSheet({this.setFile, this.isVideo = false});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: ColorManager.primary,
        // decoration: const BoxDecoration(
        //   gradient: LinearGradient(
        //       begin: Alignment.topCenter,
        //       end: Alignment.bottomCenter,
        //       colors: [
        //     AppColors.GREEN_COLOR,
        //     AppColors.BLUE_COLOR,
        //   ])),
        //  height: 0.13,
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera, color: Colors.white),
              title: Text(
                "CAMERA",
                style: getsemiboldStyle(color: ColorManager.kWhiteColor,fontSize: 14)
              ),
              onTap: () => Utils.openImagePicker(
                source: ImageSource.camera,
                context: context,
                setFile: setFile,
              ),
            ),
            Divider(color:Colors.grey, height: 0),
            ListTile(
              leading: Icon(Icons.photo_library, color:Colors.white),
              title: Text(
                "GALLERY",
                style: getsemiboldStyle(color: ColorManager.kWhiteColor,fontSize: 14),),
              onTap: () =>  Utils.openImagePicker(
                source: ImageSource.gallery,
                context: context,
                setFile: setFile,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
