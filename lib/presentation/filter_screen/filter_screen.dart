import 'package:fastline_user/presentation/filter_screen/controller.dart';
import 'package:fastline_user/presentation/filter_screen/placeas_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../export_fastilne_user.dart';

class FilterScreen extends StatelessWidget {
  final controller = Get.put(FilterController());

  final List<String> clubTypes = [
    'Night Club',
    'Lounge',
    'Pub',
    'Bar',
    'Rooftop',
    'Beach/Pool Club',
    'Live Music Venue',
  ];

  final List<String> entryTypes = ['Free Entry', 'Paid Entry'];

  String googleApiKey = "AIzaSyCN-orHhvX_VLrGkgwqrfU1RDUaSlyHUj0";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
        title: Text(
          "Refine Your Search",
          style: getboldStyle(color: ColorManager.kWhiteColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(() async {
              final result = await Get.to(
                () => PlaceSearchScreen(controller: controller),
              );
              if (result != null) {
                controller.selectedLocation.value = result;
              }
            }),
            Divider(color: Colors.white12),

            SizedBox(height: 10),
            _buildSectionTitle(ImageAssets.kClubType, "Club Type"),
            SizedBox(height: 20),
            Obx(
              () => Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children:
                      clubTypes.map((type) {
                        final isSelected = controller.selectedClubTypes
                            .contains(type);
                        return _buildSelectableChip(
                          type,
                          isSelected,
                          () => controller.toggleClubType(type),
                        );
                      }).toList(),
                ),
              ),
            ),

            SizedBox(height: 20),
            _buildSectionTitle(ImageAssets.kEntryType, "Entry Type"),
            SizedBox(height: 10),
            Obx(
              () => Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Wrap(
                  spacing: 10,
                  children:
                      entryTypes.map((type) {
                        final isSelected =
                            controller.selectedEntryType.value == type;
                        return _buildSelectableChip(
                          type,
                          isSelected,
                          () => controller.selectEntryType(type),
                        );
                      }).toList(),
                ),
              ),
            ),

            const Spacer(),
            SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: "Reset All",
                      borderColor: ColorManager.primary,
                      style: getsemiboldStyle(color: ColorManager.kWhiteColor),
                      onTap: controller.resetFilters,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      text: "Apply Filters",
                      onTap: () => Get.back(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String icon, String title) {
    return Row(
      children: [
        SvgPicture.asset(icon),
        SizedBox(width: 10),
        Text(title, style: getsemiboldStyle(color: Colors.white, fontSize: 14)),
      ],
    );
  }

  Widget _buildSelectableChip(
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          gradient:
              isSelected
                  ? LinearGradient(
                    colors: [ColorManager.secondary, ColorManager.primaryDark],
                    // Static gradient
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                  : null,
          border: Border.all(color: ColorManager.secondary),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: getboldStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(void Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              SvgPicture.asset(ImageAssets.kLocation),
              const SizedBox(width: 8),
              Expanded(
                child: Obx(
                  () => TextField(
                    enabled: false,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText:
                          controller.selectedLocation.isEmpty
                              ? "Location"
                              : controller.selectedLocation.value,
                      hintStyle: const TextStyle(color: Colors.grey),
                    ),
                  ),
                ),

                // TextField(
                //   onTap: onTap,
                //   style: const TextStyle(color: Colors.white),
                //   readOnly: true,
                //   decoration: const InputDecoration(
                //     border: InputBorder.none,
                //     hintText: "Location",
                //     hintStyle: TextStyle(color: Colors.grey),
                //   ),
                // ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //   Widget _buildSearchBar() {
  //     return Padding(
  //       padding: const EdgeInsets.symmetric(horizontal: 10),
  //       child: GestureDetector(
  //         onTap: () async {
  //           Prediction? prediction = await PlacesAutocomplete.show(
  //             context: Get.context!,
  //             apiKey: googleApiKey,
  //             mode: Mode.overlay, // or Mode.fullscreen
  //             language: "en",
  //             components: [Component(Component.country, "pk")], // optional
  //           );
  //
  //           if (prediction != null) {
  //             // You can extract place description or placeId here
  //             print("Selected place: ${prediction.description}");
  //
  //             // Optional: Store it in your controller
  //             // controller.selectedLocation.value = prediction.description!;
  //           }
  //         },
  //         child: Container(
  //           height: 48,
  //           decoration: BoxDecoration(
  //             color: Color(0xFF1E1E1E),
  //             borderRadius: BorderRadius.circular(12),
  //           ),
  //           padding: const EdgeInsets.symmetric(horizontal: 12),
  //           child: Row(
  //             children: [
  //               SvgPicture.asset(ImageAssets.kLocation),
  //               const SizedBox(width: 8),
  //               Expanded(
  //                 child: IgnorePointer(
  //                   child: TextField(
  //                     style: const TextStyle(color: Colors.white),
  //                     decoration: const InputDecoration(
  //                       border: InputBorder.none,
  //                       hintText: "Location",
  //                       hintStyle: TextStyle(color: Colors.grey),
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),
  //     );
}
