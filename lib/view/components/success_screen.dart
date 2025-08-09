import 'package:go_router/go_router.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';

class SuccessScreen extends ConsumerStatefulWidget {
  final String title;
  final String subTitle;

  const SuccessScreen({super.key, required this.title, required this.subTitle});

  @override
  ConsumerState<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends ConsumerState<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    // Timer(const Duration(seconds: 2), () {
    //   setState(() {
    //     showLoader = true;
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    var themeMode = ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);
    return PopScope(
      onPopInvokedWithResult:  (didPop, val) async => false,
      child: Scaffold(
        // backgroundColor: AppColors.kScaffoldBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              children: [
                SizedBox(height: 194.h),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        height: 80.h,
                        width: 80.w,
                        decoration: const BoxDecoration(shape: BoxShape.circle),
                        child: Center(
                          child: ImageView.svg(
                            AppImagesSvgs.logoutIcon,
                            height: 30.h,
                            width: 30.w,
                          ),
                        ),
                      ),
                      SizedBox(height: 32.h),
                      TextView(
                        text: widget.title,
                        fontSize: 20.spMin,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 8.h),
                      TextView(
                        text: widget.subTitle,
                        color: AppColors.kTextGray,
                        fontSize: 14.spMin,
                        maxLines: 4,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    SizedBox(height: 40.h),
                    DefaultButtonMain(
                      text: TTexts.closeText,
                      onPressed: () {
                        context.go(AppRouteNames.dashboardScreen, extra: {
                          "currentIndex" : 0
                        });
                      },
                      // buttonState: ButtonState.disabled,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
