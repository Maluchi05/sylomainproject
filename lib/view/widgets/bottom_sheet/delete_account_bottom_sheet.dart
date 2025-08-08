import 'package:flutter/material.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';

import 'animated_bottom_sheet.dart';

class DeleteAccountBottomSheet {
  void displayDeleteAccountOptionModalSheet(BuildContext context, {
    required VoidCallback onDeleteAccount,
     required VoidCallback onConfirm,
  }) {
    // Get screen size
    final screenSize = MediaQuery.of(context).size;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      showDragHandle: false,
      // barrierColor: Colors.white,
      sheetAnimationStyle: AnimationStyle(
          duration: const Duration(milliseconds: 500),
          reverseDuration: const Duration(milliseconds: 300)),
      builder: (BuildContext context) {
        return AnimatedBottomSheet(
          bottomSheetContent: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  // final width = MediaQuery.of(context).size.width;
                  // final deviceHeight = MediaQuery.of(context).size.height;
                  //
                  // double horizontalPadding =
                  //     screenSize.width < 600 ? 10.0 : 16.0;
                  // double verticalPadding = screenSize.width < 600 ? 18.0 : 24.0;
                  //
                  // double modalHeight = screenSize.height < 700
                  //     ? deviceHeight * 0.30
                  //     : deviceHeight * 0.30;
                  return Container(
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20.r),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          // bottom: MediaQuery.of(context).viewInsets.bottom +
                          //     verticalPadding,
                          ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [ DeleteAccountOption(onDeleteAccount: onDeleteAccount,)],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  void displayNotificationOptionModalSheet(BuildContext context, void setState) {}
}

class DeleteAccountOption extends StatefulWidget {
  final VoidCallback onDeleteAccount;
  const DeleteAccountOption({super.key, required this.onDeleteAccount});

  @override
  State<DeleteAccountOption> createState() => _DeleteAccountOptionState();
}

class _DeleteAccountOptionState extends State<DeleteAccountOption> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 24.h,),
          SizedBox(height: 16.h,),
          TextView(
            textAlign: TextAlign.center,
            text: TTexts.deleteBccountText,
            fontSize: 22.spMin,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(
            height: 12.h,
          ),
          TextView(
             textAlign: TextAlign.center,
            text: TTexts.deleteAccConfirmText,
            fontSize: 14.spMin,
            maxLines: 4,
            fontWeight: FontWeight.w400,
          ),
          SizedBox(
            height: 30.h,
          ),
         Center(child: 
         Row(
           // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               DefaultButtonMain(
                color: AppColors.kWhite,
                text: TTexts.noDontDelete,
                borderColor: AppColors.kGrayBorder,
                textColor: AppColors.kTextBlack,
                width: 188.w,
                onPressed: () {
                  navigateGoRouterBack(context);
                },
              ),
              SizedBox(
              width: 12.h,
              ),
                 DefaultButtonMain(
                text: TTexts.yesDeleteAccText,
                color: AppColors.kRed,
                width: 188.w,
                onPressed: widget.onDeleteAccount,
              ),
            ],
          )
         )
        ],
      ),
    );
  }
}
