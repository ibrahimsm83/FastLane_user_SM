import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'controller/dashboard_controller.dart';
import 'model/event_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        _buildSearchBar(),
        const SizedBox(height: 16),
        _buildFilterGrid(controller),
        const SizedBox(height: 15),
        _buildSectionHeader("Browse Latest Clubs", controller),
        _buildHorizontalCardList(latestClubs),
        const SizedBox(height: 10),
        _buildSectionHeader("Events Near You", controller),
        _buildHorizontalCardList(nearbyEvents),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                style: const TextStyle(color: Colors.white),
                readOnly: true,
                onTap: ()=>Get.toNamed(AppRoutes.kAllClubsAndEventsScreen),
                decoration: const InputDecoration(

                  border: InputBorder.none,
                  hintText: "Search clubs",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterGrid(HomeController controller) {
    final filterOptions = [
      {"label": AppStrings.kFreeEntry, "icon": ImageAssets.kFreeEntry},
      {"label": AppStrings.kTrending, "icon": ImageAssets.kTrending},
      {"label": AppStrings.kTonight, "icon": ImageAssets.kTonight},
      {"label": AppStrings.kVIPAccess, "icon": ImageAssets.kVipAccess},
      {"label": AppStrings.kOpenNow, "icon": ImageAssets.kOpenNow},
      {"label": AppStrings.kLadiesFree, "icon": ImageAssets.kLadiesFree},
      {"label": AppStrings.kNewlyListed, "icon": ImageAssets.kNewlyListed},
      {
        "label": AppStrings.kStudentFriendly,
        "icon": ImageAssets.kStudentFriendly,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filterOptions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (_, index) {
          final item = filterOptions[index];
          return GestureDetector(
            onTap: () => controller.navigateToFilter(item['label'] ?? ''),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ColorManager.primary, width: 1),
                color: Colors.transparent,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(item['icon'] ?? '', height: 30),
                  const SizedBox(height: 6),
                  Text(
                    item['label'] ?? '',
                    textAlign: TextAlign.center,
                    style: getboldStyle(
                      color: ColorManager.kWhiteColor,
                      fontSize: 9,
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
            onPressed: () => controller.viewAll(title),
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

  Widget _buildHorizontalCardList(List<EventItem> event) {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: event.length,
        itemBuilder: (_, index) {
          return
            GestureDetector(
              onTap: ()=>Get.toNamed(AppRoutes.kEventDetailScreen),
              child: Container(
              width: 160,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  image: AssetImage(event[index].imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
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
                                event[index].startDateTime.split(' ')[0],
                                style: getmediumStyle(
                                  color: ColorManager.kWhiteColor,
                                  fontSize: 8,
                                ),
                              ),
                              Text(
                                event[index].startDateTime.split(' ')[1],
                                // 'Jan',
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
                    padding: EdgeInsets.symmetric(horizontal: 5.0, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              event[index].eventName,
                              style: getboldStyle(
                                color: ColorManager.kWhiteColor,
                                fontSize: 14,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: ColorManager.primary,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 5.0,
                                ),
                                child: Text(
                                  event[index].paymentType,
                                  style: getboldStyle(
                                    color: ColorManager.kWhiteColor,
                                    fontSize: 8,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          event[index].location,
                          style: getmediumStyle(
                            color: ColorManager.kWhiteColor,
                            fontSize: 10,
                          ),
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
