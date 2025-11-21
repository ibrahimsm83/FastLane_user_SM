import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import '../../controller/StaticContentController.dart';
import '../../export_fastilne_user.dart';

class AboutUsScreen extends StatelessWidget {
  AboutUsScreen({super.key});

  final controller = Get.put(StaticContentController());

  @override
  Widget build(BuildContext context) {
    final StaticContentType type = Get.arguments['type'];
    final String appBarTitle = Get.arguments['appBarTitle'] ?? '';

    // ✅ Fetch API data when screen loads
    controller.fetchStaticContent(type);

    return Scaffold(
      backgroundColor:
      ColorManager.kAppBlackColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.kHintTextColor,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title: Text(
          appBarTitle,
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: SizedBox()
          );
        }

        if (controller.content.value == null) {
          return const Center(
            child: Text(
              "No content available",
              style: TextStyle(color: Colors.white54),
            ),
          );
        }

         final content = controller.content.value!;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // ✅ Heading
                Text(
                  appBarTitle,
                  style: getboldStyle(
                    color: ColorManager.kWhiteColor,
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 12),

                // ✅ Description from API
                Html(
                  data:content.content,
                  style: {
                    "body": Style(
                      color: Colors.white,   // <-- Text color
                      // fontSize: FontSize.M,
                    ),
                  },
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
