import 'package:fastline_user/export_fastilne_user.dart';

class EventItem {
  final String eventName;
  final String paymentType;
  final String imageUrl;
  final String location;
  final String startDateTime;

  EventItem({
    required this.eventName,
    required this.paymentType,
    required this.imageUrl,
    required this.location,
    required this.startDateTime,
  });
}

final List<EventItem> latestClubs = [
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl:ImageAssets.kClub1,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub2,
    startDateTime: '12 jun',
  ),
  // Add more items...
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub3,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub4,
    startDateTime: '12 jun',
  ),
];

final List<EventItem> nearbyEvents = [
  EventItem(
    eventName: "Event Near 1",
    paymentType: "Paid",
    location: "New York - 9:00 PM",
    imageUrl:ImageAssets.kClub4,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Event Near 2",
    paymentType: "Free",
    location: "New York - 11:00 PM",
    imageUrl: ImageAssets.kClub3,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Event Near 1",
    paymentType: "Paid",
    location: "New York - 9:00 PM",
    imageUrl: ImageAssets.kClub2,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Event Near 2",
    paymentType: "Free",
    location: "New York - 11:00 PM",
    imageUrl: ImageAssets.kClub1,
    startDateTime: '12 jun',
  ),
];


final List<EventItem> favouriteEventsList = [
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl:ImageAssets.kClub1,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub2,
    startDateTime: '12 jun',
  ),
  // Add more items...
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub3,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub4,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub2,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub3,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl:ImageAssets.kClub1,
    startDateTime: '12 jun',
  ),

  EventItem(
    eventName: "Cocktail Night",
    paymentType: 'Free',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub2,
    startDateTime: '12 jun',
  ),
  EventItem(
    eventName: "Oliver Tree",
    paymentType: 'Paid',
    location: "Budapest, Hungary - 10:00 PM",
    imageUrl: ImageAssets.kClub3,
    startDateTime: '12 jun',
  ),
];

