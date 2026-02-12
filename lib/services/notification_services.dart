import 'dart:io';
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
      print("❌ Notification permission denied");
      return;
    }

    // 2️⃣ iOS ONLY – APNs token
    if (Platform.isIOS) {
      String? apnsToken = await _firebaseMessaging.getAPNSToken();

      if (apnsToken == null) {
        print("⏳ APNs token not available, retry...");
        await Future.delayed(const Duration(seconds: 2));
        apnsToken = await _firebaseMessaging.getAPNSToken();
      }

      if (apnsToken == null) {
        print("❌ APNs token still null (iOS)");
        return;
      }

      print("✅ APNs Token: $apnsToken");
    }

    // 3️⃣ FCM token (Android + iOS both)
    String? fcmToken = await _firebaseMessaging.getToken();

    if (fcmToken == null) {
      print("❌ FCM token null");
      return;
    }

    await SharedPreferencesHelper.saveDeviceToken(fcmToken);
    print("🔥 FCM Token: $fcmToken");
  }
}
