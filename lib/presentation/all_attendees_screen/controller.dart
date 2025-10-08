// import 'package:get/get.dart';
//
// class Attendee {
//   final String name;
//   final String imageUrl;
//   final String tier;
//
//   Attendee({required this.name, required this.imageUrl, required this.tier});
// }
//
// class AttendeesController extends GetxController {
//   RxList<Attendee> allAttendees = <Attendee>[
//     Attendee(name: 'Aaron Guerrero', imageUrl: 'https://i.pravatar.cc/100?img=1', tier: 'General'),
//     Attendee(name: 'Andrea Garcia', imageUrl: 'https://i.pravatar.cc/100?img=2', tier: 'VIP'),
//     Attendee(name: 'Denise Russell', imageUrl: 'https://i.pravatar.cc/100?img=3', tier: 'Early Bird'),
//     Attendee(name: 'Larry Marshall', imageUrl: 'https://i.pravatar.cc/100?img=4', tier: 'General'),
//     Attendee(name: 'Patrick Ellis', imageUrl: 'https://i.pravatar.cc/100?img=5', tier: 'VIP'),
//     Attendee(name: 'Christopher Sandoval', imageUrl: 'https://i.pravatar.cc/100?img=6', tier: 'Early Bird'),
//     Attendee(name: 'Timothy Ellis', imageUrl: 'https://i.pravatar.cc/100?img=7', tier: 'General'),
//     Attendee(name: 'Alan Collins', imageUrl: 'https://i.pravatar.cc/100?img=8', tier: 'VIP'),
//     Attendee(name: 'Brian Griffin', imageUrl: 'https://i.pravatar.cc/100?img=9', tier: 'Early Bird'),
//   ].obs;
//
//   RxString searchQuery = ''.obs;
//
//   List<Attendee> get filteredAttendees => searchQuery.value.isEmpty
//       ? allAttendees
//       : allAttendees
//       .where((a) => a.name.toLowerCase().contains(searchQuery.value.toLowerCase()))
//       .toList();
// }
