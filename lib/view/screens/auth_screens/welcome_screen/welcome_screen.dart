// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:sylo/routing/app_routing.dart';
// import 'package:sylo/src/components.dart';
// import 'package:sylo/src/config.dart';
//
// class WelcomeScreen extends StatefulWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   State<WelcomeScreen> createState() => _WelcomeScreenState();
// }
//
// class _WelcomeScreenState extends State<WelcomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//
//             children: [
//               ImageView.svg(
//                 AppImagesSvgs.logoPurple,
//                 width: 91.w,
//                 height: 91.h,
//               ),
//               SizedBox(height: 16.h,),
//
//               TextView(
//                 text: TTexts.welcomeToQuickMed,
//                 fontSize: 24.spMin,
//                 fontWeight: FontWeight.w600,
//                 textAlign: TextAlign.center,
//
//               ),
//               SizedBox(height: 5.h,),
//
//               TextView(
//                 text: TTexts.itIsFreeSecure,
//                 maxLines: 2,
//                 color: AppColors.kSubText500,
//                 fontSize: 16.spMin,
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(
//                 height: 24.h,
//               ),
//
//               // SizedBox(height: 2.h),
//               DefaultButtonMain(
//                 text: TTexts.setupProfile,
//                 // buttonState:
//                 // registrationProvider.buttonRegisterState!.buttonState,
//                 onPressed: () {
//                   // context.push(AppRouteNames.setUpProfileScreen);
//                   // registrationProvider.userRegistration(context);
//                 },
//               ),
//               TextButton(
//                 onPressed: () {
//                   navigateGoRouterReplace(context, AppRouteNames.splashScreen);
//                   // context.push(AppRouteNames.dashboardScreen);
//                 },
//                 child: TextView(
//                   text: TTexts.skip,
//                   fontSize: 16.spMin,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.kPrimary1,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
