import 'package:fastline_user/export_fastilne_user.dart';

class NotificationItem {
  final String imageUrl;
  final String title;
  final String description;
  final String time;

  NotificationItem({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.time,
  });
}

final List<NotificationItem> notifications = [
  NotificationItem(
    imageUrl: ImageAssets.kClub1,
    title: 'Upcoming Event',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '08:39 PM',
  ),
  NotificationItem(
    imageUrl:  ImageAssets.kClub2,
    title: 'Ticket Expiry',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '6 h ago',
  ),
  NotificationItem(
    imageUrl:  ImageAssets.kClub3,
    title: 'Event Cancellations',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '8 h ago',
  ),
  NotificationItem(
    imageUrl: ImageAssets.kClub1,
    title: 'Upcoming Event',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '08:39 PM',
  ),
  NotificationItem(
    imageUrl:  ImageAssets.kClub2,
    title: 'Ticket Expiry',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '6 h ago',
  ),
  NotificationItem(
    imageUrl:  ImageAssets.kClub3,
    title: 'Event Cancellations',
    description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do.',
    time: '8 h ago',
  ),
];
