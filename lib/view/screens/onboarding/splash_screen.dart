
import 'package:sylo/src/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void didChangeDependencies() {
    ref.watch(onboardingViewModel).checkUser(context);
    // ref.watch(dashboardViewModel).getDeviceLocation();
    // ref.watch(themeViewModel).checkThemeMode();
    super.didChangeDependencies();
  }

  // @override
  // void initState() {
  //   super.initState();
  //   // Call checkUser  once when the widget is initialized
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     ref.read(onboardingViewModel).checkUser (context);
  //   });
  // }

  // @override
  // void initState() {
  //   super.initState();
  // }

  // @override
  // void initState() {
  //   Timer(const Duration(seconds: 3),
  //           ()=>navigateReplace(context, const OnboardingScreen()));
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    ref.watch(themeViewModel);
   /// var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.kWhite,
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageView.asset(
              AppImagesPngs.syloMobileLogoWhite,
              height: 138.h,
              width: 138.w,
            ),

          ],
        ),
      ),
    );
  }
}
