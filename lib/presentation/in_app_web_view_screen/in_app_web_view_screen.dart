import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../widgets/custom_button.dart';

class InAppWebViewScreen extends StatefulWidget {
  final String url;
  final String? title;

  const InAppWebViewScreen({super.key, required this.url, this.title});

  @override
  State<InAppWebViewScreen> createState() => _InAppWebViewScreenState();
}

class _InAppWebViewScreenState extends State<InAppWebViewScreen> {
  late final WebViewController _controller;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setBackgroundColor(const Color(0x00000000))
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (_) => setState(() => isLoading = true),
              onPageFinished: (_) => setState(() => isLoading = false),
            ),
          )
          ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: SizedBox(),
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Padding(
          padding: EdgeInsets.only(right: 12),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              Get.back();
            },

            child: const Text(
              'Mark Attended',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ),
        // Text(
        //   widget.title ?? 'Web Page',
        //   style: const TextStyle(color: Colors.white),
        // ),
        // actions: [
        //   Padding(
        //     padding:  EdgeInsets.only(right: 12),
        //     child:
        //     ElevatedButton(
        //       style: ElevatedButton.styleFrom(
        //
        //         backgroundColor: ColorManager.primary,
        //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        //       ),
        //       onPressed: () {},
        //       child: const Text(
        //         'Mark Attended',
        //         style: TextStyle(color: Colors.white, fontSize: 14),
        //       ),
        //     ),
        //   ),
        // ],
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (isLoading)
            const Center(child: CircularProgressIndicator(color: Colors.white)),
        ],
      ),
    );
  }
}
