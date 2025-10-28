import '../../controller/event_details_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class EventDetailScreen extends StatelessWidget {
  final int eventId;

  EventDetailScreen({super.key}) : eventId = Get.arguments?['eventId'] ?? 0;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EventDetailsController());
    final splashController = Get.find<SplashController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchEventDetails(eventId);
    });

    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final event = controller.eventDetails.value;
        // if (event == null) {
        //   return const Center(
        //     child: Text('Event not found', style: TextStyle(color: Colors.white)),
        //   );
        // }

        return Column(
          children: [
            EventHeader(event: event, splashController: splashController),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    EventDateTimeSection(event: event),
                    const SizedBox(height: 20),
                    EventDescriptionSection(event: event),
                    const SizedBox(height: 30),
                    GestureDetector(
                        onTap: (){
                          Get.toNamed(AppRoutes.kAllAttendeesScreen,
                            arguments: {'eventID': event.id},
                          );
                        },
                        child: allAttendancy()),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                  vertical: 10.0,
                ),
                child: CustomButton(
                  text: 'Edit Event',
                  onTap: () {
                    Get.toNamed(AppRoutes.kEditEventScreen);
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

Widget allAttendancy(){
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 21.0),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: ColorManager.primaryDark, width: 1),
        color: Colors.transparent,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(ImageAssets.kProfileSettings,height: 14,width: 14,),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                  "All Attendees",
                  textAlign: TextAlign.center,
                  style: getsemiboldStyle(color: ColorManager.kWhiteColor,fontSize: 14)
              ),
            )
          ],
        ),
      ),
    ),
  );
}

// 🔹 HEADER WIDGET
class EventHeader extends StatelessWidget {
  final EventDetails event;
  final SplashController splashController;

