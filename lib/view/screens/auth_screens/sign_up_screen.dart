import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view/screens/auth_screens/login_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/view/widgets/loaders/loading_widget.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {

  final registrationFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var registrationProvider = ref.watch(registrationViewModel);
   // var authProvider = ref.watch(authViewModel);
    return LoadingWidget(
      isLoading: registrationProvider.isRegisteringUser,
      showText: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 34.h),
                  TextView(
                    text: TTexts.letsGetStarted,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 12.h),
                  TextView(
                    text: TTexts.itsFreeStayConnected,
                    maxLines: 2,
                    color: AppColors.kSubText500,
                    fontSize: 16.sp,
                  ),
                  SizedBox(height: 24.h),
                  Form(
                    key: registrationFormKey,
                    child: Column(
                      children: [
                        CustomTextField(
                          fieldLabel: "First Name",
                          hint: "Enter First Name",
                          controller: registrationProvider.firstNameController,
                          validator: (value) =>
                              Validators().validateEmptyField(value),
                          onChanged: (value) =>
                              registrationProvider.updateRegisterButtonState(),
                        ),
                        CustomTextField(
                          fieldLabel: "Last Name",
                          hint: "Enter Last Name",
                          controller: registrationProvider.lastNameController,
                          validator: (value) =>
                              Validators().validateEmptyField(value),
                          onChanged: (value) =>
                              registrationProvider.updateRegisterButtonState(),
                        ),
                        SizedBox(height: 12.h),
                        CustomTextField(
                          fieldLabel: TTexts.emailAddressText,
                          hint: TTexts.emailAddressUsernameText,
                          controller: registrationProvider.registerEmailController,
                          validator: (value) =>
                              Validators().validateEmail(value),
                          onChanged: (value) =>
                              registrationProvider.updateRegisterButtonState(),
                        ),
                        SizedBox(height: 12.h),
                        CustomTextField(
                          fieldLabel: TTexts.phoneNumberText,
                          hint: TTexts.phoneDigitsHintText,
                          keyboardType: TextInputType.number,
                          controller: registrationProvider.registerPhoneController,
                          validator: (value) =>
                              Validators().validatePhoneNumber(value),
                          onChanged: (value) =>
                              registrationProvider.updateRegisterButtonState(),
                        ),
                        SizedBox(height: 12.h),

                        CustomTextField(
                          fieldLabel: TTexts.dateOfBirth,
                          hint: TTexts.dobExample,
                          controller: registrationProvider.dateController,
                          keyboardType: TextInputType.text,
                          onTap: ()async{
                            FocusScope.of(context).requestFocus(FocusNode()); // Prevent keyboard from showing
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1800), // Earliest date
                              lastDate: DateTime.now(), // Latest date
                            );

                            if (pickedDate != null) {
                              // Format the date and update the text field
                          ///    String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
                           ///   registrationProvider.dateController.text = formattedDate;
                              registrationProvider.dateController.text = pickedDate.toString().split(' ')[0].toString();
                            }
                          },
                          validator: (value) =>
                              Validators().validateEmptyField(value),
                          // onChanged: (value) =>
                          //     registrationProvider.updateRegisterButtonState()

                        ),
                        SizedBox(height: 12.h),
                        PasswordValidatedFields(
                          textEditingController: registrationProvider.registerPwdController,
                          obscureInput: registrationProvider.obscurePasswordText,
                          confirmPasswordWidget: CustomTextField(
                            fieldLabel: TTexts.confirmPasswordText,
                            hint: TTexts.confirmPasswordText,
                            controller: registrationProvider.registerConfirmPwdController,
                            password: true,
                            validator: (value) =>
                                Validators().validateConfirmPassword(
                                  registrationProvider.registerPwdController.text,
                                  registrationProvider.registerConfirmPwdController.text,
                                ),
                            obscureInput: registrationProvider.obscureConfirmPwdText,
                            onObscureText: registrationProvider.toggleConfirmPwdVisibility,
                            maxLines: 1,
                          ),
                          onObscureText: registrationProvider.toggleConfirmPwdVisibility,
                          fieldLabel: TTexts.password,
                        ),

                        // CustomTextField(
                        //   fieldLabel: "Password",
                        //   hint: "Enter Password",
                        //   keyboardType: TextInputType.number,
                        //   controller:
                        //       registrationProvider.registerPwdController,
                        //   onChanged: (value) =>
                        //       registrationProvider.updateRegisterButtonState(),
                        // ),
                      ],
                    ),
                  ),
                  SizedBox(height: 140.h),
                  DefaultButtonMain(
                    text: TTexts.continueText,
                    // buttonState: registrationProvider.buttonRegisterState!.buttonState,
                    onPressed: () {
                      if (registrationFormKey.currentState!.validate()) {
                        registrationFormKey.currentState!.save();
                        registrationProvider.userRegistration(context);
                      }
                    },
                  ),
                  SizedBox(height: 16.h), // Space between the button and the link

                  alreadyHaveAccount()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  alreadyHaveAccount() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '${TTexts.alreadyHaveAnAccountText} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16.sp,
            fontFamily: TTexts.satoshiFont,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(
                text: TTexts.login,
                style: TextStyle(
                  color: AppColors.kPrimary1,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: TTexts.satoshiFont,
                  decorationColor: AppColors.kPrimary1,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () =>
                      navigateGoRouterPush(context, AppRouteNames.loginScreen)),
          ],
        ),
      ),
    );

  }

  pageHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ImageView.svg(
          AppImagesSvgs.logoPurple,
          width: 40.w,
          height: 40.h,
        ),
        DefaultButtonMain(
          width: 90.w,
          height: 45.h,
          text: TTexts.login,
          color: AppColors.kGrey,
          textColor: AppColors.kTextBlack,
          onPressed: () {
            navigatePush(context, const LoginScreen());
          },
        )
      ],
    );
  }
}
