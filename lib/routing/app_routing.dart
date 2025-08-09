import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sylo/src/screens.dart';
import 'package:sylo/view/components/transaction_history_details_card.dart';
import 'package:sylo/view/screens/auth_screens/reset_password_screen.dart';



final GlobalKey<NavigatorState> appNavKey = GlobalKey<NavigatorState>();

class AppRouting {
  static final GoRouter router = GoRouter(
    navigatorKey: appNavKey,
    initialLocation: AppRouteNames.splashScreen,
    observers: [BotToastNavigatorObserver()],
    routes: [
      GoRoute(
        path: AppRouteNames.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRouteNames.dashboardScreen,
        builder: (context, state) {
          final extra = state.extra as Map<dynamic, dynamic>?;
          final int currentIndex = extra?['currentIndex'] ?? 0;
          return DashBoardScreen( currentIndex:  currentIndex,);
        },
      ),
      // GoRoute(
      //   path: AppRouteNames.welcomeScreen,
      //   builder: (context, state) => const WelcomeScreen(),
      // ),
      GoRoute(
        path: AppRouteNames.changePasswordScreen,
        builder: (context, state) => const ChangePasswordScreen(),
      ),

      GoRoute(
        path: AppRouteNames.userDetailsScreen,
        builder: (context, state) => const UserDetailsScreen(),
      ),
      GoRoute(
        path: AppRouteNames.resetPasswordScreen,
        builder: (context, state) => const ResetPasswordScreen(),
      ),

      GoRoute(
        path: AppRouteNames.recoverPasswordScreen,
        builder: (context, state) => const RecoverPasswordScreen(),
      ),
      // GoRoute(
      //   path: AppRouteNames.createNewPasswordScreen,
      //   builder: (context, state) => const CreatePasswordScreen(),
      // ),

      GoRoute(
        path: AppRouteNames.searchScreen,
        builder: (context, state) => const SearchScreen(),
      ),


      // GoRoute(
      //   path: AppRouteNames.createNewPasswordScreen,
      //   builder: (context, state) => const ResetPasswordScreen(),
      // ),
      GoRoute(
        path: AppRouteNames.loginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRouteNames.registrationScreen,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRouteNames.onboardingScreen,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            transitionDuration: const Duration(milliseconds: 500),
            key: state.pageKey,
            child: const OnboardingScreen(),
            transitionsBuilder: (context, animation, secAnimation, child) {
              return FadeTransition(
                opacity: CurveTween(curve: Curves.easeIn).animate(animation),
                child: child,
              );
            },
          );
        },
      ),

      GoRoute(
        path: AppRouteNames.verifyEmailOtpScreen,
        builder: (context, state) {
          final extra = state.extra as Map<dynamic, dynamic>?;
          final email = extra?['email'] ?? 'Email';
          final title = extra?['title'] ?? 'title';
          final password = extra?['password'] ?? 'password';
          final subTitle = extra?['subTitle'] ?? 'subTitle';
          return OtpVerificationScreen(
            title: title,
            email: email,
            pwd: password,
            subTitle: subTitle,
          );
        },
      ),


      GoRoute(
        path: AppRouteNames.trxDetailsScreen,
        builder: (context, state) {
          final extra = state.extra as Map<dynamic, dynamic>?;
          final trxResponseModel = extra?['trxResponseModel'];
          return TransactionHistoryDetailsCard(trxResponseModel: trxResponseModel);
        },
      ),

      GoRoute(
        path: AppRouteNames.kycSetUpScreen,
        builder: (context, state) => const KycSetUpScreen(),
      ),

      GoRoute(
        path: AppRouteNames.profileScreen,
        builder: (context, state) => const ProfileScreen(),
      ),

         GoRoute(
        path: AppRouteNames.savedItems,
        builder: (context, state) => const SavedItems(),
      ),

      GoRoute(
        path: AppRouteNames.customerSupportScreen,
        builder: (context, state) => const CustomerSupportScreen(),
      ),

      GoRoute(
        path: AppRouteNames.termsAndConditions,
        builder: (context, state) => const TermsAndConditions(),
      ),

         GoRoute(
        path: AppRouteNames.walletScreen,
        builder: (context, state) => const WalletScreen(),
      ),

    ],
  );
}

class AppRouteNames {
  static const String splashScreen = '/splash-screen';
  static const String onboardingScreen = "/onboarding-screen";
  static const String dashboardScreen = '/dashboard-screen';
  // static const String welcomeScreen = '/welcome-screen';
  static const String searchScreen = '/Search-screen';

  //AuthScreens
  static const String loginScreen = '/login-screen';
  static const String registrationScreen = '/registration-screen';
  static const String resetPasswordScreen = '/reset-password-screen';
  static const String recoverPasswordScreen = '/recover-password-screen';
  // static const String createNewPasswordScreen = '/create-new-password-screen';
  static const String verifyEmailOtpScreen = '/verify-email-otp-screen';
  static const String kycSetUpScreen = '/kyc-setup-screen';

  //Schedule Routing Ends Here

  //Profile Routing Starts Here
  // static const String setUpProfileScreen = '/set-up-profile-screen';
  static const String profileScreen = '/profile-screen';
  static const String savedItems = '/saved-items';
  static const String changePasswordScreen = '/change-password-screen';
  static const String userDetailsScreen = '/user-profile-screen';
  static const String customerSupportScreen = '/customer-support-screen';
  static const String termsAndConditions = '/ terms-and-conditions';
  static const String trxDetailsScreen = '/trx_details_screen';
  static const String kycSelfieVerification = '/kyc_selfie_verification';
  static const String referralScreen = '/referral_screen';
  static const String numberofInvites = '/number_of_invites';
  static const String amountRedeemed = '/amount_redeemed';
  static const String referEarn = '/refer_earn';
  static const String leaderboardRe = '/leaderboard_rn';
  static const String preferencesScreen = '/preferences_screen';
  static const String userPreferences = '/user_preferences';
  static const String convertCurrencyScreen = '/convert_currency_screen';
  static const String walletScreen = '/wallet-screen';
}

navigateGoRouterReplace(BuildContext context, String routeName) {
  context.go(routeName);
}

void navigateGoRouterPush(BuildContext context, String routeName) {
  context.push(routeName);
}

void navigateGoRouterBack(BuildContext context) {
  context.pop();
}
