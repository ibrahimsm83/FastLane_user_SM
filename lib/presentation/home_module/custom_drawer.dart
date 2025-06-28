import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../export_fastilne_user.dart';


import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final VoidCallback onClose;
  final String userName;
  final String userEmail;
  final String profileImageUrl;
  final void Function(String) onMenuSelected;

  const CustomDrawer({
    super.key,
    required this.onClose,
    required this.userName,
    required this.userEmail,
    required this.profileImageUrl,
    required this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: AppSize.sizeWidth(context),
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              /// Close button
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: onClose,
                ),
              ),

              /// Profile
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(profileImageUrl),
              ),
              const SizedBox(height: 12),
              Text(
                userName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                userEmail,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 24),

              /// Menu grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _buildMenuItem(
                      icon: Icons.settings,
                      label: "Profile Settings",
                      onTap: () => onMenuSelected("profile"),
                    ),
                    _buildMenuItem(
                      icon: Icons.info_outline,
                      label: "About Us",
                      onTap: () => onMenuSelected("about"),
                    ),
                    _buildMenuItem(
                      icon: Icons.mail_outline,
                      label: "Contact Us",
                      onTap: () => onMenuSelected("contact"),
                    ),
                    _buildMenuItem(
                      icon: Icons.privacy_tip_outlined,
                      label: "Privacy Policy",
                      onTap: () => onMenuSelected("privacy"),
                    ),
                    _buildMenuItem(
                      icon: Icons.description_outlined,
                      label: "Terms & Conditions",
                      onTap: () => onMenuSelected("terms"),
                    ),
                    _buildMenuItem(
                      icon: Icons.logout,
                      label: "Logout",
                      onTap: () => onMenuSelected("logout"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.amber, width: 1),
          color: Colors.transparent,
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.amber, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.amber,
                fontSize: 13,
              ),
            )
          ],
        ),
      ),
    );
  }
}

//
// class CustomDrawer extends StatelessWidget {
//   final VoidCallback onClose;
//
//   const CustomDrawer({super.key, required this.onClose});
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       elevation: 0,
//       backgroundColor: ColorManager.kAppBlackColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(20),
//           bottomRight: Radius.circular(20),
//         ),
//       ),
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 0.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// Header with profile & close icon
//               SizedBox(height: 30),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     CircleAvatar(
//                       radius: 30,
//                       backgroundImage: NetworkImage(
//                         'https://i.pravatar.cc/150?img=4', // Replace with your profile pic
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(top: 8),
//                             child: Text("Alizabaith 235",
//                                 style: getsemiboldStyle(
//                                     color: ColorManager.kWhiteColor,
//                                     fontSize: 16)),
//                           ),
//                           Text("alizabaith@gmail.com",
//                               style: getRegularStyle(
//                                   color: ColorManager.kWhiteColor,
//                                   fontSize: 12)),
//                         ],
//                       ),
//                     ),
//                     GestureDetector(
//                       onTap: onClose,
//                       child: SvgPicture.asset(
//                         ImageAssets.kCrossIcon,
//                         height: 30,
//                         // color: Color(0xFF6A1B9A),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 30),
//
//               /// Drawer Items
//               drawerItem("Buy Subscription", ImageAssets.kHome, () {
//                 // Get.to(() => BuySubscriptionScreen());
//                 //Get.toNamed(AppRoutes.kSubscriptionPlanScreen);
//               }),
//               // drawerItem("Relationship Consultancy", ImageAssets.kNotification,
//               //         () {
//               //       //Weblink
//               //     }),
//               // drawerItem("Blocked Profiles", ImageAssets.kFavouriteBlack, () {
//               //  // Get.toNamed(AppRoutes.kBlockedProfileScreen);
//               // }),
//               // //drawerItem("My Bookings", ImageAssets.kMyBookings, () {}),
//               // drawerItem("Book Appointment", ImageAssets.kAffiliateMarketing,
//               //         () {
//               //     //  Get.toNamed(AppRoutes.kAppointmentScreen);
//               //     }),
//               // drawerItem("My Appointments", ImageAssets.kAffiliateMarketing,
//               //         () {
//               //      // Get.toNamed(AppRoutes.kBookingDetailsScreen);
//               //     }),
//               // drawerItem("Safety Notice", ImageAssets.kAffiliateMarketing, () {
//               //   //Get.toNamed(AppRoutes.kSafetyNoticeScreen);
//               // }),
//               // drawerItem("Settings", ImageAssets.kSettings, () {
//               //  // Get.toNamed(AppRoutes.kSettingsScreen);
//               // }),
//               // const Spacer(),
//               //
//               // /// Logout button
//               // GestureDetector(
//               //   onTap: () {
//               //     // handle logout
//               //   },
//               //   child: Container(
//               //     height: 60,
//               //     width: 170,
//               //     margin: const EdgeInsets.only(bottom: 20),
//               //     padding:
//               //     const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//               //     decoration: BoxDecoration(
//               //       color: Colors.white,
//               //       borderRadius: BorderRadius.only(
//               //           topRight: Radius.circular(30),
//               //           bottomRight: Radius.circular(30)),
//               //     ),
//               //     child: Row(
//               //       mainAxisSize: MainAxisSize.min,
//               //       children: [
//               //         SvgPicture.asset(
//               //           ImageAssets.kLogout,
//               //           height: 30,
//               //           color: ColorManager.primary,
//               //         ),
//               //         const SizedBox(width: 10),
//               //         Text("Logout",
//               //             style: getmediumStyle(
//               //                 color: ColorManager.primary,
//               //                 fontSize: 16,
//               //                 lineHeight: 11))
//               //       ],
//               //     ),
//               //   ),
//               // )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget drawerItem(String title, String iconPath, VoidCallback onTap) {
//     return InkWell(
//       onTap: () {
//         onClose(); // Close the drawer first
//         onTap(); // Then navigate
//       },
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
//         child: Row(
//           children: [
//             SvgPicture.asset(iconPath, color: Colors.white, height: 24),
//             const SizedBox(width: 16),
//             Text(
//               title,
//               style: getmediumStyle(
//                 color: ColorManager.kWhiteColor,
//                 fontSize: 16,
//                 lineHeight: 11,
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
