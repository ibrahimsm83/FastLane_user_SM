// ignore_for_file: deprecated_member_use

import 'package:fastline_user/presentation/home_module/controller/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../export_fastilne_user.dart';
import 'my_profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // late PageController _pagecontroller;
  // var _currentIndex = 0;
  // AppInfoModel? _appInfo;
  //
  // final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  // late final GlobalKey<AnimatedDrawerContainerState> _drawerKey;
  // final HomeController homeController = Get.put(HomeController());
  // final splashController = Get.find<SplashController>();
  //
  // void changePage(int index) {
  //   setState(() {
  //     _currentIndex = index;
  //   });
  //   _pagecontroller.jumpToPage(index);
  // }
  //
  AppInfoModel? _appInfo;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final GlobalKey<AnimatedDrawerContainerState> _drawerKey;
  final HomeController homeController = Get.put(HomeController());
  final splashController = Get.find<SplashController>();

  @override
  void initState() {
    // _pagecontroller = PageController(initialPage: _currentIndex);
    // _drawerKey = GlobalKey<AnimatedDrawerContainerState>();
    // _loadUserInfo();
    _drawerKey = GlobalKey<AnimatedDrawerContainerState>();
    _loadUserInfo();
    super.initState();
  }

  // void _loadUserInfo() async {
  //   // final user = await SharedPreferencesHelper.getUserInfo();
  //   final appInfoModel = await SharedPreferencesHelper.getAppInfo();
  //   print("-------app info model ");
  //   print(appInfoModel);
  //   if (appInfoModel !=null) {
  //     setState(() {
  //       _appInfo=appInfoModel;
  //     });
  //   }
  // }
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
                  'appBarTitle': AppStrings.kAboutUs,
                  'heading': 'Lorem Ipsum',
                  'description': AppStrings.kLoremIpsumDummyText,
                },
              );
              break;
            case 'contact':
              Get.toNamed(AppRoutes.kContactUsScreen);
              break;
            case 'privacy':
              Get.toNamed(
                AppRoutes.kAboutUsScreen,
                arguments: {
                  'appBarTitle': AppStrings.kPrivacyPolicy,
                  'heading': 'Lorem Ipsum',
                  'description': AppStrings.kLoremIpsumDummyText,
                },
              );
              break;
            case 'terms':
              Get.toNamed(
                AppRoutes.kAboutUsScreen,
                arguments: {
                  'appBarTitle': AppStrings.kTermsAndConditions,
                  'heading': 'Lorem Ipsum',
                  'description': AppStrings.kLoremIpsumDummyText,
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
                  homeController.currentIndex.value == 1
                      ? [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorManager.kHintTextColor,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              iconSize: 24,
                              icon: Icon(Icons.add, color: Colors.white),
                              onPressed: () {
                                Get.toNamed(AppRoutes.kSubscriptionPlanScreen);
                              },
                            ),
                          ),
                        ),
                      ]
                      : homeController.currentIndex.value == 2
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
                      : [],
            ),
          ),
        ),

        extendBody: true,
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
                    NotificationScreen(),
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
            ()=> BottomNavigationBar(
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
