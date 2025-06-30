import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import 'controller/dashboard_controller.dart';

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
         _buildHorizontalCardList(),
        // const SizedBox(height: 24),
        // _buildSectionHeader("Events Near You", controller),
        // _buildHorizontalCardList(),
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
            style:getboldStyle(color: ColorManager.kWhiteColor,fontSize: 18),
          ),
          TextButton(
            onPressed: () => controller.viewAll(title),
            child:  Text(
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

  Widget _buildHorizontalCardList() {
    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (_, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(
                  ImageAssets.kClub1,
                  //"https://source.unsplash.com/random/400x400?party,$index",
                ),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: 12,
                  left: 12,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Event Name",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Budapest, Hungary - 10:00 PM",
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
