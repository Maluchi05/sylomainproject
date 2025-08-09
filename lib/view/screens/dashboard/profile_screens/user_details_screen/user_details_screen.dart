// import 'package:sylo/src/components.dart';
// import 'package:sylo/src/config.dart';
// import 'package:sylo/src/providers.dart';
// import 'package:sylo/src/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// class UserDetailsScreen extends ConsumerStatefulWidget {
//   const UserDetailsScreen({super.key});
//
//   @override
//   ConsumerState<UserDetailsScreen> createState() => _UserDetailsScreenState();
// }
//
// class _UserDetailsScreenState extends ConsumerState<UserDetailsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final profileProvider = ref.watch(profileViewModel);
//
//     return Scaffold(
//       appBar: AppBars.mainAppBar(
//         context,
//         backgroundColor: AppColors.kScaffoldBackgroundColor,
//         arrowBackColor: AppColors.kBlack4,
//         text: TTexts.yourProfileText,
//         textSize: 20.spMin,
//         bottomVisible: true,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(8),
//           child: Container(
//             height: 8,
//             color: const Color(0xFFF4F4F4), // Your separator color
//           ),
//         ),
//       ),
//
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               if (profileProvider.showUploadIndicator)
//                 const LinearProgressIndicator(color: AppColors.kPrimary1, backgroundColor: AppColors.kNeutralTextGrey),
//               const SizedBox(height: 24),
//
//               Center(
//                 child: Stack(
//                   alignment: Alignment.bottomRight,
//                   children: [
//                     ProfileImage(imageType: ProfileImageType.user, height: 90.h, width: 90.w,)
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Form(
//                 key: profileProvider.updateFormKey,
//                 child: Column(
//                   children: [
//                     CustomTextField(
//                       fieldLabel: TTexts.firstName,
//                       hint: TTexts.fullNameExample,
//                       controller: profileProvider.firstNameController,
//                       validator: (value) => Validators().validateEmptyField(value),
//                     ),
//                     const SizedBox(height: 12),
//                     CustomTextField(
//                       fieldLabel: TTexts.lastName,
//                       hint: TTexts.lastNameExample,
//                       controller: profileProvider.lastNameController,
//                       validator: (value) => Validators().validateEmptyField(value),
//                     ),
//                     // const SizedBox(height: 12),
//                     // CustomTextField(
//                     //   fieldLabel: TTexts.emailAddressText,
//                     //   hint: TTexts.emailAddressUsernameText,
//                     //   controller: profileProvider.emailAddressController,
//                     //   validator: (value) => Validators().validateEmail(value),
//                     //   readOnly: true,
//                     // ),
//                     const SizedBox(height: 12),
//                     CustomTextField(
//                       fieldLabel: TTexts.phoneNumberText,
//                       hint: TTexts.phoneNumberText,
//                       controller: profileProvider.phoneNumberController,
//                       validator: (value) => Validators().validateEmptyTextField(value.toString()),
//                       // readOnly: true,
//                     ),
//                     const SizedBox(height: 70),
//                     DefaultButtonMain(
//                       text: TTexts.updateChangeText,
//                       onPressed: () {
//                         profileProvider.updateUserProfile(context);
//                       },
//                     ),
//                     const SizedBox(height: 16),
//                     DefaultButtonMain(
//                       text: TTexts.deleteAccountText,
//                       color: Colors.white,
//                       borderColor: AppColors.kPrimary1,
//                       textColor: AppColors.kPrimary1,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
