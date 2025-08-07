import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';

class UserAccountCard extends ConsumerWidget {
  const UserAccountCard({
    super.key,
    this.screenWidth,
    // this.sixtyOfScreenSize,
    required this.leadingLogo,
    this.onTap,
    required this.subTitleText,
    required this.title,
    this.trailing,
    required this.titleColor,
    required this.subTitleColor,
    required this.subTitleDouble,
    required this.subTitleFontWeight,
    required this.titleDouble,
    required this.titleFontWeight,
    required this.leadingLogoContainerColor,
    this.entireWidgetOnTap,
  });

  final double? screenWidth;
  // final double? sixtyOfScreenSize;
  final Widget leadingLogo;
  final Widget? trailing;
  final String title;
  final String subTitleText;
  final VoidCallback? onTap;
  final Color titleColor;
  final Color subTitleColor;
  final double titleDouble;
  final FontWeight titleFontWeight;
  final double subTitleDouble;
  final FontWeight subTitleFontWeight;
  final Color leadingLogoContainerColor;
  final VoidCallback? entireWidgetOnTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var themeMode = ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);
    return InkWell(
      onTap: entireWidgetOnTap,
      child: Container(
        height: 75.h,
        width: screenWidth!.w,
        color: AppColors.kTransparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  // width: 220.w,
                  // height: 57.h,
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 2.w,
                          vertical: 2.h,
                        ),
                        height: 40.h,
                        width: 40.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: leadingLogoContainerColor,
                        ),
                        child: leadingLogo,
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      SizedBox(
                        width: 140.w,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: title,
                              fontSize: titleDouble,
                              fontWeight: titleFontWeight,
                              fontFamily: TTexts.satoshiFont,
                              color: titleColor,
                              maxLines: 2,
                            ),
                            Gap(5.h),
                            TextView(
                              text: subTitleText,
                              fontSize: subTitleDouble,
                              fontWeight: subTitleFontWeight,
                              fontFamily: TTexts.satoshiFont,
                              color: subTitleColor,
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                InkWell(
                  onTap: onTap,
                  child: trailing ?? const SizedBox.shrink(),
                )
              ],
            ),

          ],
        ),
      ),
    );
  }
}
