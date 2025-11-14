import 'package:cached_network_image/cached_network_image.dart';
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/notification_controller.dart';
import 'model/notification_model.dart';

class NotificationScreen extends StatelessWidget {
  String imageBaseUrl;

  NotificationScreen({super.key,required this.imageBaseUrl});


  // final NotificationController controller = Get.put(dependency)<NotificationController>();
  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }
      if (controller.notificationList.isEmpty) {
        return Center(child: Text("No Notification Found",
          style: getmediumStyle(color: ColorManager.kWhiteColor),));
      }
      return RefreshIndicator(
        onRefresh: () async {
          await controller
              .fetchNotificationList(); // <-- apni reload wali method call karo
        },
        child: ListView.separated(
          separatorBuilder: (context, i) => SizedBox(height: 15.0),
          itemCount: controller.notificationList.length,
          itemBuilder: (context, index) {
            final notification = controller.notificationList[index];
            return
              Padding(
                padding: const EdgeInsets.
                symmetric(horizontal: 16.0),
                child: Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 10 : 0.0),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 0),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Thumbnail Image
                        Container(
                          width: 70,
                          height: 70,
                          padding: const EdgeInsets.all(6),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12), // <-- Set your desired radius here
                            child: CachedNetworkImage(
                              imageUrl: "$imageBaseUrl/${notification.eventImage}", // your image url here
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                              errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 40),
                            ),
                          ),
                        ),
                        // ClipRRect(
                        //   borderRadius: BorderRadius.circular(8),
                        //   child: Image.asset(
                        //     notifications[index].imageUrl,
                        //     height: 70,
                        //     width: 70,
                        //     fit: BoxFit.cover,
                        //   ),
                        // ),
                        const SizedBox(width: 10),

                        // Title, subtitle, and time
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notification.title??'',
                                style: getsemiboldStyle(
                                    color: ColorManager.kBlackColor,
                                    fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notification.message??'',
                                style: getRegularStyle(
                                    color: ColorManager.kGreyColor,
                                    fontSize: 14),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    notification.createdAt?.timeAgo ?? '',
                                    style: getlightStyle(
                                      color: ColorManager.kBlackColor,
                                      fontSize: 10.0,
                                    ),
                                  ),
                                  if ((notification.isRead ?? 0) == 0)
                                    TextButton(
                                      onPressed: () {
                                        controller.markAsRead(notification.id ?? 0);
                                      },
                                      style: TextButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                                        minimumSize: Size.zero,
                                      ),
                                      child: const Text(
                                        "Mark as Read",
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    )
                                  else
                                    const Icon(Icons.check_circle, color: Colors.green, size: 16),
                                ],
                              ),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),),
              );
          },
        ),
      );
    });
  }
}


// @override
// Widget build(BuildContext context) {
//   return  Scaffold(
//     backgroundColor: ColorManager.kAppBlackColor,
//     body: ListView.builder(
//       padding: const EdgeInsets.all(12),
//       itemCount: notifications.length,
//       itemBuilder: (context, index) {
//         return Padding(
//           padding:  EdgeInsets.only(top: index==0?15:0.0),
//           child: Container(
//             margin: const EdgeInsets.only(bottom: 12),
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(15),
//             ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Thumbnail Image
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(8),
//                   child: Image.asset(
//                     notifications[index].imageUrl,
//                     height: 70,
//                     width: 70,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//
//                 // Title, subtitle, and time
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         notifications[index].title,
//                         style: getsemiboldStyle(color: ColorManager.kBlackColor,fontSize: 14),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         notifications[index].description,
//                         style: getRegularStyle(color: ColorManager.kGreyColor,fontSize: 10),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 6),
//                       Text(
//                         notifications[index].time,
//                         style:getlightStyle(color: ColorManager.kBlackColor,fontSize: 10.0)
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
// ),
//   );
// }
// }
