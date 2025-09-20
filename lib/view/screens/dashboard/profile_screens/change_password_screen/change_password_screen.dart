import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view_model/profile/profile_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final changePasswordFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var profileProvider = ref.watch(profileViewModel);
    /// var theme = Theme.of(context);
    return Scaffold(
      // backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),

                Align(
                  alignment: Alignment.topLeft,
                  child: TextView(
                    text: TTexts.changePasswordText,
                    fontSize: 20.spMin,
                    fontWeight: FontWeight.w600,
                  ),
                ),


                SizedBox(height: 20.h,),
                Form(
                  key: changePasswordFormKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        fieldLabel:TTexts. odlPassword,
                        hint:TTexts. enterPasswordText,
                        // focusNode: passwordFocusNode,
                        password: true,
                        validator: (value) =>
                            Validators().validateEmptyTextField(value),
                        controller: profileProvider.oldPasswordController,
                        obscureInput: profileProvider.obscureOldPwdText,
                        onObscureText: profileProvider.toggleOldPwdVisibility,

                        //onChanged: (value)=> provider.updateButtonState(),
                      ),
                      PasswordValidatedFields(
                        textEditingController:
                        profileProvider.newPasswordController,
                        obscureInput: profileProvider.obscurePasswordText,
                        confirmPasswordWidget: CustomTextField(
                          fieldLabel: TTexts.reEnterNewPassword,
                          hint: TTexts.enterPasswordText,
                          controller:
                          profileProvider.confirmPasswordController,
                          password: true,
                          validator: (value) =>
                              Validators().validateConfirmPassword(
                                profileProvider.newPasswordController.text,
                                profileProvider
                                    .confirmPasswordController.text,
                              ),
                          obscureInput:
                          profileProvider.obscureConfirmPwdText,
                          onObscureText:
                          profileProvider.toggleConfirmPwdVisibility,
                        ),
                        onObscureText: profileProvider.togglePwdVisibility,

                        fieldLabel: TTexts.password,
                      )
                    ],
                  ),
                ),
                SizedBox(height: 7.h,),
                DefaultButtonMain(
                  text: TTexts.updateText,
                  // buttonState: profileProvider.buttonChangePwdState!.buttonState,
                  onPressed: () {
                    if (changePasswordFormKey.currentState!.validate()) {
                      changePasswordFormKey.currentState!.save();
                      profileProvider.changePwd(context);
                      // provider.userLogin(context);
                    }else{
                      // profileProvider.changePwd(context);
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
