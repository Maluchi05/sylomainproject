import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view/screens/auth_screens/login_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class RecoverPasswordScreen extends ConsumerStatefulWidget {
  const RecoverPasswordScreen({super.key});

  @override
  ConsumerState<RecoverPasswordScreen> createState() =>
      _RecoverPasswordScreenState();
}

class _RecoverPasswordScreenState extends ConsumerState<RecoverPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final forgotPassFormKey = GlobalKey<FormState>();
    var authProvider = ref.watch(authViewModel);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color.fromARGB(255, 0, 0, 0)),
          onPressed: () {
            Navigator.pop(context); // Navigate back to the previous screen
          },
        ),
        backgroundColor: Colors.white, // Match background color
        elevation: 0, // Remove shadow for a cleaner look
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: TTexts.recoverPasswordText,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(
                  height: 12.h,
                ),
                TextView(
                  text: TTexts.enterEmailAddressToReceivePasswordText,
                  maxLines: 3,
                  fontSize: 14.sp,
                ),
                SizedBox(
                  height: 32.h,
                ),
                Form(
                  key: forgotPassFormKey,
                  child: CustomTextField(
                    fieldLabel: TTexts.emailAddressText,
                    hint: TTexts.emailAddressUsernameText,
                    controller: authProvider.forgotPwdEmailController,
                    validator: (value) => Validators().validateEmail(value),
                  ),
                ),
                SizedBox(height: 48.h),
                DefaultButtonMain(
                  text: TTexts.getResetEmail,
                  buttonState: authProvider.buttonForgotPWdState!.buttonState,
                  onPressed: () {
                    if (forgotPassFormKey.currentState!.validate()) {
                      forgotPassFormKey.currentState!.save();
                      authProvider.callForgotPwd(context);
                    }
                  },
                ),
                SizedBox(height: 30.h),
                // rememberPassword(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  rememberPassword() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '${TTexts.rememberPasswordText} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 14.sp,
            fontFamily: TTexts.satoshiFont,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(
              text: TTexts.login,
              style: TextStyle(
                color: AppColors.kPrimary1,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.kPrimary1,
                decorationStyle: TextDecorationStyle.solid,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => navigatePush(
                      context,
                      const LoginScreen(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
