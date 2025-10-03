import 'package:cached_network_image/cached_network_image.dart';
import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import '../../controller/my_events_controller.dart';
import 'controller/dashboard_controller.dart';


class HomeScreen extends StatelessWidget {
  String imageBaseUrl;

   HomeScreen({super.key, required this.imageBaseUrl});
  final splashController = Get.find<SplashController>();
  final myEventsController    =  Get.put(MyEventsController());

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());



    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        editRow("My Club"),
        _buildClubBox(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 20.0),
          child: CustomButton(
            text: AppStrings.kCreateEvent,
            onTap: () {
              Get.toNamed(
                AppRoutes.kCreateEventScreen,
                arguments: {'isEditEvent': false},
              );
            },
          ),
        ),
        _buildSectionHeader("My Events", controller),
        // _buildHorizontalCardList(latestClubs),
        Obx(() {
          return _buildHorizontalCardList(
            myEventsController.myEventsList,
            myEventsController.isLoading.value,
          );
        }),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildClubBox() {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            /// Check image available or not
            (splashController.userInfo.value?.userImages?.isNotEmpty ?? false)
                ? CachedNetworkImage(
              imageUrl:
              "$imageBaseUrl/${splashController.userInfo.value!.userImages!.first}",
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => Container(
                color: Colors.black,
                child: const Center(
                  child: Text(
                    "No Image",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
                : Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black,
              child: const Center(
                child: Text(
                  "No Image",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            /// Overlay content (Name + Address)
            Padding(
              padding: const EdgeInsets.only(left: 10.0, bottom: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    splashController.userInfo.value?.userName ?? '',
                    style: getboldStyle(
                      color: ColorManager.kWhiteColor,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      SvgPicture.asset(ImageAssets.kLocation),
                      const SizedBox(width: 5.0),
                      Expanded(
                        child: Text(
                          splashController.userInfo.value?.userAddress ?? '',
                          style: getmediumStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    //   Container(
    //   //ß width: 160,
    //   height: 200,
    //   margin: const EdgeInsets.symmetric(horizontal: 16.0),
    //   decoration: BoxDecoration(
    //     borderRadius: BorderRadius.circular(10),
    //     image: DecorationImage(
    //       image: NetworkImage("${imageBaseUrl}/${splashController.userInfo.value?.userImages?.first}"),
    //       //AssetImage(ImageAssets.kClub1),
    //       fit: BoxFit.cover,
    //     ),
    //   ),
    //   child: Padding(
    //     padding: EdgeInsets.only(left: 10.0, bottom: 10.0),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.stretch,
    //       mainAxisAlignment: MainAxisAlignment.end,
    //       children: [
    //         Text(
    //     splashController.userInfo.value?.userName??'',
    //           // "Red Rocks Amphitheatre",
    //
    //           style: getboldStyle(
    //             color: ColorManager.kWhiteColor,
    //             fontSize: 14,
    //           ),
    //         ),
    //         SizedBox(height: 4),
    //         Row(
    //           children: [
    //             SvgPicture.asset(ImageAssets.kLocation),
    //             SizedBox(width: 5.0),
    //             Text(
    //               splashController.userInfo.value?.userAddress??'',
    //               //"18300 W Alameda Pkwy, Morrison",
    //               style: getmediumStyle(
    //                 color: ColorManager.kWhiteColor,
    //                 fontSize: 10,
    //               ),
    //             ),
    //           ],
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }

  Widget editRow(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: getextraboldStyle(
              color: ColorManager.kWhiteColor,
              fontSize: 20,
            ),
          ),
          GestureDetector(
            onTap:
                () => Get.toNamed(
                  AppRoutes.kClubEditProfileScreen,
                ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.kHintTextColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Icon(Icons.edit, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, HomeController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: getextraboldStyle(
              color: ColorManager.kWhiteColor,
              fontSize: 20,
            ),
          ),
          TextButton(
            onPressed:
                () => controller.viewAll(),
            child: Text(
              "View all",
              style: TextStyle(
                color: ColorManager.primary,
                fontFamily: FontConstants.fontFamily,
                fontWeight: FontWeightManager.semibold,
                decoration: TextDecoration.underline,
                decorationColor: ColorManager.primary,
                decorationStyle: TextDecorationStyle.solid,
                fontSize: AppSize.s14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCardList(List<EventListModel> event,bool isLoading) {

    if (isLoading) {
      // 👇 Shimmer Placeholder List
      return SizedBox(
        height: 210,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 5, // kitne shimmer cards dikhane hain
          itemBuilder: (_, __) {
            return Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                width: 160,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
        ),
      );
    }

    if (event.isEmpty) {
      // 👇 No Events State
      return SizedBox(
        height: 210,
        child: Center(
          child: Text(
            "No Events",
            style: getmediumStyle(
              color: ColorManager.kWhiteColor,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: event.length,
        itemBuilder: (_, index) {
          return GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.kEventDetailScreen),
            child:Container(
            width: 160,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  /// Cached Network Image
                  CachedNetworkImage(
                    imageUrl: "${imageBaseUrl}/${event[index].images ?? ''}",
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade300,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade400,
                      child: const Center(
                        child: Icon(Icons.error, color: Colors.red),
                      ),
                    ),
                  ),

                  /// Overlay Content
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    event[index].startDatetime != null
                                        ? DateFormat('dd').format(DateTime.parse(event[index].startDatetime!))
                                        : '',
                                    style: getmediumStyle(
                                      color: ColorManager.kWhiteColor,
                                      fontSize: 8,
                                    ),
                                  ),
                                  Text(
                                    event[index].startDatetime != null
                                        ? DateFormat('MMM').format(DateTime.parse(event[index].startDatetime!))
                                        : '',
                                    style: getmediumStyle(
                                      color: ColorManager.kWhiteColor,
                                      fontSize: 8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    event[index].name ?? "",
                                    style: getboldStyle(
                                      color: ColorManager.kWhiteColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    color: ColorManager.primary,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
                                    child: Text(
                                      event[index].entryType ?? '',
                                      style: getboldStyle(
                                        color: ColorManager.kWhiteColor,
                                        fontSize: 8,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              event[index].userAddress ?? '',
                              style: getmediumStyle(
                                color: ColorManager.kWhiteColor,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              event[index].startDatetime != null
                                  ? DateFormat('hh:mm a').format(DateTime.parse(event[index].startDatetime!))
                                  : '',
                              style: getmediumStyle(
                                color: ColorManager.kWhiteColor,
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Container(
            //   width: 160,
            //   margin: const EdgeInsets.only(right: 8),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(10),
            //     image: DecorationImage(
            //       image:NetworkImage("${imageBaseUrl}/${event[index].images ?? ''}"),
            //       //AssetImage(event[index].imageUrl),
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            //   child: Column(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Align(
            //         alignment: Alignment.topRight,
            //         child: Padding(
            //           padding: const EdgeInsets.all(10.0),
            //           child: Container(
            //             height: 30,
            //             width: 30,
            //             decoration: BoxDecoration(
            //               color: Colors.white.withOpacity(0.6),
            //               shape: BoxShape.circle,
            //             ),
            //             child: Center(
            //               child: Column(
            //                 mainAxisSize: MainAxisSize.min,
            //                 children: [
            //                   Text(
            //                     event[index].startDatetime != null
            //                         ? DateFormat('dd').format(DateTime.parse(event[index].startDatetime!))
            //                         : '',
            //                     style: getmediumStyle(
            //                       color: ColorManager.kWhiteColor,
            //                       fontSize: 8,
            //                     ),
            //                   ),
            //                   Text(
            //
            //                     event[index].startDatetime != null
            //                         ? DateFormat('MMM').format(DateTime.parse(event[index].startDatetime!))
            //                         : '',
            //                     // event[index].startDateTime.split(' ')[1],
            //                     // 'Jan',
            //                     style: getmediumStyle(
            //                       color: ColorManager.kWhiteColor,
            //                       fontSize: 8,
            //                     ),
            //                   ),
            //                 ],
            //               ),
            //             ),
            //           ),
            //         ),
            //       ),
            //       Padding(
            //         padding: EdgeInsets.symmetric(
            //           horizontal: 5.0,
            //           vertical: 8.0,
            //         ),
            //         child: Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           children: [
            //             Row(
            //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //               children: [
            //                 Text(
            //                   event[index].name??"",
            //                   style: getboldStyle(
            //                     color: ColorManager.kWhiteColor,
            //                     fontSize: 14,
            //                   ),
            //                 ),
            //                 Container(
            //                   decoration: BoxDecoration(
            //                     color: ColorManager.primary,
            //                     borderRadius: BorderRadius.circular(15),
            //                   ),
            //                   child: Padding(
            //                     padding: const EdgeInsets.symmetric(
            //                       horizontal: 8.0,
            //                       vertical: 5.0,
            //                     ),
            //                     child: Text(
            //                       event[index].entryType??'',
            //                       style: getboldStyle(
            //                         color: ColorManager.kWhiteColor,
            //                         fontSize: 8,
            //                       ),
            //                     ),
            //                   ),
            //                 ),
            //               ],
            //             ),
            //             SizedBox(height: 4),
            //             Text(
            //               event[index].userAddress??'',
            //               style: getmediumStyle(
            //                 color: ColorManager.kWhiteColor,
            //                 fontSize: 10,
            //               ),
            //             ),
            //
            //             Text(
            //               event[index].startDatetime != null
            //                   ?DateFormat('hh:mm a').format(DateTime.parse(event[index].startDatetime!))
            //                   : '',
            //               style: getmediumStyle(
            //                 color: ColorManager.kWhiteColor,
            //                 fontSize: 8,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
          );
        },
      ),
    );
  }
}
