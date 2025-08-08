import 'package:flutter/material.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';


import 'animated_bottom_sheet.dart';

class LogoutBottomSheet {
  void displayLogoutOptionModalSheet(BuildContext context, {
    required VoidCallback onLogout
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
                  // double horizontalPadding = screenSize.width < 600 ? 10.0 : 16.0;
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
                    child:  Padding(
                      padding: const EdgeInsets.only(
                        // bottom: MediaQuery.of(context).viewInsets.bottom +
                        //     verticalPadding,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                             LogoutOption(onLogout:onLogout,)
                          ],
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
}

class LogoutOption extends StatefulWidget {
  final VoidCallback onLogout;

  const LogoutOption({super.key, required this.onLogout});

  @override
  State<LogoutOption> createState() =>
      _LogoutOptionState();
}

class _LogoutOptionState extends State<LogoutOption> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric( vertical: 16.h,horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           SizedBox(height: 24.h,),
          SizedBox(height: 16.h,),
          Center(
            child: TextView(
              textAlign: TextAlign.center,
              text: TTexts.logoutConfirmText,
              fontSize: 22.spMin,
              maxLines: 2,
              fontWeight: FontWeight.w600
              
            ),
           
          ),
          SizedBox(height: 16.h,),
           TextView(
            textAlign: TextAlign.center,
            text: TTexts.logoutText,
            fontSize: 14.spMin,
            fontWeight: FontWeight.w400,
          ),

          SizedBox(height: 50.h,),
          Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                   DefaultButtonMain(
              color: AppColors.kWhite,
              text: TTexts.noDontLogout,
              borderColor: AppColors.kGrayBorder,
              textColor: AppColors.kTextBlack,
              width: 188.w,
              onPressed: (){
                navigateGoRouterBack(context);
              },
            
            ),
             
            SizedBox(height: 15.h,),
             SizedBox(width:12.w,),
             DefaultButtonMain(
              color:AppColors.kdarkLighter,
              text: TTexts.yesLogoutText,
              width: 188.w,
              onPressed: widget.onLogout,
            
            ),
              
                    ],
                  ),
          ),
        ]
    )
    
    ); 
  }
}
