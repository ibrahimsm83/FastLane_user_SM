import 'package:fastline_user/export_fastilne_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../controller/statistics_controller.dart';

class StatisticsScreen extends StatelessWidget {
  final int eventId; // 👈 receive eventId
   StatisticsScreen({super.key,}):eventId = Get.arguments?['eventId'] ?? 0;

  @override
  Widget build(BuildContext context) {
    final StatisticsController controller = Get.put(StatisticsController());

    // Fetch stats when screen opens
    controller.fetchEventStatusDetails(eventId);

    return Scaffold(
      backgroundColor: ColorManager.kAppBlackColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Statistics',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: SizedBox());
        }

        final stats = controller.eventStats.value;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              StatsCard(
                iconPath: ImageAssets.kRevenueIcon,
                title: 'Total',
                subtitle: 'Revenue',
                value: '\$${stats.totalRevenue ?? '0.00'}',
              ),
              const SizedBox(height: 16),
              StatsCard(
                iconPath: ImageAssets.kFreeEntry,
                title: 'Total',
                subtitle: 'Tickets',
                value:
                '${stats.totalTicketsSold ?? 0}/${stats.totalTicketsAvailable ?? 0}',
              ),
              const SizedBox(height: 16),
              if (stats.tiers != null && stats.tiers!.isNotEmpty)
                ...stats.tiers!.map((tier) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: StatsCard(
                    iconPath: ImageAssets.kFreeEntry,
                    title: tier.tier?.capitalizeFirst ?? '',
                    subtitle: 'Tickets',
                    value: '${tier.sold}/${tier.available}',
                  ),
                )),
            ],
          ),
        );
      }),
    );
  }
}

class StatsCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;
  final String value;

  const StatsCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.subtitle,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B1E14),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF9E8410).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(12),
            child: SvgPicture.asset(iconPath),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: getmediumStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: getlightStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: getboldStyle(
              color: Colors.white,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}


// import 'package:fastline_user/export_fastilne_user.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// class StatisticsScreen extends StatelessWidget {
//   const StatisticsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: ColorManager.kAppBlackColor,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         title: const Text(
//           'Statistics',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             StatsCard(
//               iconPath:ImageAssets.kRevenueIcon,
//               title: 'Total',
//               subtitle:'Revenue' ,
//               value: '\$350,00',
//             ),
//             const SizedBox(height: 16),
//             StatsCard(
//               iconPath:ImageAssets.kFreeEntry,
//               title: 'Total',
//               subtitle:'Tickets' ,
//               value: '521/750',
//             ),
//             const SizedBox(height: 16),
//             StatsCard(
//               iconPath:ImageAssets.kFreeEntry,
//               title: 'General',
//               subtitle:'Tickets' ,
//               value: '280/350',
//             ),
//             const SizedBox(height: 16),
//             StatsCard(
//               iconPath:ImageAssets.kFreeEntry,
//               title: 'VIP',
//               subtitle:'Tickets' ,
//               value: '241/400',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class StatsCard extends StatelessWidget {
//   final String iconPath;
//   final String title;
//   final String subtitle;
//   final String value;
//
//   const StatsCard({
//     super.key,
//     required this.iconPath,
//     required this.title,
//     required this.subtitle,
//     required this.value,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF1B1E14), // Card background from screenshot
//         borderRadius: BorderRadius.circular(12),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//       child: Row(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               color: const Color(0xFF9E8410).withOpacity(0.2),
//               shape: BoxShape.circle,
//             ),
//             padding: const EdgeInsets.all(12),
//             child: SvgPicture.asset(iconPath),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style:  getmediumStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                   ),
//                 ),
//                 Text(
//                   subtitle,
//                   style:  getlightStyle(
//                     color: Colors.white,
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             value,
//             style: getboldStyle(
//               color: Colors.white,
//               fontSize: 20,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
