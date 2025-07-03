import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/all_clubs_and_events/controller.dart';
import 'package:fastline_user/presentation/all_clubs_and_events/model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllClubsAndEventsScreen extends StatelessWidget {
  final EventController controller = Get.put(EventController());

  AllClubsAndEventsScreen({super.key});

  List _categories = ["Date", "Free Entry", "Paid Entry"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Search Bar
            _buildSearchBar(),
            const SizedBox(height: 16),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      Icon(Icons.filter_list, color: Colors.white),
                      SizedBox(width: 10.0),
                      Text("Filters ",style: getRegularStyle(color: ColorManager.kWhiteColor),),
                    ],
                  ),
                ),
              //  SizedBox(width: 20.0),
                Expanded(child: Categories()),
              ],
            ),
            // Filter Row
            // Obx(
            //   () => SingleChildScrollView(
            //     scrollDirection: Axis.horizontal,
            //     padding: const EdgeInsets.symmetric(horizontal: 16),
            //     child: Row(
            //       children: [
            //         Icon(Icons.filter_list, color: Colors.white),
            //         SizedBox(width: 20.0),
            //
            //         FilterChip(
            //           label: Text('Date'),
            //           selected: controller.selectedFilter.value == 'Date',
            //           onSelected: (_) => controller.setFilter('Date'),
            //           selectedColor: Colors.amber,
            //           backgroundColor: Colors.transparent,
            //           labelStyle: TextStyle(color: Colors.white),
            //         ),
            //         SizedBox(width: 8),
            //         FilterChip(
            //           label: Text('Free Entry'),
            //           selected: controller.selectedFilter.value == 'Free',
            //           onSelected: (_) => controller.setFilter('Free'),
            //           selectedColor: Colors.amber,
            //           backgroundColor: Colors.grey.shade800,
            //           labelStyle: TextStyle(color: Colors.white),
            //         ),
            //         SizedBox(width: 8),
            //         FilterChip(
            //           label: Text('Paid Entry'),
            //           selected: controller.selectedFilter.value == 'Paid',
            //           onSelected: (_) => controller.setFilter('Paid'),
            //           selectedColor: Colors.amber,
            //           backgroundColor: Colors.grey.shade800,
            //           labelStyle: TextStyle(color: Colors.white),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            SizedBox(height: 12),
            // Event List
            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.filteredEvents.length,
                  itemBuilder: (context, index) {
                    final event = controller.filteredEvents[index];
                    return GestureDetector(
                      onTap: () {},
                      //=> Get.to(() => EventDetailScreen(event: event)),
                      child: _buildEventCard(event),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Categories() {
    return Obx(
      () => ToggleButtonList(
        selected: controller.selectedCategoryIndex.value,
        callback: (int index) {
          controller.setSelectedCategory(index);
          // Optional: add your pageController.jumpToPage(index);
        },
        categories: _categories,
      ),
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

  Widget _buildEventCard(EventModel event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                event.image,
                width: 100,
                height: 130,
                fit: BoxFit.fitHeight,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              style: getboldStyle(color: ColorManager.kBlackColor,fontSize: 16)
                            ),
                            SizedBox(height: 3.0),
                            Text(
                                event.location,
                                style: getmediumStyle(color: ColorManager.kBlackColor,fontSize: 12)
                            ),
                          ],
                        ),
                      ),
                      Obx(
                            () => IconButton(

                          icon: Icon(
                            event.isFavorite.value
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: event.isFavorite.value ? ColorManager.primaryDark : ColorManager.primary,
                          ),
                          onPressed: () {
                            event.isFavorite.toggle(); // ✅ This updates RxBool directly
                          },
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.date,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(event.month, style:getRegularStyle(color:   Colors.grey)),
                          ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.day,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(event.time, style:getRegularStyle(color:   Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color:ColorManager.primary.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: ColorManager.primaryDark),
                    ),
                    child: Text(
                      event.price,
                      style: getboldStyle(color: ColorManager.kBlackColor),
                    ),
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