  const EventHeader({
    super.key,
    required this.event,
    required this.splashController,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CachedNetworkImage(
          height: 300,
          width: double.infinity,
          imageUrl:
              "${splashController.imageBaseUrl.value}${event.images?.isNotEmpty == true ? event.images![0] : ''}",
          fit: BoxFit.cover,
          placeholder:
              (_, __) => const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
          errorWidget:
              (_, __, ___) => Container(
                height: 300,
                color: Colors.grey.shade800,
                child: const Center(
                  child: Icon(Icons.error, color: Colors.red),
                ),
              ),
        ),
        Container(
          height: 300,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black.withOpacity(0.7), Colors.transparent],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
        ),
        _buildHeaderButtons(context,event.id!),
        _buildEventInfo(context),
      ],
    );
  }

  Positioned _buildHeaderButtons(BuildContext context,int eventId) {
    return Positioned(
      top: 50,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _circleButton(
            icon: Icons.arrow_back_ios_sharp,
            onTap: () => Get.back(),
          ),
          _circleButton(
            icon: Icons.delete,
            onTap: () {
              showDialog(
                context: context,
                builder:
                    (_) => CustomConfirmationDialog(
                  icon: ImageAssets.kDeleteIcon,
                  title: 'Delete Event!',
                  message: 'Are you sure you want to delete this event?',
                  primaryButtonText: 'Yes',
                  secondaryButtonText: 'No',
                  onSecondaryPressed: () => Get.back(),
                  onPrimaryPressed: () {
                    Get.back();
                    Get.find<EventDetailsController>().deleteAccount(context, eventId);
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onTap,
      ),
    );
  }

  // void _confirmDelete(BuildContext context) {
  //
  // }

  Positioned _buildEventInfo(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.name ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  event.userAddress ?? '',
                  style: getmediumStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap:
                () => Get.toNamed(
                  AppRoutes.kStatisticsScreen,
                  arguments: {'eventId': event.id},
                ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ColorManager.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(ImageAssets.kGraphIcon),
                  const SizedBox(width: 5.0),
                  Text('View Stats', style: getboldStyle(color: Colors.black)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//
// 🔹 DATE + TIME WIDGET
//
class EventDateTimeSection extends StatelessWidget {
  final EventDetails event;

  const EventDateTimeSection({super.key, required this.event});

  String _formatDate(String? date, String format) {
    if (date == null || date.isEmpty) return '';
    return DateFormat(format).format(DateTime.parse(date));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _dateColumn(),
        _dayTimeColumn(),
        Container(
          decoration: BoxDecoration(
            color: ColorManager.kHintTextColor,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SvgPicture.asset(ImageAssets.kCalendar),
          ),
        ),
      ],
    );
  }

  Column _dateColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _formatDate(event.startDatetime, 'dd'),
          style: getsemiboldStyle(color: ColorManager.kWhiteColor),
        ),
        Text(
          _formatDate(event.startDatetime, 'MMMM'),
          style: getRegularStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Column _dayTimeColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _formatDate(event.startDatetime, 'EEEE'),
          style: getsemiboldStyle(color: ColorManager.kWhiteColor),
        ),
        Text(
          "${_formatDate(event.startDatetime, 'hh:mm a')} - ${_formatDate(event.endDatetime, 'hh:mm a')}",
          style: getRegularStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

//
// 🔹 DESCRIPTION WIDGET
//
class EventDescriptionSection extends StatelessWidget {
  final EventDetails event;

  const EventDescriptionSection({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: getboldStyle(color: Colors.white, fontSize: 18),
        ),
        const SizedBox(height: 8),
        Text(
          event.description ?? 'No description available.',
          style: getRegularStyle(color: Colors.white70),
        ),
      ],
    );
  }
}

// class EventDetailScreen extends StatelessWidget {
//   final int eventId;
//
//   EventDetailScreen({super.key}) : eventId = Get.arguments?['eventId'] ?? false;
//
//   @override
//   Widget build(BuildContext context) {
//     final EventDetailsController controller = Get.put(EventDetailsController());
//     final SplashController splashController = Get.find();
//
//     // ✅ Fetch event when screen loads (only once)
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       controller.fetchEventDetails(eventId);
//     });
//
//     return Scaffold(
//       backgroundColor: ColorManager.kAppBlackColor,
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }
//
//         final event = controller.eventDetails.value;
//         if (event == null) {
//           return Center(
//             child: Text(
//               'Event not found',
//               style: TextStyle(color: Colors.white),
//             ),
//           );
//         }
//         return Column(
//           children: [
//             Stack(
//               children: [
//                 SizedBox(
//                   height: 300,
//                   width: double.infinity,
//                   child: CachedNetworkImage(
//                     imageUrl:
//                         "${splashController.imageBaseUrl.value}${event.images?.isNotEmpty == true ? event.images![0] : ''}",
//                     fit: BoxFit.cover,
//                     placeholder:
//                         (context, url) => Center(
//                           child: CircularProgressIndicator(color: Colors.white),
//                         ),
//                     errorWidget:
//                         (context, url, error) => Container(
//                           color: Colors.grey.shade400,
//                           child: const Center(
//                             child: Icon(Icons.error, color: Colors.red),
//                           ),
//                         ),
//                   ),
//                 ),
//
//                 // Overlay gradient
//                 Container(
//                   height: 300,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         Colors.black.withOpacity(0.7),
//                         Colors.transparent,
//                       ],
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                     ),
//                   ),
//                 ),
//                 // Back button
//                 Positioned(
//                   top: 50,
//                   left: 20,
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: ColorManager.kWhiteColor.withOpacity(0.2),
//                         shape: BoxShape.circle,
//                       ),
//                       child: IconButton(
//                         onPressed: () => Get.back(),
//                         icon: Icon(
//                           Icons.arrow_back_ios_sharp,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Favorite button
//                 Positioned(
//                   top: 50,
//                   right: 20,
//                   child: Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: ColorManager.kWhiteColor.withOpacity(0.2),
//                         shape: BoxShape.circle,
//                       ),
//                       child: IconButton(
//                         icon: Icon(color: Colors.white, Icons.delete),
//                         onPressed: () {
//                           showDialog(
//                             context: context,
//                             builder:
//                                 (_) => CustomConfirmationDialog(
//                                   icon: ImageAssets.kDeleteIcon,
//                                   title: 'Delete Event!',
//                                   message:
//                                       'Are you sure you want to delete this event?.',
//                                   primaryButtonText: 'Yes',
//                                   secondaryButtonText: 'No',
//                                   onSecondaryPressed:
//                                       () => Navigator.pop(context),
//                                   onPrimaryPressed: () {
//                                     Navigator.pop(context);
//                                     showDialog(
//                                       context: context,
//                                       builder:
//                                           (_) => CustomConfirmationDialog(
//                                             icon: ImageAssets.kDeleteIcon,
//                                             title: 'Event Deleted!',
//                                             message:
//                                                 'Event deleted successfully.',
//                                             primaryButtonText: 'Ok',
//                                             onPrimaryPressed: () {
//                                               Navigator.pop(context);
//                                               Get.back();
//                                             },
//                                           ),
//                                     );
//                                   },
//                                 ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Title & Price
//                 Positioned(
//                   bottom: 20,
//                   left: 20,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         controller.eventDetails.value.name ?? '',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 26,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         'Concert: ${controller.eventDetails.value.userAddress ?? ''}',
//                         style: getmediumStyle(
//                           color: Colors.white,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 20,
//                   right: 20,
//                   child: GestureDetector(
//                     onTap: () => Get.toNamed(AppRoutes.kStatisticsScreen),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 8,
//                       ),
//                       decoration: BoxDecoration(
//                         color: ColorManager.primary,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Row(
//                         children: [
//                           SvgPicture.asset(ImageAssets.kGraphIcon),
//                           SizedBox(width: 5.0),
//                           Text(
//                             'View Statistics',
//                             style: getboldStyle(color: Colors.black),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             // Rest of the body like date, time, description, etc.
//             // You can keep the same layout here
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Date and Time
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               controller.eventDetails.value.startDatetime !=
//                                       null
//                                   ? DateFormat('dd').format(
//                                     DateTime.parse(
//                                       controller
//                                           .eventDetails
//                                           .value
//                                           .startDatetime!,
//                                     ),
//                                   )
//                                   : '',
//                               // "29",
//                               style: getsemiboldStyle(
//                                 color: ColorManager.kWhiteColor,
//                               ),
//                             ),
//                             Text(
//                               controller.eventDetails.value.startDatetime !=
//                                       null
//                                   ? DateFormat('MMMM').format(
//                                     DateTime.parse(
//                                       controller
//                                           .eventDetails
//                                           .value
//                                           .startDatetime!,
//                                     ),
//                                   )
//                                   : '',
//                               style: getRegularStyle(color: Colors.grey),
//                             ),
//                           ],
//                         ),
//
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               controller.eventDetails.value.startDatetime !=
//                                       null
//                                   ? DateFormat('EEEE').format(
//                                     DateTime.parse(
//                                       controller
//                                           .eventDetails
//                                           .value
//                                           .startDatetime!,
//                                     ),
//                                   )
//                                   : '',
//                               style: getsemiboldStyle(
//                                 color: ColorManager.kWhiteColor,
//                               ),
//                             ),
//                             Text(
//                               "${(controller.eventDetails.value.startDatetime != null && controller.eventDetails.value.startDatetime!.isNotEmpty) ? DateFormat('hh:mm a').format(DateTime.parse(controller.eventDetails.value.startDatetime!)) : ''} -  ${(controller.eventDetails.value.endDatetime != null && controller.eventDetails.value.endDatetime!.isNotEmpty) ? DateFormat('hh:mm a').format(DateTime.parse(controller.eventDetails.value.endDatetime!)) : ''}",
//
//                               // "10:00 PM - End",
//                               style: getRegularStyle(color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                             color: ColorManager.kHintTextColor,
//                             shape: BoxShape.circle,
//                           ),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: SvgPicture.asset(ImageAssets.kCalendar),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 20),
//                     // Tickets Available
//                     // Column(
//                     //   crossAxisAlignment: CrossAxisAlignment.start,
//                     //   children: [
//                     //     Text(
//                     //       "Tickets Sold",
//                     //       style: getsemiboldStyle(
//                     //         color: ColorManager.kWhiteColor,
//                     //       ),
//                     //     ),
//                     //     Text(
//                     //       "100/125",
//                     //       style: getRegularStyle(color: Colors.grey),
//                     //     ),
//                     //   ],
//                     // ),
//                     SizedBox(height: 20),
//
//                     // Description
//                     Text(
//                       'Description',
//                       style: getboldStyle(color: Colors.white, fontSize: 18),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       controller.eventDetails.value.description??'',
//                       style: getRegularStyle(color: Colors.white70),
//                     ),
//                     SizedBox(height: 20),
//
//                   ],
//                 ),
//               ),
//             ),
//
//             // Buy Tickets Button
//             SafeArea(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 21,
//                   vertical: 10.0,
//                 ),
//                 child: CustomButton(
//                   text: 'Edit Events',
//                   onTap: () {
//                     Get.toNamed(
//                       AppRoutes.kCreateEventScreen,
//                       arguments: {'isEditEvent': true},
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//     );
//   }
// }
//
