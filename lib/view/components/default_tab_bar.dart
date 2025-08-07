import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/utils/extensions/extensions.dart';

class DefaultTabBar extends ConsumerWidget {
  const DefaultTabBar({
    super.key,
    this.height,
    this.width,
    required this.borderRadius,
    required this.indicatorBorderRadius,
    required this.tab1,
    required this.tab2,
    required this.tabController,
    required this.tabFontSize,
    required this.tabFontWeight,
  });
  final TabController tabController;
  final double? height;
  final double? width;
  final double borderRadius;
  final double indicatorBorderRadius;
  final String tab1;
  final String tab2;
  final double tabFontSize;
  final FontWeight tabFontWeight;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var themeMode = ref.watch(themeViewModel).themeMode;
    bool isLightMode = context.isLightMode;
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
        color: isLightMode? AppColors.kTabBackgroundLight : AppColors.kTabBackgroundDark,
        border: Border.all(color: AppColors.kBorderColorTab, width: 1.w)
      ),
      child: TabBar(
          dividerColor: AppColors.kTransparent,
          controller: tabController,
          unselectedLabelColor: null,
          labelColor: AppColors.kWhite,
          indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(indicatorBorderRadius.r),
            color: AppColors.kGreenFoundation,
          ),
          // padding: EdgeInsets.only(
          //   left: 3.w,
          //   right: 3.w,
          // ),
          tabs: [
            Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text(
                  tab1,
                  style: TextStyle(
                    fontSize: tabFontSize.spMin,
                    fontFamily: TTexts.satoshiFont,
                    fontWeight: tabFontWeight,
                  ),
                )),
            Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text(
                  tab2,
                  style: TextStyle(
                    fontSize: tabFontSize.spMin,
                    fontFamily: TTexts.satoshiFont,
                    fontWeight: tabFontWeight,
                  ),
                )),
          ]),
    );
  }
}
