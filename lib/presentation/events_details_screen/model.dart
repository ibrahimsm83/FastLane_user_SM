import 'package:get/get.dart';

class EventDetailsModel {
  final String id;
  final String name;
  final String location;
  final double price;
  final String imageUrl;
  final RxBool isFavorite;

  EventDetailsModel({
    required this.id,
    required this.name,
    required this.location,
    required this.price,
    required this.imageUrl,
    bool isFavorite = false,
  }) : isFavorite = RxBool(isFavorite);
}
