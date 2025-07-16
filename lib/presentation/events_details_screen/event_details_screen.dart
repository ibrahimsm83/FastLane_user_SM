import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/events_details_screen/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EventDetailScreen extends StatelessWidget {
  final String eventId;

  EventDetailScreen({super.key, required this.eventId});

  late GoogleMapController mapController;

  final LatLng _initialPosition = LatLng(
    37.7749,
    -122.4194,
  ); // Example: San Francisco

  @override
  Widget build(BuildContext context) {
    final EventDetailsController controller = Get.put(EventDetailsController());

    // Fetch event when screen loads
    controller.fetchEventById(eventId);

    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        final event = controller.event.value;
        if (event == null) {
          return Center(
            child: Text(
              'Event not found',
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Image.asset(event.imageUrl, fit: BoxFit.cover),
                ),
                // Overlay gradient
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                // Back button
                Positioned(
                  top: 50,
                  left: 20,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorManager.kWhiteColor.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: Icon(
                          Icons.arrow_back_ios_sharp,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                // Favorite button
                Positioned(
                  top: 50,
                  right: 20,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorManager.kWhiteColor.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(color: Colors.white, Icons.delete),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder:
                                (_) => CustomConfirmationDialog(
                                  icon: ImageAssets.kDeleteIcon,
                                  title: 'Delete Event!',
                                  message:
                                      'Are you sure you want to delete this event?.',
                                  primaryButtonText: 'Yes',
                                  secondaryButtonText: 'No',
                                  onSecondaryPressed:
                                      () => Navigator.pop(context),
                                  onPrimaryPressed: () {
                                    Navigator.pop(context);
                                    showDialog(
                                      context: context,
                                      builder:
                                          (_) => CustomConfirmationDialog(
                                            icon: ImageAssets.kDeleteIcon,
                                            title: 'Event Deleted!',
                                            message:
                                                'Event deleted successfully.',
                                            primaryButtonText: 'Ok',
                                            onPrimaryPressed: () {
                                              Navigator.pop(context);
                                              Get.back();
                                            },
                                          ),
                                    );
                                  },
                                ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                // Title & Price
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Concert: ${event.location}',
                        style: getmediumStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.kStatisticsScreen),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(ImageAssets.kGraphIcon),
                          SizedBox(width: 5.0),
                          Text(
                            'View Statistics',
                            style: getboldStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Rest of the body like date, time, description, etc.
            // You can keep the same layout here
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date and Time
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "29",
                              style: getsemiboldStyle(
                                color: ColorManager.kWhiteColor,
                              ),
                            ),
                            Text(
                              "December",
                              style: getRegularStyle(color: Colors.grey),
                            ),
                          ],
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Tuesday",
                              style: getsemiboldStyle(
                                color: ColorManager.kWhiteColor,
                              ),
                            ),
                            Text(
                              "10:00 PM - End",
                              style: getRegularStyle(color: Colors.grey),
                            ),
                          ],
                        ),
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
                    ),
                    SizedBox(height: 20),
                    // Tickets Available
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tickets Sold",
                          style: getsemiboldStyle(
                            color: ColorManager.kWhiteColor,
                          ),
                        ),
                        Text(
                          "100/125",
                          style: getRegularStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    // About This Event
                    Text(
                      'About this event:',
                      style: getmediumStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
                      style: getRegularStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 20),

                    // Description
                    Text(
                      'Description',
                      style: getboldStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '''Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.
                      ''',
                      style: getRegularStyle(color: Colors.white70),
                    ),
                    SizedBox(height: 20),
                    // Container(
                    //   height: 200,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(20),
                    //     color: Colors.grey[300],
                    //   ),
                    //   child: ClipRRect(
                    //     borderRadius: BorderRadius.circular(12),
                    //     child: GoogleMap(
                    //       onMapCreated: (controller) {
                    //         mapController = controller;
                    //       },
                    //       initialCameraPosition: CameraPosition(
                    //         target: _initialPosition,
                    //         zoom: 14.0,
                    //       ),
                    //       myLocationEnabled: true,
                    //       myLocationButtonEnabled: true,
                    //       markers: {
                    //         Marker(
                    //           markerId: MarkerId("initial"),
                    //           position: _initialPosition,
                    //           infoWindow: InfoWindow(title: "My Location"),
                    //         ),
                    //       },
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),

            // Buy Tickets Button
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 21,
                  vertical: 10.0,
                ),
                child: CustomButton(
                  text: 'Edit Events',
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.kCreateEventScreen,
                      arguments: {'isEditEvent': true},
                    );
                    // if (_formKey.currentState!.validate()) {
                    //Get.toNamed(AppRoutes.kBuyTicketScreen);
                    // }
                  },
                ),
              ),
            ),
            // SafeArea(
            //   child: Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            //     child: ElevatedButton(
            //       style: ElevatedButton.styleFrom(
            //         minimumSize: Size(double.infinity, 50),
            //         // backgroundColor:  LinearGradient(
            //         //   colors: [Color(0xFFFEC63D), Color(0xFFFEC63D)],
            //         // ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(30),
            //         ),
            //       ),
            //       onPressed: () {
            //         // Handle buy tickets action
            //       },
            //       child: Text(
            //         'Buy Tickets',
            //         style: TextStyle(
            //           color: Colors.black,
            //           fontWeight: FontWeight.bold,
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        );
      }),
    );
  }
}

