import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import 'package:get/get.dart';

import '../../controller/profile_details_controller.dart';
import '../../controller/splash_controller.dart';
import '../resources/routes/app_routes.dart'; // ✅ If you’re using GetX navigation

class StripeSetupScreen extends StatefulWidget {
  final String setupUrl;
  const StripeSetupScreen({super.key, required this.setupUrl});

  @override
  State<StripeSetupScreen> createState() => _StripeSetupScreenState();
}

class _StripeSetupScreenState extends State<StripeSetupScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  final ProfileDetailsController _profileDetailsController = Get.put(ProfileDetailsController());
  final splashController = Get.find<SplashController>();

  @override
  void initState() {
    super.initState();

    late final PlatformWebViewControllerCreationParams params;

    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      // iOS
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      // Android
      params = const PlatformWebViewControllerCreationParams();
    }

    final WebViewController controller =
    WebViewController.fromPlatformCreationParams(params);

    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (url) {
            setState(() => _isLoading = false);

            // ✅ Check if Stripe redirected to success/return URL
            if (url.contains("success") || url.contains("return")) {
              // Delay a bit to show completion
              Future.delayed(const Duration(seconds: 1), () async {
              await  _profileDetailsController.profileDetails(userID:splashController.userInfo.value?.id);
                // Get.back(result: true); // or Navigator.pop(context);
                Get.offAllNamed(AppRoutes.kDashboardScreen);// Then go back to previous screen
              });
            }
          },
          onWebResourceError: (error) {
            debugPrint("WebView error: ${error.description}");
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.setupUrl));

    if (controller.platform is AndroidWebViewController) {
      AndroidWebViewController.enableDebugging(true);
      (controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }

    _controller = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Stripe Setup'),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
