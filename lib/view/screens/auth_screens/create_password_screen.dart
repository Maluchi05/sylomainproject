// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sylo/src/components.dart';
// import 'package:sylo/src/config.dart';
// import 'package:sylo/src/providers.dart';
// import 'package:sylo/src/utils.dart';
// import 'package:sylo/view/screens/auth_screens/login_screen.dart';
// import 'package:sylo/view/widgets/loaders/loading_widget.dart';
//
// class CreatePasswordScreen extends ConsumerStatefulWidget {
//   const CreatePasswordScreen({super.key});
//
//   @override
//   ConsumerState<CreatePasswordScreen> createState() => _CreatePasswordScreenState();
// }
//
// class _CreatePasswordScreenState extends ConsumerState<CreatePasswordScreen> {
//   final createPasswordFormKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     var authProvider = ref.watch(authViewModel);
//     return LoadingWidget(
//       isLoading:authProvider.isSettingUpPassword,
//       showText: false,
//       child: Scaffold(
//         appBar: AppBars.mainAppBar(
//           context,
//           backgroundColor: AppColors.kWhite,
//           arrowBackColor: AppColors.kBlack4,
//         ),
//         body: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   TextView(
//                     text: TTexts.createPassword,
//                     fontSize: 24.spMin,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(
//                     height: 14.h,
//                   ),
//                   TextView(
//                     text: TTexts.setASecurePassword,
//                     maxLines: 2,
//                     color: AppColors.kSubText500,
//                     fontSize: 16.spMin,
//                   ),
//                   SizedBox(
//                     height: 24.h,
//                   ),
//                   Form(
//                     key: createPasswordFormKey,
//                     child: Column(
//                       children: [
//                         PasswordValidatedFields(
//                           textEditingController:
//                           authProvider.newPasswordController,
//
//                           obscureInput: authProvider.obscureResetPass,
//                           confirmPasswordWidget: CustomTextField(
//                             fieldLabel: TTexts.confirmPasswordText,
//                             hint: TTexts.enterPasswordText,
//                             controller:
//                             authProvider.resetPwdConfirmController,
//                             password: true,
//                             validator: (value) =>
//                                 Validators().validateConfirmPassword(
//                                   authProvider.newPasswordController.text,
//                                   authProvider
//                                       .resetPwdConfirmController.text,
//                                 ),
//                             obscureInput:
//                             authProvider.obscureResetConfirmPass,
//                             onObscureText:
//                             authProvider.toggleResetConfirmPwdVisibility,
//                           ),
//                           onObscureText: authProvider.toggleResetPwdVisibility,
//                           fieldLabel: TTexts.password,
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   // SizedBox(height: 2.h),
//                   DefaultButtonMain(
//                     text: TTexts.createPassword,
//                     // buttonState:
//                     // authProvider.buttonChangePwdState!.buttonState,
//                     onPressed: () {
//                       if (createPasswordFormKey.currentState!.validate()) {
//                         createPasswordFormKey.currentState!.save();
//                         authProvider.setUpPassword(context);
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   pageHeader() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         ImageView.svg(
//           AppImagesSvgs.logoPurple,
//           width: 40.w,
//           height: 40.h,
//         ),
//         DefaultButtonMain(
//           width: 90.w,
//           text: TTexts.login,
//           color: AppColors.kGrey,
//           textColor: AppColors.kTextBlack,
//           onPressed: () {
//             navigatePush(context, const LoginScreen());
//           },
//         )
//       ],
//     );
//   }
//
// }
