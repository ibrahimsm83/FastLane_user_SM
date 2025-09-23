import 'package:firebase_messaging/firebase_messaging.dart';

import '../export_fastilne_user.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    // iOS ke liye notification permission mangna zaroori hai
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // FCM token lo
      String? token = await _firebaseMessaging.getToken();
      await SharedPreferencesHelper.saveDeviceToken(token??'');
      print("FCM Device Token: $token");

      // is token ko apne backend pe bhej do
      // if (token != null) {
      //   await sendTokenToBackend(token);
      // }
    } else {
      print("User ne notification ki permission deny ki");
    }
  }

  Future<void> sendTokenToBackend(String token) async {
    // Example using http
    // Yahan tum apna backend ka API call karoge jahan tum token save karte ho
    // Backend fir is token ko use karke notification bhejega
    print("Sending token to backend: $token");
  }
}
