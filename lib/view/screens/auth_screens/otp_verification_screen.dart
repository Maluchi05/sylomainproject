
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view_model/auth/auth_view_model.dart';
import 'package:sylo/view_model/theme_view_model.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pin_code_fields/pin_code_fields.dart';


class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String email;
  final String pwd;
  final String title;
  final String subTitle;
  final bool isForgotPassword;
  // final  VoidCallback? onPressed;

  const OtpVerificationScreen(
      {super.key,
        required this.email,
        required this.pwd,
        required this.title,
        required this.subTitle,
        this.isForgotPassword = false});

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState
    extends ConsumerState<OtpVerificationScreen> {
  final pinFormKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    var authProvider = ref.watch(authViewModel);
    ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 20.0.w,
              vertical: 40.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: widget.title,
                  fontSize: 24.spMin,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(
                  height: 12.h,
                ),
                // TextView(
                //   text: widget.subTitle,
                //   maxLines: 3,
                //   textAlign: TextAlign.start,
                //   textStyle: theme.textTheme.titleMedium,
                // ),

                Text.rich(
                  TextSpan(
                    text: widget.subTitle,
                    style: TextStyle(
                      fontFamily: TTexts.satoshiFont,
                      fontSize: 15.spMin,
                      fontWeight: FontWeight.w400,
                      color: AppColors.kSubTextOnboarding,
                    ),
                    children: [
                      TextSpan(
                          text: ' ${widget.email}',
                          style: TextStyle(
                            color: AppColors.kPrimary1,
                            fontSize: 15.spMin,
                            fontWeight: FontWeight.w600,
                            fontFamily: TTexts.satoshiFont,

                          ),

                            )
                    ],
                  ),
                ),
                SizedBox(
                  height: 33.h,
                ),
                Form(
                  key: pinFormKey,
                  child: PinCodeTextField(
                    // obscureText: true,
                    animationDuration: const Duration(
                      milliseconds: 300,
                    ),
                    appContext: context,
                    length: 4,
                    //controller: authProvider.pinCodeController,
                    hintCharacter: '',
                    hintStyle: const TextStyle(
                      color: AppColors.kNeutralTextGrey,
                      fontFamily: TTexts.satoshiFont,
                    ),
                    onChanged: (value) =>
                        authProvider.updateVerifyButtonState(value),
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    keyboardType: TextInputType.number,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                        borderWidth: 1.r,
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(12.r),
                        fieldHeight: 64.h,
                        fieldWidth: 62.w,
                        inactiveColor: AppColors.kGrayBorderPin,
                        // inactiveFillColor: AppColors.kWhite,
                        selectedFillColor: AppColors.kAshBlue,
                        activeColor: AppColors
                            .kPrimary1, // The color of the border of the active PIN code cell (digit being currently entered).
                        activeFillColor: AppColors
                            .kAshBlue, // The color to fill the background of the active PIN code cell.
                        selectedColor: AppColors
                            .kPrimary1 // The color of the border of the selected PIN code cell.,
          
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                authProvider.isResendingOTP
                    ? const Center(child: CircularProgressIndicator( color: AppColors.kPrimary1,))
                    : Center(
                  child:
                  Text.rich(
                    TextSpan(
                      text: TTexts.didNotReceiveOtpText,
                      style: TextStyle(
                        fontFamily: TTexts.satoshiFont,
                        fontSize: 14.spMin,
                        fontWeight: FontWeight.w400,
                        color: theme.colorScheme.primary,
                      ),
                      children: [
                        TextSpan(
                            text: ' ${TTexts.resendOTPText}',
                            style: TextStyle(
                              color: AppColors.kPrimary1,
                              fontSize: 14.spMin,
                              fontWeight: FontWeight.w700,
                              fontFamily: TTexts.satoshiFont,

                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                authProvider
                                    .resendOTP(context,
                                    email: widget.email.toString())
                                    .then((value) {
                                });
                              })
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 40.h,
                ),
                DefaultButtonMain(
                  text: TTexts.verifyText,
                  buttonState: authProvider.buttonVerifyState!.buttonState,
                  onPressed: () {
                    if (pinFormKey.currentState!.validate()) {
                      pinFormKey.currentState!.save();
                      // navigatePush(context, const CreatePasswordScreen());
                      authProvider.verifyFPwdEmail(context,
                          email: widget.email,
                          isForgotPassword: widget.isForgotPassword, pwd: widget.pwd);
                    }
                  },
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}