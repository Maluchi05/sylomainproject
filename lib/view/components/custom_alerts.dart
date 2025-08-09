import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';

import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

class CustomAlerts {
  void displayReceiptFormatSelectModalSheet(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r), topRight: Radius.circular(24.r)),
        ),
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SizedBox(
                // height: 500.h,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 20.0.w,
                      right: 20.0.w,
                      top: 20.0.h,
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: SingleChildScrollView(
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: TTexts.selectFormatText,
                          fontSize: 16.spMin,
                          fontWeight: FontWeight.w700,
                        ),
                        SizedBox(
                          height: 24.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildFormatTypeContainer(
                                title: TTexts.imageText,
                                iconPath: AppImagesPngs.logo,
                                onTap: () {},
                                color: AppColors.kPrimary1),
                            buildFormatTypeContainer(
                                title: TTexts.pdfText,
                                iconPath: AppImagesPngs.logo,
                                onTap: () {},
                                color: const Color(0xFFFA576A))
                          ],
                        ),
                        SizedBox(
                          height: 38.h,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        });
  }

  buildFormatTypeContainer(
      {required String title,
      required String iconPath,
      required VoidCallback onTap,
      Color? color}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
        width: 159.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ImageView.svg(
              iconPath,
              color: color,
            ),
            SizedBox(
              height: 32.h,
            ),
            TextView(
              text: title,
              fontSize: 14.spMin,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> displayCustomLoader(
    BuildContext context, {
    //
    // required bool isDismissible,
    bool? showText = true,
    String? title,
    btnOnePressed,
    btnOneText,
  }) async {
    final width = MediaQuery.of(context).size.width;
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (ctx) {
          return PopScope(
            onPopInvokedWithResult:  (didPop, val) async => false,
            child: AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r)),
              contentPadding: EdgeInsets.zero,
              content: SizedBox(
                height: 250.h,
                // height: deviceH / 3,
                width: width,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 100.h,
                        width: 100.w,
                        child: Stack(
                          children: [
                            LoadingIndicator(
                              indicatorType: Indicator.circleStrokeSpin,

                              colors: const [
                                AppColors.kPrimary1,
                              ],
                              strokeWidth: 7.w,

                              // backgroundColor: AppColors.kWhite,
                              pathBackgroundColor: AppColors.kWhite,
                            ),
                            Positioned(
                                left: 0.h,
                                right: 0.h,
                                top: 0.h,
                                bottom: 0.h,
                                child: Container()),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      showText == true
                          ? TextView(
                              text: title == null || title.isEmpty
                                  ? TTexts.holdMomentText
                                  : title,
                              fontWeight: FontWeight.w600,
                            )
                          : Container()
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

  Future<dynamic> displayExitDialog(
    BuildContext context,
  ) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: Colors.white,
          title: Center(
            child: TextView(
              text: TTexts.exitAppText,
              fontSize: 16.spMin,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: TextView(
            text: TTexts.exitAppConfirmationText,
            fontSize: 14.spMin,
            maxLines: 3,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w500,
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: DefaultButtonMain(
                    color: Colors.white,
                    width: 120.w,
                    textColor: AppColors.kPrimary1,
                    text: 'No',
                    borderColor: AppColors.kPrimary1,
                    borderRadius: 38.r,
                    height: 48.h,
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Expanded(
                  child: DefaultButtonMain(
                    color: AppColors.kPrimary1,
                    width: 120.w,
                    text: 'Yes',
                    borderColor: AppColors.kPrimary1,
                    borderRadius: 38.r,
                    height: 48.h,
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  Future<dynamic> displayWalletLoginToContinueDialog(
      BuildContext context,
      ) async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          backgroundColor: Colors.white,
          // title: Center(
          //   child: TextView(
          //     text: '',
          //     fontSize: 16.spMin,
          //     fontWeight: FontWeight.w600,
          //   ),
          // ),
          content: Padding(
            padding:  EdgeInsets.only(top: 15.h),
            child: TextView(
              text: TTexts.loginBeforeUsingThisOption,
              fontSize: 14.spMin,
              maxLines: 3,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: DefaultButtonMain(
                    color: AppColors.kGrayBorder,
                    width: 120.w,
                    textColor: AppColors.kPrimary1,
                    text: TTexts.cancel,
                    borderColor: AppColors.kGrayBorder,
                    borderRadius: 12.r,
                    height: 48.h,
                    onPressed: () {
                      Navigator.of(context).pop(false);
                    },
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Expanded(
                  child: DefaultButtonMain(
                    color: AppColors.kPrimary1,
                    width: 120.w,
                    text: TTexts.proceedText,
                    borderColor: AppColors.kPrimary1,
                    borderRadius: 12.r,
                    height: 48.h,
                    onPressed: () {
                      navigateGoRouterBack(context);
                      navigateGoRouterPush(context, AppRouteNames.loginScreen);
                    },
                  ),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  void displayFiltersModalSheet(context) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r)),
        ),
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SizedBox(
                width: double.infinity,
                // height: 500.h,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: 24.0.w,
                      right: 18.w,
                      top: 18.h,
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: SingleChildScrollView(
                    child: Column(
                      // mainAxisSize: MainAxisSize.min,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const TextView(
                              text: TTexts.filtersText,
                              fontWeight: FontWeight.w600,
                            ),
                            GestureDetector(
                                onTap: () {
                                  navigateGoRouterBack(context);
                                },
                                child: TextView(
                                  text: TTexts.closeText,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12.spMin,
                                )),
                          ],
                        ),


                        // resetFilterData
                        SizedBox(
                          height: 23.h,
                        )
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        });
  }

  // void displayTransactionDetailsModalSheet(context,
  //     {required String dateTime,
  //     required String transactionType,
  //     required String transactionForm,
  //     required String transactionId,
  //     required String status,
  //     required String balance,
  //     required int index,
  //     required String amount
  //     }) {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       backgroundColor: Colors.white,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.only(
  //             topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r)),
  //       ),
  //       builder: (BuildContext context) {
  //         return StatefulBuilder(
  //           builder: (BuildContext context, StateSetter setState) {
  //             return SizedBox(
  //               width: double.infinity,
  //               // height: 500.h,
  //               child: Padding(
  //                 padding: EdgeInsets.only(
  //                     left: 24.0.w,
  //                     right: 18.w,
  //                     top: 18.h,
  //                     bottom: MediaQuery.of(context).viewInsets.bottom),
  //                 child: SingleChildScrollView(
  //                   child: Column(
  //                     // mainAxisSize: MainAxisSize.min,
  //                     // mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       SizedBox(
  //                         height: 10.h,
  //                       ),
  //                       Row(
  //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                         children: [
  //                           TextView(
  //                             text: TTexts.transactionsDetailsText,
  //                             fontWeight: FontWeight.w600,
  //                             fontSize: 18.spMin,
  //                           ),
  //                           GestureDetector(
  //                               onTap: () {
  //                                 navigateGoRouterBack(context);
  //                               },
  //                               child: TextView(
  //                                 text: TTexts.closeText,
  //                                 fontWeight: FontWeight.w500,
  //                                 fontSize: 12.spMin,
  //                               )),
  //                           // InkWell(
  //                           //   onTap: () {
  //                           //     navigateGoRouterBack(context);
  //                           //   },
  //                           //   child: Container(
  //                           //       padding: EdgeInsets.all(3.w),
  //                           //       decoration: BoxDecoration(
  //                           //           color: Colors.black,
  //                           //           borderRadius: BorderRadius.circular(5.r)),
  //                           //       child: Icon(
  //                           //         Icons.close,
  //                           //         color: Colors.white,
  //                           //         size: 16.r,
  //                           //       )),
  //                           // )
  //                           // GestureDetector(
  //                           //     onTap: () {
  //                           //       navigateGoRouterBack(context);
  //                           //     },
  //                           //     child: TextView(
  //                           //       text: closeText,
  //                           //       fontWeight: FontWeight.w500,
  //                           //       fontSize: 12.spMin,
  //                           //     )),
  //                         ],
  //                       ),
  //                       SizedBox(
  //                         height: 16.h,
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             );
  //           },
  //         );
  //       });
  // }

  Future<void> displaySuccessDialog(
    BuildContext context, {
    required String title,
    required String subTitle,
    bool? showText = true,
    double? height,
    btnOnePressed,
    btnOneText = "Ok",
  }) async {
    final width = MediaQuery.of(context).size.width;
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) {
        return PopScope(
          onPopInvokedWithResult:  (didPop, val) async => false,
          child: AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: height ?? 304.h,
              width: width,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ImageView.asset(AppImagesPngs.successPngIcon, width: 76.w),
                    SizedBox(height: 15.h),
                    TextView(
                      text: title,
                      fontSize: 16.spMin,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 4.h),
                    TextView(
                      text: subTitle,
                      fontSize: 14.spMin,
                      fontWeight: FontWeight.w400,
                      maxLines: 3,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20.h),
                    DefaultButtonMain(
                      text: btnOneText,
                      height: 42.h,
                      width: 82.w,
                      onPressed: btnOnePressed,
                      borderRadius: 8.r,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> displayVerificationSuccessDialog(
    BuildContext context, {
    required String title,
    required String subTitle,
    bool? showText = true,
    double? height,
    btnOnePressed,
    btnOneText = "Continue",
  }) async {
    final width = MediaQuery.of(context).size.width;
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) {
        return PopScope(
          onPopInvokedWithResult: (didPop, val) async => false, // Prevents dialog dismissal on back button press
          child: AlertDialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            contentPadding: EdgeInsets.zero,
            content: SizedBox(
              height: height ?? 314.h,
              width: width,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ImageView.asset(AppImagesPngs.successPngIcon, width: 76.w),
                      SizedBox(height: 15.h),
                      TextView(
                        text: title,
                        fontSize: 16.spMin,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 4.h),
                      TextView(
                        text: subTitle,
                        fontSize: 14.spMin,
                        fontWeight: FontWeight.w400,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20.h),
                      DefaultButtonMain(
                        text: btnOneText,
                        // height: 42.h,
                        // width: 82.w,
                        onPressed: btnOnePressed,
                        borderRadius: 16.r,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  ///
  // void displayTransactionPinModalSheet(context) {
  //   showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.only(
  //             topLeft: Radius.circular(30.r), topRight: Radius.circular(30.r)),
  //       ),
  //       builder: (BuildContext context) {
  //         return StatefulBuilder(
  //           builder: (BuildContext context, StateSetter setState) {
  //             return SizedBox(
  //               // height: 500.h,
  //               child: Padding(
  //                 padding: EdgeInsets.only(
  //                     left: 24.0.w,
  //                     right: 18.w,
  //                     top: 18.h,
  //                     bottom: MediaQuery.of(context).viewInsets.bottom),
  //                 child: SingleChildScrollView(
  //                   child: Column(
  //                     // mainAxisSize: MainAxisSize.min,
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Center(
  //                         child: TextView(
  //                           text: 'Enter Transaction  Pin',
  //                           fontSize: 16.spMin,
  //                           fontWeight: FontWeight.w700,
  //                         ),
  //                       ),
  //                       SizedBox(
  //                         height: 23.h,
  //                       ),
  //                       buildPinCodeField(context),
  //                       SizedBox(
  //                         height: 15.h,
  //                       ),
  //                       Center(
  //                         child: TextButton(
  //                             onPressed: () {},
  //                             child: TextView(
  //                               text: forgotPin,
  //                               color: AppColors.kPurple,
  //                               fontWeight: FontWeight.w500,
  //                             )),
  //                       )
  //                     ],
  //                   ),
  //                 ),
  //               ),
  //             );
  //           },
  //         );
  //       });
  // }

  //
  // buildPinCodeField(BuildContext context) {
  //   // var provider = ref.watch(authViewModel);
  //   return
  //     PinCodeTextField(
  //     appContext: context,
  //     // obscuringCharacter: '*',
  //     onCompleted: (value) {
  //       _onPincodeEntered(value,context);
  //     },
  //     length: 4,
  //     // controller: provider.otpController,
  //     // obscureText: isObscure,
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     cursorColor: AppColors.kBlack,
  //     keyboardType: TextInputType.number,
  //     animationType: AnimationType.fade,
  //     onChanged: (value) {
  //       // dongleId = value;
  //       // logger.w(dongleId);
  //     },
  //     // hintCharacter: '-',
  //     hintStyle: const TextStyle(
  //       color: AppColors.kBlack,
  //       fontFamily: 'Satoshi',
  //     ),
  //
  //     pinTheme: PinTheme(
  //         shape: PinCodeFieldShape.box,
  //         borderRadius: BorderRadius.circular(6.13.r),
  //         fieldHeight: 52.h,
  //         fieldWidth: 62.w,
  //         activeColor: AppColors.kPurple,
  //         activeFillColor: AppColors.kBlack,
  //         selectedFillColor: AppColors.kBlack,
  //         disabledColor: AppColors.kBlack,
  //         inactiveFillColor: AppColors.kBlack,
  //         inactiveColor: const Color(0xff979C9E),
  //         selectedColor: AppColors.kPurple,
  //         borderWidth: 0.15.r),
  //     animationDuration: Duration(milliseconds: 300),
  //   );
  // }
  //
  //
  // void _onPincodeEntered(String pin, BuildContext context ) {
  //   print('Pincode entered: $pin');
  //   navigateGoRouterBack(context);
  //   navigatePush(context, WithdrawalSuccessScreen());
  // }
  //
  // button({required final VoidCallback onPressed, required final String text}) {
  //   return Container(
  //     height: 50.0.h,
  //     width: 160.w,
  //     decoration: BoxDecoration(
  //       gradient: AppColors.gradientTabMain,
  //       borderRadius: BorderRadius.circular(10.0.r),
  //     ),
  //     child: ButtonTheme(
  //       child: MaterialButton(
  //         padding: EdgeInsets.zero,
  //         height: 50.0.h,
  //         onPressed: onPressed,
  //         shape: RoundedRectangleBorder(
  //           borderRadius:
  //               BorderRadius.circular(10.0.r), // Adjust the radius as needed
  //         ),
  //         child: Center(
  //           child: Text(
  //             text.toString(),
  //             style: TextStyle(
  //               color: Colors.white,
  //               fontSize: 16.0.spMin,
  //               fontWeight: FontWeight.w500,
  //               fontFamily: 'Campton',
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
  //
  // buttonConfirmation(
  //     {required final VoidCallback onPressed,
  //     required final String text,
  //     LinearGradient? gradient,
  //     Color? textColor}) {
  //   return Container(
  //     height: 50.0.h,
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       gradient: gradient ?? AppColors.gradientTabMain,
  //       borderRadius: BorderRadius.circular(10.0.r),
  //     ),
  //     child: ButtonTheme(
  //       child: MaterialButton(
  //         padding: EdgeInsets.zero,
  //         height: 50.0.h,
  //         onPressed: onPressed,
  //         shape: RoundedRectangleBorder(
  //           borderRadius:
  //               BorderRadius.circular(10.0.r), // Adjust the radius as needed
  //         ),
  //         child: Center(
  //           child: Text(
  //             text.toString(),
  //             style: TextStyle(
  //               color: textColor ?? Colors.white,
  //               fontSize: 16.0.spMin,
  //               fontWeight: FontWeight.w500,
  //               fontFamily: 'Campton',
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
}

