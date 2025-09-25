import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetToast {
  static show(String text, {dynamic responce, dynamic e}) {
    Get.snackbar(
      text,
      responce !=null ?responce.data['message'] : e ?? 'sonething went wrong',
      snackPosition: SnackPosition.BOTTOM,

      backgroundColor:text == 'Success' ? ColorManager.primary : Colors.red,
      colorText: Colors.white,
    );
  }
}