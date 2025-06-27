import 'package:flutter/material.dart';

import '../export_fastilne_user.dart';


class CustomTitleDesWidget extends StatelessWidget {
  final String title;
  final String description;
  // final bool isLineShow;

  const CustomTitleDesWidget(
      {super.key,
        required this.title,
        this.description = "",
        // this.isLineShow = false
      });

  bool get isDes => description.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: getboldStyle(
            color: ColorManager.kWhiteColor,
            fontSize: 32,
          ),
        ),
        Visibility(
          visible:isDes,
          child: Padding(
            padding: const EdgeInsets.only(top: 19,left: 21,right: 21),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: getlightStyle(
                color: ColorManager.kSubtitleTextColor,
                fontSize: 16,
                lineHeight: 20,
              ),
            ),
          ),
        ),
        // Visibility(
        //   visible: isLineShow,
        //   child: Padding(
        //     padding: const EdgeInsets.only(top: 23,left: 25),
        //     child: Container(
        //       height: 2,
        //       width: 102,
        //       color: ColorManager.primaryDark,
        //     ),
        //   ),
        // )
      ],
    );
  }
}
