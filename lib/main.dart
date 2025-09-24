import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'app/app.dart';
// import 'package:get/get.dart';
import 'core/export_core.dart';
import 'export_fastilne_user.dart';
import 'firebase_options.dart';
import 'services/notification_services.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  configLoading();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 👇 Yahan call karo
  final NotificationService _notificationService = NotificationService();
  await _notificationService.initNotifications();

  print('✅ Firebase Initialized'); // 👈 Your log message here
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

// // Get FCM token
//   String? token = await FirebaseMessaging.instance.getToken();
//   print('📱 Device Token: $token');


  runApp(MyApp());
}


void configLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom // custom style enable
    ..backgroundColor = ColorManager.primary// background color
    ..indicatorColor = Colors.white // loader color
    ..textColor = Colors.white // text color
    ..maskColor = Colors.deepPurple.withOpacity(0.5)// overlay color
    ..userInteractions = false; // disable user interaction while loading
}
