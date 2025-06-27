import 'package:get/get.dart';
import '../../../export_fastilne_user.dart';


class AppPages {
  static final List<GetPage> routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.kOnboardingScreen,
      page: () => OnboardingScreen(),
    ),
    GetPage(
      name: AppRoutes.kOnboardingWelcomeScreen,
      page: () => OnBoardingWelcomeScreen(),
    ),
    GetPage(
      name: AppRoutes.kLogin,
      page: () => LoginPage(),
    ),
    GetPage(
      name: AppRoutes.kSignupScreen,
      page: () => SignupScreen(),
    ),
    GetPage(
      name: AppRoutes.kOtpSendScreen,
      page: () => OtpSendScreen(),
    ),
       GetPage(
      name: AppRoutes.kOtpVerifyScreen,
      page: () => OtpVerifyScreen(),
    ),
   GetPage(
      name: AppRoutes.kChangeOrResetPasswordScreen,
      page: () => ChangeOrResetPasswordScreen(),
    ),

 //    GetPage(
 //      name: AppRoutes.kHomeScreen,
 //      page: () => HomeScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kEditProfileScreen,
 //      page: () => EditProfileScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kDatingFilterScreen,
 //      page: () => DatingFilterScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kProfileDetailsScreen,
 //      page: () => ProfileDetailsScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kFullImageViewScreen,
 //      page: () => FullImageViewScreen(),
 //    ),
 //
 //    GetPage(
 //      name: AppRoutes.kHookMessageScreen,
 //      page: () => HookMessageScreen(),
 //    ),
 //
 //    GetPage(
 //      name: AppRoutes.kSubscriptionPlanScreen,
 //      page: () => SubscriptionPlanScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kSettingsScreen,
 //      page: () => SettingsScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kWhoViewYourProfileScreen,
 //      page: () => WhoViewYourProfileScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kNotificationScreen,
 //      page: () => NotificationScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kNotificationSetting,
 //      page: () => NotificationSetting(),
 //    ),
 //  GetPage(
 //      name: AppRoutes.kLocationPrivacyScreen,
 //      page: () => LocationPrivacyScreen(),
 //    ),
 //
 // GetPage(
 //      name: AppRoutes.kProfileVisibilityScreen,
 //      page: () => ProfileVisibilityScreen(),
 //    ),
 //
 // GetPage(
 //      name: AppRoutes.kBlockedProfileScreen,
 //      page: () => BlockedProfileScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kEditProfileInfoScreen,
 //      page: () => EditProfileInfoScreen(),
 //    ),
 //
 //    GetPage(
 //      name: AppRoutes.kHelpCenterScreen,
 //      page: () => HelpCenterScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kAboutUsScreen,
 //      page: () => AboutUsScreen(),
 //    ),
 //  GetPage(
 //      name: AppRoutes.kPrivacyPolicyScreen,
 //      page: () => PrivacyPolicyScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kContactUsScreen,
 //      page: () => ContactUsScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kFAQScreen,
 //      page: () => FAQScreen(),
 //    ),
 //    GetPage(
 //      name: AppRoutes.kSubscriptionSettingScreen,
 //      page: () => SubscriptionSettingScreen(),
 //    ),
 //
 //    GetPage(
 //      name: AppRoutes.kSubscriptionLogScreen,
 //      page: () => SubscriptionLogScreen(),
 //    ),
 //
 //    GetPage(
 //      name: AppRoutes.kIncognitoModeScreen,
 //      page: () => IncognitoModeScreen(),
 //    ),

    // Add more routes as needed
  ];
}
