import 'package:flutter/material.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class AppBars {
  static PreferredSizeWidget mainAppBar(
    BuildContext context, {
    String? text,
    Widget? trailing,
    Widget? bottom,
    double? textSize,
    void Function()? callback,
    bool isVisible = true,
    bool bottomVisible = false,
    required Color? backgroundColor,
    required Color? arrowBackColor,
    Color? titleColor,
    Color? buttonColor,
    bool? iWantToEditAProperty,
  }) {
    return AppBar(
      backgroundColor: backgroundColor,
      leadingWidth: 65.w,
      toolbarHeight: 55.h,
      leading: Visibility(
        visible: isVisible,
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, top: 12.h),
          child: GestureDetector(
              onTap: () {
                if (callback != null) {
                  callback();
                }
                navigateGoRouterBack(context);
              },
              child: Container(
                height: 35.w,
                // width:70 ,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: buttonColor?? AppColors.kWhite,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ImageView.asset(AppImagesPngs.backArrow,  height: 23.33.h, )
                ),
              )),
        ),
      ),
      title: text != null
          ? TextView(
              text: text,
              fontSize: textSize == null ? 22.spMin : textSize.spMin,
              fontFamily: TTexts.satoshiFont,
              fontWeight: FontWeight.w600,
            )
          : const SizedBox.shrink(),
      centerTitle: true,
      actions: [trailing ?? const SizedBox.shrink()],
      bottom: bottomVisible
          ? PreferredSize(
              preferredSize: const Size(0, 0), child: bottom ?? Container())
          : null,
    );
  }
}
