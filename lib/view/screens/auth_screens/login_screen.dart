import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view/screens/auth_screens/recover_password_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = ref.watch(authViewModel);
    var authenticationProvider = ref.watch(authViewModel);
    var themeProvider = ref.watch(themeViewModel); // Access ThemeConfig
    final themeMode = themeProvider.themeMode;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 32.h),
                TextView(
                  text: TTexts.goodToSeeAgain,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 12.h),
                TextView(
                  text: TTexts.accessYourSyloMobileAccount,
                  maxLines: 2,
                  color: AppColors.kSubText500,
                  fontSize: 16.sp,
                ),
                SizedBox(height: 24.h),
                Form(
                  key: loginFormKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        fieldLabel: TTexts.emailText,
                        hint: TTexts.loginEmailUsernameHint,
                        keyboardType: TextInputType.emailAddress,
                        controller: provider.loginEmailController,
                        validator: (value) => Validators().validateEmail(value),
                      ),
                      SizedBox(height: 12.h),
                      CustomTextField(
                        fieldLabel: TTexts.password,
                        hint: TTexts.enterPasswordText,
                        password: true,
                        validator: (value) =>
                            Validators().validateEmptyTextField(value),
                        controller: provider.loginPwdController,
                        obscureInput: provider.loginObscurePass,
                        onObscureText: provider.toggleLoginPwdVisibility,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: GestureDetector(
                    onTap: () {
                      navigatePush(context, const RecoverPasswordScreen());
                    },
                    child: forgotPassword()
                  ),
                ),
                SizedBox(height: 32.h),
                DefaultButtonMain(
                  text: TTexts.logIn,
                  buttonState: provider.buttonLoginState!.buttonState,
                  onPressed: () {
                    if (loginFormKey.currentState!.validate()) {
                      loginFormKey.currentState!.save();
                      authenticationProvider.userLogin(context);
                    }
                  },
                ),

                SizedBox(height: 16.h),
                doNotHaveAccount(),
              ],
            ),
          ),
        ),
      ),
    );
  }


  doNotHaveAccount() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '${TTexts.dontHaveAnAccount} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16.sp,
            fontFamily: TTexts.satoshiFont,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(
                text: TTexts.signUp,
                style: TextStyle(
                  color: AppColors.kPrimary1,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: TTexts.satoshiFont,
                  decorationColor: AppColors.kPrimary1,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () =>
                      navigateGoRouterPush(context, AppRouteNames.registrationScreen)),
          ],
        ),
      ),
    );

  }
  forgotPassword() {
    return RichText(
      text: TextSpan(
        text: '${TTexts.forgotPasswordText} ',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 16.sp,
          fontFamily: TTexts.satoshiFont,
          fontWeight: FontWeight.w400,
        ),
        children: <TextSpan>[
          TextSpan(
              text: TTexts.resetIt,
              style: TextStyle(
                color: AppColors.kPrimary1,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                fontFamily: TTexts.satoshiFont,
                decorationColor: AppColors.kPrimary1,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () =>
                    navigateGoRouterPush(context, AppRouteNames.resetPasswordScreen)),
        ],
      ),
    );

  }


  themeSelectors() {
    var themeProvider= ref.watch(themeViewModel); // Access ThemeConfig
    final themeMode = themeProvider.themeMode;

    return Column(children: [

      RadioListTile<ThemeMode>(
          title: const Text('Light Theme'),
          value: ThemeMode.light,
          groupValue: themeMode,
          onChanged: (value) async {
            SharedPreferences prefs  =
            await SharedPreferences.getInstance();
            themeProvider.setThemeMode(value!);
            prefs.setBool('isDarkTheme', false);
            // navigateGoRouterReplace(context, AppRouteNames.splashScreen);

          }
      ),
      RadioListTile<ThemeMode>(
        title: const Text('Dark Theme'),
        value: ThemeMode.dark,
        groupValue: themeMode,
        onChanged: (value) async{
          SharedPreferences prefs  =
          await SharedPreferences.getInstance();
          themeProvider.setThemeMode(value!);
          prefs.setBool('isDarkTheme', true);
          // navigateGoRouterReplace(context, AppRouteNames.splashScreen);
        },
      ),
      RadioListTile<ThemeMode>(
        title:  TextView(text: 'System Default', color: themeMode == ThemeMode.light? Colors.red: themeMode == ThemeMode.system? Colors.green: Colors.white),
        value: ThemeMode.system,
        groupValue: themeMode,
        onChanged: (value) async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          themeProvider.setThemeMode(value!);
          prefs.remove('isDarkTheme'); // Clear specific theme preference
          // navigateGoRouterReplace(context, AppRouteNames.splashScreen);

        },
      ),
    ],);
  }
}

