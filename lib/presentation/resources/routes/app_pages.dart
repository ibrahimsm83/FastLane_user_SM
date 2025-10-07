import 'package:get/get.dart';
import '../../../export_fastilne_user.dart';
import '../../ticket_detail/ticket_details_screen.dart';

class AppPages {
  static final List<GetPage> routes = [
    GetPage(name: AppRoutes.splash, page: () => SplashScreen()),
    GetPage(name: AppRoutes.kOnboardingScreen, page: () => OnboardingScreen()),
    GetPage(
      name: AppRoutes.kOnboardingWelcomeScreen,
      page: () => OnBoardingWelcomeScreen(),
    ),
    GetPage(name: AppRoutes.kLogin, page: () => LoginPage()),
    GetPage(name: AppRoutes.kSignupScreen, page: () => SignupScreen()),
    GetPage(name: AppRoutes.kOtpSendScreen, page: () => OtpSendScreen()),
    GetPage(name: AppRoutes.kOtpVerifyScreen, page: () => OtpVerifyScreen()),
    GetPage(
      name: AppRoutes.kChangeOrResetPasswordScreen,
      page: () => ChangeOrResetPasswordScreen(),
    ),
    GetPage(name: AppRoutes.kDashboardScreen, page: () => DashboardScreen()),
    GetPage(name: AppRoutes.kAboutUsScreen, page: () => AboutUsScreen()),
    GetPage(name: AppRoutes.kContactUsScreen, page: () => ContactUsScreen()),
    // GetPage(
    //   name: AppRoutes.kProfileSettingScreen,
    //   page: () => EditProfileScreen(),
    // ),
    GetPage(
      name: AppRoutes.kTicketDetailsScreen,
      page: () => TicketDetailsScreen(),
    ),
    //
    GetPage(
      name: AppRoutes.kAllClubsAndEventsScreen,
      page: () => AllClubsAndEventsScreen(),
    ),
    //
    GetPage(
      name: AppRoutes.kEventDetailScreen,
      page: () => EventDetailScreen(),
    ),
    GetPage(name: AppRoutes.kBuyTicketScreen, page: () => BuyTicketScreen()),
    GetPage(name: AppRoutes.kFilterScreen, page: () => FilterScreen()),
    GetPage(
      name: AppRoutes.kClubEditProfileScreen,
      page: () => EditClubProfileScreen(),
    ),
    GetPage(name: AppRoutes.kStatisticsScreen, page: () => StatisticsScreen()),
    GetPage(
      name: AppRoutes.kCreateEventScreen,
      page: () => CreateEventScreen(),
    ),

    GetPage(
      name: AppRoutes.kSubscriptionPlanScreen,
      page: () => SubscriptionPlanScreen(),
    ),
    //
    GetPage(
      name: AppRoutes.kAllAttendeesScreen,
      page: () => AllAttendeesScreen(),
    ),
    GetPage(
      name: AppRoutes.kEditEventScreen,
      page: () => EditEventScreen(),
    ),
  ];
}
