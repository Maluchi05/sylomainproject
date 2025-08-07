import 'package:flutter/material.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/view/screens/onboarding/splash_screen.dart';
import 'package:sylo/view_model/theme_view_model.dart';
import 'package:rebirth/rebirth.dart';

import 'config/app_theme.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then(
          (value) => runApp(
          const WidgetRebirth(materialApp: ProviderScope(child: MyApp()))));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void didChangeDependencies() {
    ref.watch(themeViewModel).init(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      // designSize:  Size(WidgetsBinding.instance.window.physicalSize.width/3, WidgetsBinding.instance.window.physicalSize.height/3),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {

        ///USING GO-ROUTER AND BOT TOAST AND OVERLAY
        return MaterialApp.router(
          routerDelegate: AppRouting.router.routerDelegate,
          routeInformationParser: AppRouting.router.routeInformationParser,
          routeInformationProvider: AppRouting.router.routeInformationProvider,
          builder: (context, child) {
            // return BotToastInit()(
            //   context,
            //   Overlay(
            //     initialEntries: [
            //       if (child != null)
            //         OverlayEntry(
            //           builder: (context) => child,
            //         ),
            //     ],
            //   ),
            // );
            return BotToastInit()(
              context,
              child ?? const SizedBox.shrink(), // Fallback if routerChild is null
            );
          },
          // themeMode: themeProvider.themeMode,
          themeMode: ThemeMode.light,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          debugShowCheckedModeBanner: false,
        );
      },

      child: const SplashScreen(),
    );
  }
}
