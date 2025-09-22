import 'package:connectivity_plus/connectivity_plus.dart';
import 'dart:io';

class ConnectivityManager {
  static ConnectivityManager? _connectivityManager;
  static Connectivity? _connectivity;

  ConnectivityManager._createInstance();

  factory ConnectivityManager() {
    if (_connectivityManager == null) {
      _connectivityManager = ConnectivityManager._createInstance();
      _connectivity = Connectivity();
    }
    return _connectivityManager!;
  }

  Future<bool> isInternetConnected() async {
    final connectivityResult = await _connectivity!.checkConnectivity();

    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    // Perform actual internet access check (ping Google DNS)
    try {
      final result = await InternetAddress.lookup('example.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }

    return false;
  }
}
