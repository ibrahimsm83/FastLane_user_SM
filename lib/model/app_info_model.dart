class AppInfoModel {
  final String? appName;
  final String? appImageUrl;
  final String? appSocketUrl;
  final String? googleConsoleKey;
  final String? stripeKey;
  final String? stripeSecret;

  AppInfoModel({
    this.appName,
    this.appImageUrl,
    this.appSocketUrl,
    this.googleConsoleKey,
    this.stripeKey,
    this.stripeSecret,
  });
// ✅ Empty instance constructor
  factory AppInfoModel.empty() {
    return AppInfoModel(
      appName: '',
      appImageUrl: '',
      appSocketUrl: '',
      googleConsoleKey: '',
      stripeKey: '',
      stripeSecret: '',
    );
  }


  factory AppInfoModel.fromJson(Map<String, dynamic> json) {
    return AppInfoModel(
      appName: json['APP_NAME'] as String?,
      appImageUrl: json['APP_IMAGE_URL'] as String?,
      appSocketUrl: json['APP_SOCKET_URL'] as String?,
      googleConsoleKey: json['GOOGLE_CONSOLE_KEY'] as String?,
      stripeKey: json['STRIPE_KEY'] as String?,
      stripeSecret: json['STRIPE_SECRET'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'APP_NAME': appName,
      'APP_IMAGE_URL': appImageUrl,
      'APP_SOCKET_URL': appSocketUrl,
      'GOOGLE_CONSOLE_KEY': googleConsoleKey,
      'STRIPE_KEY': stripeKey,
      'STRIPE_SECRET': stripeSecret,
    };
  }
}
