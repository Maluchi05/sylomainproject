import 'package:flutter/gestures.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view_model/auth/auth_view_model.dart';
import 'package:sylo/view_model/theme_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final resetPassFormKey = GlobalKey<FormState>();
    var provider = ref.watch(authViewModel);
    ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: TTexts.resetPass,
                  color: AppColors.kPrimary1,
                  fontSize: 24.spMin,
                  fontWeight: FontWeight.w700,
                ),
                TextView(
                  text: TTexts.resetPassHintDetails,
                  maxLines: 3,
                  textStyle: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 20.0.h),
                Form(
                  key: resetPassFormKey,
                  child: PasswordValidatedFields(
                    textEditingController: provider.resetPwdController,
                    obscureInput: provider.obscureResetPass,
                    confirmPasswordWidget: CustomTextField(
                      fieldLabel: TTexts.confirmPasswordText,
                      hint: TTexts.confirmPasswordText,
                      controller: provider.resetPwdConfirmController,
                      password: true,
                      validator: (value) =>
                          Validators().validateConfirmPassword(
                            provider.resetPwdController.text,
                            provider.resetPwdConfirmController.text,
                          ),
                      obscureInput: provider.obscureResetConfirmPass,
                      onObscureText: provider.toggleResetConfirmPwdVisibility,
                      maxLines: 1,
                    ),
                    onObscureText: provider.toggleResetPwdVisibility,
                    fieldLabel: TTexts.password,
                  ),
                ),
                SizedBox(height: 40.h),
                DefaultButtonMain(
                  text: TTexts.resetPass,
                  color: AppColors.kPrimary1,
                  buttonState: provider.buttonResetPwdState!.buttonState,
                  onPressed: () {
                    if (resetPassFormKey.currentState!.validate()) {
                      resetPassFormKey.currentState!.save();
                      provider.resetPwd(context);
                    }
                  },
                ),
                SizedBox(height: 20.h),
                alreadyHaveAnAccountText(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  alreadyHaveAnAccountText() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '${TTexts.alreadyHaveAnAccountText} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16.spMin,
            fontFamily: TTexts.satoshiFont,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(
              text: TTexts.signIn,
              style: TextStyle(
                color: AppColors.kPrimary1,
                fontSize: 16.spMin,
                fontWeight: FontWeight.w600,
                fontFamily: TTexts.satoshiFont,
                decorationColor: AppColors.kPrimary1,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () =>
                    navigateGoRouterPush(context, AppRouteNames.loginScreen),
            ),
          ],
        ),
      ),
    );
  }
}
