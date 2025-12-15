import 'package:firebase_messaging/firebase_messaging.dart';

import '../export_fastilne_user.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {

    // 1️⃣ Permission
    NotificationSettings settings =
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      print("User ne notification permission deny ki");
      return;
    }

    // 2️⃣ iOS ONLY – APNs token ka wait
    String? apnsToken = await _firebaseMessaging.getAPNSToken();

    if (apnsToken == null) {
      print("APNs token abhi available nahi hai, retry...");
      await Future.delayed(const Duration(seconds: 2));
      apnsToken = await _firebaseMessaging.getAPNSToken();
    }

    if (apnsToken == null) {
      print("❌ APNs token still null");
      return;
    }

    print("✅ APNs Token: $apnsToken");

    // 3️⃣ Ab FCM token lo
    String? fcmToken = await _firebaseMessaging.getToken();

    if (fcmToken != null) {
      await SharedPreferencesHelper.saveDeviceToken(fcmToken);
      print("✅ FCM Token: $fcmToken");
    }
  }
}

