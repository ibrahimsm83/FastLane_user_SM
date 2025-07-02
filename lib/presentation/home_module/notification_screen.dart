
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';

import 'model/notification_model.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          return Padding(
            padding:  EdgeInsets.only(top: index==0?15:0.0),
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Thumbnail Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      notifications[index].imageUrl,
                      height: 70,
                      width: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Title, subtitle, and time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notifications[index].title,
                          style: getsemiboldStyle(color: ColorManager.kBlackColor,fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notifications[index].description,
                          style: getRegularStyle(color: ColorManager.kGreyColor,fontSize: 10),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          notifications[index].time,
                          style:getlightStyle(color: ColorManager.kBlackColor,fontSize: 10.0)
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
  ),
    );
  }
}
