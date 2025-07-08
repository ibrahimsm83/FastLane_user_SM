import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/all_clubs_and_events/controller.dart';
import 'package:fastline_user/presentation/all_clubs_and_events/model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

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
            Row(
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: ColorManager.kHintTextColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_sharp,
                        color: Colors.white,
                      ),
                      // IconButton(
                      //   onPressed: () => Get.back(),
                      //   icon: Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
                      // ),
                    ),
                  ),
                ),
                Flexible(child: _buildSearchBar()),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                InkWell(
                  onTap: ()=>Get.toNamed(AppRoutes.kFilterScreen),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: Row(
                      children: [
                        Icon(Icons.filter_list, color: Colors.white),
                        SizedBox(width: 10.0),
                        Text(
                          "Filters ",
                          style: getRegularStyle(color: ColorManager.kWhiteColor),
                        ),
                      ],
                    ),
                  ),
                ),
                //  SizedBox(width: 20.0),
                Expanded(child: Categories(context)),
              ],
            ),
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
                      onTap: () => Get.toNamed(AppRoutes.kEventDetailScreen),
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

  Widget Categories(BuildContext context) {
    return Obx(
      () => ToggleButtonList(
        selected: controller.selectedCategoryIndex.value,
        callback: (int index) {
          controller.setSelectedCategory(index);
          if (controller.selectedCategoryIndex.value == 0) {
            showCalendarBottomSheet(context);
          }
          // Optional: add your pageController.jumpToPage(index);
        },
        categories: _categories,
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.only(right: 16, left: 8.0),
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
                              style: getboldStyle(
                                color: ColorManager.kBlackColor,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 3.0),
                            Text(
                              event.location,
                              style: getmediumStyle(
                                color: ColorManager.kBlackColor,
                                fontSize: 12,
                              ),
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
                            color:
                                event.isFavorite.value
                                    ? ColorManager.primaryDark
                                    : ColorManager.primary,
                          ),
                          onPressed: () {
                            event.isFavorite
                                .toggle(); // ✅ This updates RxBool directly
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
                          Text(
                            event.month,
                            style: getRegularStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.day,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            event.time,
                            style: getRegularStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: ColorManager.primary.withOpacity(0.3),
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

  void showCalendarBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.7,
            maxChildSize: 1.0,
            minChildSize: 0.5,
            builder: (_, controller) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ColorManager.kWhiteColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox.shrink(),
                        Text(
                          "Filter",
                          style: getsemiboldStyle(
                            color: ColorManager.kBlackColor,
                            fontSize: 22,
                          ),
                        ),
                        InkWell(
                          onTap: () => Get.back(),
                          child: Icon(Icons.cancel),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.0),
                    calenderWidget(),
                    SizedBox(height: 10.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 21),
                      child: CustomButton(
                        text: AppStrings.kContinue,
                        onTap: () {
                          print("on taped---");
                        },
                      ),
                    ),
                    //SizedBox(height: 10.0),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget calenderWidget() {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.kWhiteColor,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Obx(
        () => TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.utc(2030, 3, 14),
          focusedDay: controller.focusedDay.value,
          //_focusedDay,
          daysOfWeekVisible: true,
          selectedDayPredicate: (day) {
            // return isSameDay(_selectedDay, day);
            return isSameDay(controller.selectedDay.value, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            // setState(() {
            //   _selectedDay = selectedDay;
            //   _focusedDay = focusedDay; // update `_focusedDay` here as well
            // });
            controller.updateSelectedDay(selectedDay);
            controller.updateFocusedDay(focusedDay);
          },
          daysOfWeekHeight: 42,

          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: getboldStyle(
              color: ColorManager.kBlackColor,
              fontSize: 16,
            ),
            weekendStyle: getboldStyle(
              color: ColorManager.kRedColor,
              fontSize: 16,
            ),
            //decoration: BoxDecoration(shape: BoxShape.circle, color: ColorManager.kWhiteColor,

            //),
          ),

          headerStyle: HeaderStyle(
            // Customize the text style of week day labels here
            headerPadding: const EdgeInsets.symmetric(horizontal: 40.0),
            formatButtonVisible: false,
            titleCentered: true,
            leftChevronVisible: true,
            titleTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: ColorManager.kBlackColor,
              fontSize: 18,
            ),
            rightChevronMargin: const EdgeInsets.only(right: 0),
            rightChevronIcon: Container(
              padding: const EdgeInsets.all(4.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ColorManager.secondary,
                    ColorManager.primaryDark,
                  ], // Static gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chevron_right, color: ColorManager.kBlackColor),
            ),
            leftChevronIcon: Container(
              padding: const EdgeInsets.all(4.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ColorManager.secondary,
                    ColorManager.primaryDark,
                  ], // Static gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.chevron_left, color: ColorManager.kBlackColor),
            ),
            leftChevronMargin: const EdgeInsets.only(left: 0),
          ),
          calendarStyle: CalendarStyle(
            defaultTextStyle: getsemiboldStyle(
              color: ColorManager.kBlackColor,
              fontSize: 15,
            ),

            // tableBorder: TableBorder(
            //   borderRadius: BorderRadius.all(Radius.circular(10.0)),
            //   top: BorderSide(color: Colors.grey.shade200,),right: BorderSide(color: Colors.grey.shade200),
            // left: BorderSide(color: Colors.grey.shade200,),bottom: BorderSide(color: Colors.grey.shade200,),
            // ),
            todayTextStyle: getboldStyle(
              color: ColorManager.kBlackColor,
              fontSize: 16,
            ),
            outsideTextStyle: getsemiboldStyle(
              color: ColorManager.kGreyColor,
              fontSize: 15,
            ),
            selectedTextStyle: getsemiboldStyle(
              color: ColorManager.kWhiteColor,
              fontSize: 15,
            ),
            // outsideDecoration: ,
            todayDecoration: BoxDecoration(
              color: ColorManager.secondary,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: ColorManager.primary,
              shape: BoxShape.circle,
            ),
            // weekendDecoration: BoxDecoration(
            //     shape: BoxShape.circle, color: Colors.grey.withOpacity(0.3)),
            weekendTextStyle: getsemiboldStyle(
              color: ColorManager.kRedColor,
              fontSize: 15,
            ),
          ), // Change the color as needed
        ),
      ),
    );
  }
}