// class EventDetailScreen extends StatelessWidget {
//   const EventDetailScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor:ColorManager.kAppBlackColor,
//       body: Column(
//         children: [
//           // Header with Image and overlay
//           Stack(
//             children: [
//               SizedBox(
//                 height: 300,
//                 width: double.infinity,
//                 child: Image.asset(
//                 ImageAssets.kClub1,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Container(
//                 height: 300,
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Colors.black.withOpacity(0.7),
//                       Colors.transparent
//                     ],
//                     begin: Alignment.bottomCenter,
//                     end: Alignment.topCenter,
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 50,
//                 left: 20,
//                 child:  Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: ColorManager.kWhiteColor.withOpacity(0.2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: IconButton(
//                       onPressed: () => Get.back(),
//                       icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
//                     ),
//                   ),
//                 ),
//               ),
//               Positioned(
//                 top: 50,
//                 right: 20,
//                 child:   Obx(
//                       () => IconButton(
//                     icon: Icon(
//                       event.isFavorite.value
//                           ? Icons.favorite
//                           : Icons.favorite_border,
//                       color:
//                       event.isFavorite.value
//                           ? ColorManager.primaryDark
//                           : ColorManager.primary,
//                     ),
//                     onPressed: () {
//                       event.isFavorite
//                           .toggle(); // ✅ This updates RxBool directly
//                     },
//                   ),
//                 ),
//
//                 // IconButton(
//                 //   icon: Icon(Icons.favorite_border, color: Colors.white),
//                 //   onPressed: () {},
//                 // ),
//               ),
//               Positioned(
//                 bottom: 20,
//                 left: 20,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Oliver Tree',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'Concert: Budapest, Hungary',
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 16,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Positioned(
//                 bottom: 20,
//                 right: 20,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     '\$45.90',
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//
//           // Event Details Section
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Date and Time
//                   Row(
//                     children: [
//                       Icon(Icons.calendar_today, color: Colors.white70),
//                       SizedBox(width: 10),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             '29 December',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                             ),
//                           ),
//                           Text(
//                             'Tuesday 10:00 PM - End',
//                             style: TextStyle(
//                               color: Colors.white54,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//
//                   // Tickets Available
//                   Row(
//                     children: [
//                       Icon(Icons.confirmation_number, color: Colors.white70),
//                       SizedBox(width: 10),
//                       Text(
//                         'Tickets Available: 10',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//
//                   // About This Event
//                   Text(
//                     'About this event:',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                   SizedBox(height: 20),
//
//                   // Description
//                   Text(
//                     'Description',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 8),
//                   Text(
//                     'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                   SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ),
//
//           // Buy Tickets Button
//           SafeArea(
//             child: Padding(
//               padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   minimumSize: Size(double.infinity, 50),
//                   // backgroundColor:  LinearGradient(
//                   //   colors: [Color(0xFFFEC63D), Color(0xFFFEC63D)],
//                   // ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//                 onPressed: () {
//                   // Handle buy tickets action
//                 },
//                 child: Text(
//                   'Buy Tickets',
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
