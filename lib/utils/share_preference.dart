import 'dart:convert';
// import 'package:casekarao/model/auth_user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';




class SharedPreferencesHelper {
  static const String _userKey = 'current_user';
  static const String _appInfoKey = 'app_info';
  static const String _authTokenKey = 'auth_token';
  static const String _deviceTokenKey = 'device_token';
  static const String _userIDKey = 'user_id';

  ///Remember Me
  static const _rememberMeKey = 'remember_me';
  static const _savedEmailKey = 'saved_email';
  static const _savedPasswordKey = 'saved_password';

  static Future<void> saveRememberMeCredentials(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_rememberMeKey, true);
    await prefs.setString(_savedEmailKey, email);
    await prefs.setString(_savedPasswordKey, password);
  }

  static Future<void> clearRememberMeCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_rememberMeKey);
    await prefs.remove(_savedEmailKey);
    await prefs.remove(_savedPasswordKey);
  }

  static Future<bool> isRemembered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_rememberMeKey) ?? false;
  }

  static Future<String?> getSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_savedEmailKey);
  }

  static Future<String?> getSavedPassword() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_savedPasswordKey);
  }

  ///--------End Remember Me

  // Save UserInfo
  // static Future<void> saveUserInfo(UserInfo user) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(_userKey, json.encode(user.toJson()));
  // }
  // Save AppInfo
  // static Future<void> saveAppInfo(AppInfoModel appInfo) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(_appInfoKey, json.encode(appInfo.toJson()));
  // }

// Get UserInfo
//   static Future<UserInfo?> getUserInfo() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final userString = prefs.getString(_userKey);
//       if (userString == null) return null;
//
//       final userMap = json.decode(userString) as Map<String, dynamic>;
//       return UserInfo.fromJson(userMap);
//     } catch (e) {
//       if (kDebugMode) {
//         print('Error retrieving user info: $e');
//       }
//       return null;
//     }
//   }

  // Get UserInfo
  // static Future<AppInfoModel?> getAppInfo() async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     final appInfoString = prefs.getString(_appInfoKey);
  //     if (appInfoString == null) return null;
  //
  //     final appInfoMap = json.decode(appInfoString) as Map<String, dynamic>;
  //     return AppInfoModel.fromJson(appInfoMap);
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print('Error retrieving App info: $e');
  //     }
  //     return null;
  //   }
  // }

  // Save user to SharedPreferences
  // static Future<void> saveUser(UserModel user) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(_userKey, json.encode(user.toJson()));
  // }

  // Get user from SharedPreferences
  // static Future<UserModel?> getUser() async {
  //   try {
  //     final prefs = await SharedPreferences.getInstance();
  //     final userString = prefs.getString(_userKey);
  //     if (userString == null) return null;
  //
  //     final userMap = json.decode(userString) as Map<String, dynamic>;
  //     return UserModel.fromJson(userMap);
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print('Error retrieving user: $e');
  //     }
  //     return null;
  //   }
  // }

  /// Get the authentication token from shared preferences
  static Future<String?> getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_authTokenKey);
  }
  /// Get the Device token from shared preferences
  static Future<String?> getDeviceToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_deviceTokenKey);
  }

  /// Save the authentication token to shared preferences
  static Future<bool> saveAuthToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(_authTokenKey, token);
  }

  /// Save the authentication token to shared preferences
  static Future<bool> saveDeviceToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(_deviceTokenKey, token);
  }

  /// Clear the authentication token from shared preferences
  static Future<bool> deleteAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(_authTokenKey);
  }

  /// Clear the Device token from shared preferences
  static Future<bool> deleteDeviceToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(_deviceTokenKey);
  }

  /// Get the User Id from shared preferences
  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userIDKey);
  }

  /// Save the User Idto shared preferences
  static Future<bool> saveUserId(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setInt(_userIDKey, id);
  }

  /// Clear the aUser Id from shared preferences
  static Future<bool> deleteUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.remove(_userIDKey);
  }


  // Delete user from SharedPreferences
  static Future<void> deleteUserInfo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  // Clear all SharedPreferences
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}

// To get current user
// final currentUser = await SharedPreferencesHelper.getUser();
// if (currentUser != null) {
//   print('Logged in user: ${currentUser.name}');
// }

//  To get auth token
// final authToken = await SharedPreferencesHelper.getAuthToken();
// if (authToken != null) {
//   print('Auth token: $authToken');
// }

//  To get user role
// final isUser = await SharedPreferencesHelper.getUserRole();
// print('Is user: $isUser');

//  To save user
// await SharedPreferencesHelper.saveUser(user);

//  To logout
// await SharedPreferencesHelper.deleteUser();

//  To clear all SharedPreferences
// await SharedPreferencesHelper.clearAll();

