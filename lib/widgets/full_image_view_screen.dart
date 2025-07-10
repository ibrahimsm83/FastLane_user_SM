
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FullImageViewScreen extends StatelessWidget {
  const FullImageViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final imagePath = Get.arguments as String;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: InteractiveViewer(
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            child: IconButton(
              icon: Icon(Icons.close, color: Colors.white, size: 30),
              onPressed: () => Get.back(),
            ),
          ),
        ],
      ),
    );
  }
}
