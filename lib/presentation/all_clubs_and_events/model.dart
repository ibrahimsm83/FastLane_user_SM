import 'package:get/get.dart';

class EventModel {
  final String title;
  final String location;
  final String date;
  final String month;
  final String day;
  final String time;
  final String price;
  final String image;
  final bool isFree;
  RxBool isFavorite; // ✅ Use RxBool instead of plain bool

  EventModel({
    required this.title,
    required this.location,
    required this.date,
    required this.month,
    required this.day,
    required this.time,
    required this.price,
    required this.image,
    required this.isFree,
    bool isFavorite = false,
  }): isFavorite = isFavorite.obs; // ✅ Make it observable;
}
