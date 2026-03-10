// ignore_for_file: deprecated_member_use

import 'package:fastline_user/controller/notification_controller.dart';
import 'package:fastline_user/presentation/home_module/controller/dashboard_controller.dart';
import 'package:fastline_user/presentation/home_module/qr_scanner_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controller/StaticContentController.dart';
import '../../export_fastilne_user.dart';
import '../in_app_web_view_screen/in_app_web_view_screen.dart';
import 'my_profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  AppInfoModel? _appInfo;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final GlobalKey<AnimatedDrawerContainerState> _drawerKey;
  final HomeController homeController = Get.put(HomeController());
  final splashController = Get.find<SplashController>();

  @override
  void initState() {
    _drawerKey = GlobalKey<AnimatedDrawerContainerState>();
    _loadUserInfo();
    super.initState();
  }

  void _loadUserInfo() async {
    final appInfoModel = await SharedPreferencesHelper.getAppInfo();
    if (appInfoModel != null) {
      setState(() {
        _appInfo = appInfoModel;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileImage =
        (_appInfo?.appImageUrl != null &&
                splashController.userInfo.value?.userImages?.isNotEmpty == true)
            ? '${_appInfo!.appImageUrl!.trim().endsWith('/') ? _appInfo?.appImageUrl!.trim() : '${_appInfo?.appImageUrl!.trim()}/'}${splashController.userInfo.value?.userImages?.first}'
            : null; // null if no image
    return AnimatedDrawerContainer(
      key: _drawerKey,
      drawerContent: CustomDrawer(
        onClose: () => _drawerKey.currentState?.closeDrawer(),
        userName: splashController.userInfo.value?.userName ?? '',
        userEmail: splashController.userInfo.value?.userEmail ?? '',
        profileImageUrl: profileImage ?? '',
        onMenuSelected: (menuKey) {
          _drawerKey.currentState?.closeDrawer(); // Close drawer first
          // Then navigate
          switch (menuKey) {
            case 'attendees':
              Get.toNamed(AppRoutes.kAllAttendeesScreen);
              break;
            case 'about':
              Get.toNamed(
                AppRoutes.kAboutUsScreen,
                arguments: {
                  'type': StaticContentType.about,
                  'appBarTitle': AppStrings.kAboutUs,
                },
              );
              break;
            // case 'contact':
            //   Get.toNamed(AppRoutes.kContactUsScreen);
            //   break;
            case 'privacy':
              Get.toNamed(
                AppRoutes.kAboutUsScreen,
                arguments: {
                  'type': StaticContentType.privacy,
                  'appBarTitle': AppStrings.kPrivacyPolicy,
                },
              );
              break;
            case 'terms':
              Get.toNamed(
                AppRoutes.kAboutUsScreen,
                arguments: {
                  'type': StaticContentType.terms,
                  'appBarTitle': AppStrings.kTermsAndConditions,
                },
              );
              break;
            case 'logout':
              showDialog(
                context: context,
                builder:
                    (_) => CustomConfirmationDialog(
                      icon: ImageAssets.kDeleteIcon,
                      title: 'Logout!',
                      message: 'Are you sure you want to logout?',
                      primaryButtonText: 'Yes',
                      secondaryButtonText: 'No',
                      onPrimaryPressed: () {
                        Get.back();
                        homeController.logout();
                        // Get.offAllNamed(AppRoutes.kLogin);
                      },
                      onSecondaryPressed: () {
                        Get.back();
                      },
                    ),
              );
              break;
          }
        },
      ),

      child: Scaffold(
        key: _scaffoldKey,
        // attach the key here
        backgroundColor: ColorManager.kAppBlackColor,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Obx(
            () => AppBar(
              backgroundColor: Colors.transparent,
              leading: GestureDetector(
                onTap: () => _drawerKey.currentState?.openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorManager.kHintTextColor,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(ImageAssets.kSideManu),
                    ),
                  ),
                ),
              ),
              title: Text(
                homeController.currentIndex.value == 0
                    ? "Home"
                    : homeController.currentIndex.value == 1
                    ? "My Events"
                    : homeController.currentIndex.value == 2
                    ? "My Profile"
                    : "Notifications",
                style: getmediumStyle(
                  color: ColorManager.kWhiteColor,
                  fontSize: 20,
                  lineHeight: 14,
                ),
              ),
              centerTitle: true,
              actions:
                  // homeController.currentIndex.value == 1
                  //     ? [
                  //       Padding(
                  //         padding: const EdgeInsets.all(8.0),
                  //         child: Container(
                  //           decoration: BoxDecoration(
                  //             color: ColorManager.kHintTextColor,
                  //             shape: BoxShape.circle,
                  //           ),
                  //           child: IconButton(
                  //             iconSize: 24,
                  //             icon: Icon(Icons.add, color: Colors.white),
                  //             onPressed: () {
                  //               Get.toNamed(AppRoutes.kSubscriptionPlanScreen);
                  //             },
                  //           ),
                  //         ),
                  //       ),
                  //     ]
                  //     :
                  homeController.currentIndex.value == 2
                      ? [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorManager.primary,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              iconSize: 20,
                              icon: Icon(Icons.edit, color: Colors.white),
                              onPressed: () {
                                Get.toNamed(AppRoutes.kClubEditProfileScreen);
                                // setState(() {
                                //   isEditing = !isEditing;
                                // });
                              },
                            ),
                          ),
                        ),
                      ]
                      // 🔥🔥 NEW CONDITION FOR NOTIFICATION TAB (index = 3)
                      : homeController.currentIndex.value == 3
                      ? [
                        /// Get NotificationController
                        GetBuilder<NotificationController>(
                          init: NotificationController(),
                          builder: (notifyController) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: ColorManager.kHintTextColor,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  iconSize: 22,
                                  icon: Icon(
                                    Icons.refresh,
                                    color: Colors.white,
                                  ),
                                  // 🔥 API CALL
                                  onPressed: () {
                                    notifyController.fetchNotificationList();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ]
                      : [],
            ),
          ),
        ),

        extendBody: true,

        /// 👇 Floating Action Button for Barcode Scanner
        floatingActionButton: FloatingActionButton(
          backgroundColor: ColorManager.primary,
          child: const Icon(Icons.qr_code_scanner, color: Colors.white),
          onPressed: () async {
            final result = await Get.to(() => const QRScannerScreen());

            if (result != null && result.toString().isNotEmpty) {
              print("ibrahim qr code is :");
              final url = result.toString();
              Uri uri = Uri.parse(url);
              String? purchaseId = uri.queryParameters['ticket_purchase'];

              if (purchaseId != null) {
                // API call
               await homeController.ticketStatusUpdate(context, int.parse(purchaseId));
              }

              // 👇 Check valid URL
              if (Uri.tryParse(url)?.hasAbsolutePath ?? false) {
                // Open In-App WebView instead of system browser
                Get.to(
                  () => InAppWebViewScreen(url: url, title: "Ticket View"),
                );
              } else {
                Get.snackbar(
                  'Invalid QR',
                  'Scanned code is not a valid link',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.redAccent,
                  colorText: Colors.white,
                );
              }
            }
          },
        ),

        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  scrollDirection: Axis.horizontal,
                  physics: NeverScrollableScrollPhysics(),
                  controller: homeController.pageController,
                  onPageChanged: homeController.onPageChanged,
                  // onPageChanged: (val) {
                  //   setState(() {
                  //     _currentIndex = val;
                  //   });
                  // },
                  children: <Widget>[
                    HomeScreen(imageBaseUrl: _appInfo?.appImageUrl ?? ''),
                    MyEventsScreen(imageBaseUrl: _appInfo?.appImageUrl ?? ''),
                    MyProfileScreen(appInfo: _appInfo ?? AppInfoModel.empty()),
                    // FavoritesScreen(),MyProfileScreen
                    NotificationScreen(
                      imageBaseUrl: _appInfo?.appImageUrl ?? '',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavBar(),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(26.0),
          topRight: Radius.circular(26.0),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ColorManager.secondary, ColorManager.primaryDark],
              // Static gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Obx(
            () => BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: homeController.currentIndex.value,
              backgroundColor: Colors.transparent,
              showUnselectedLabels: true,
              selectedFontSize: 0.0,
              unselectedFontSize: 0.0,
              elevation: 0.0,
              onTap: homeController.changeTab,
              items: [
                bottomNavbaritem(
                  title: AppStrings.kHome,
                  IconName:
                      homeController.currentIndex.value == 0
                          ? ImageAssets.kHomeBlack
                          : ImageAssets.kHome,
                  currentindex: 0,
                  selectedColor: Colors.black,
                  unselectedColor: Colors.black45,
                ),
                bottomNavbaritem(
                  title: AppStrings.kMyEvents,
                  IconName:
                      homeController.currentIndex.value == 1
                          ? ImageAssets.kmyEventsBlack
                          : ImageAssets.kmyEventsBlack,
                  currentindex: 1,
                  selectedColor: Colors.black,
                  unselectedColor: Colors.black45,
                ),
                bottomNavbaritem(
                  title: AppStrings.kMyProfile,
                  IconName:
                      homeController.currentIndex.value == 2
                          ? ImageAssets.kUser
                          : ImageAssets.kUser,
                  currentindex: 2,
                  selectedColor: Colors.black,
                  unselectedColor: Colors.black45,
                ),
                bottomNavbaritem(
                  title: AppStrings.kNotifications,
                  IconName:
                      homeController.currentIndex.value == 3
                          ? ImageAssets.kNotificationBlack
                          : ImageAssets.kNotification,
                  currentindex: 3,
                  selectedColor: Colors.black,
                  unselectedColor: Colors.black45,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem bottomNavbaritem({
    String? title,
    String? IconName,
    int? currentindex,
    required Color selectedColor,
    required Color unselectedColor,
  }) {
    return BottomNavigationBarItem(
      label: "",
      icon: Padding(
        padding: const EdgeInsets.only(top: 15.0, bottom: 10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              IconName!,
              color:
                  currentindex == homeController.currentIndex.value
                      ? selectedColor
                      : unselectedColor,
            ),
            SizedBox(height: 5.0),
            Text(
              title ?? "",
              style: TextStyle(
                fontSize: 10.sp,
                color:
                    currentindex == homeController.currentIndex.value
                        ? selectedColor
                        : unselectedColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
