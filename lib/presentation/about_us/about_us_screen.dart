import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../export_fastilne_user.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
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
              icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
            ),
          ),
        ),
        title:  Text(
         AppStrings.kAboutUs,
          style:getboldStyle(color: ColorManager.kWhiteColor,fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
              SizedBox(height: 16),

              // Heading
              Text(
                'Lorem Ipsum',
                style:getboldStyle(color: ColorManager.kWhiteColor,fontSize: 20),
              ),

              SizedBox(height: 12),

              // Paragraph 1
              Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
                "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
                "when an unknown printer took a galley of type and scrambled it to make a type specimen book. "
                "It has survived not only five centuries, but also the leap into electronic typesetting, "
                "remaining essentially unchanged.",
                style: getRegularStyle(color: Colors.white54,fontSize: 14),
              ),

              SizedBox(height: 16),

              // Paragraph 2
              Text(
                "It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, "
                "and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                style:getRegularStyle(color: Colors.white54,fontSize: 14),
              ),

              SizedBox(height: 16),

              // Paragraph 3
              Text(
                "Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, "
                "making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the "
                "more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, "
                "discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of 'de Finibus Bonorum et Malorum' "
                "(The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during "
                "the Renaissance.",
                style: getRegularStyle(color: Colors.white54,fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
