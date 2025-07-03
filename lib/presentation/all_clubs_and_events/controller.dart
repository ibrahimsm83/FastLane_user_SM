import 'package:fastline_user/export_fastilne_user.dart';
import 'package:fastline_user/presentation/all_clubs_and_events/model.dart';
import 'package:get/get.dart';

class EventController extends GetxController {

  var selectedDay = DateTime.now().obs;
  var focusedDay = DateTime.now().obs;

  var selectedFilter = ''.obs;

  var events = <EventModel>[
    EventModel(
      title: 'Oliver Tree',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: '\$45.00',
      image: ImageAssets.kClub1,
      isFree: false,
    ),
    EventModel(
      title: 'Cocktail Night',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: 'Free',
      image: ImageAssets.kClub2,
      isFree: true,
    ),

    EventModel(
      title: 'Oliver Tree',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: '\$45.00',
      image: ImageAssets.kClub1,
      isFree: false,
    ),
    EventModel(
      title: 'Cocktail Night',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: 'Free',
      image: ImageAssets.kClub2,
      isFree: true,
    ),
    EventModel(
      title: 'Oliver Tree',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: '\$45.00',
      image: ImageAssets.kClub3,
      isFree: false,
    ),
    EventModel(
      title: 'Cocktail Night',
      location: 'Budapest, Hungary',
      date: '29',
      month: 'December',
      day: 'Tuesday',
      time: '10:00 AM - 5:00 PM ',
      price: 'Free',
      image: ImageAssets.kClub4,
      isFree: true,
    ),
    // Add more events as needed
  ].obs;


  var selectedCategoryIndex = 0.obs;

  void setSelectedCategory(int index) {
    selectedCategoryIndex.value = index;
  }


  List<EventModel> get filteredEvents {
    if (selectedFilter.value == 'Free') {
      return events.where((e) => e.isFree).toList();
    }
    if (selectedFilter.value == 'Paid') {
      return events.where((e) => !e.isFree).toList();
    }
    return events;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  void clearFilter() {
    selectedFilter.value = '';
  }

  void toggleFavorite(EventModel event) {
    final index = events.indexOf(event);
    if (index != -1) {
      events[index].isFavorite.value = !events[index].isFavorite.value;
      events.refresh(); // Tell GetX to update the UI
    }
  }

  void updateSelectedDay(DateTime day) {
    selectedDay.value = day;
  }

  void updateFocusedDay(DateTime day) {
    focusedDay.value = day;
  }
}
