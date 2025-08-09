// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
// import 'package:sylo/routing/app_routing.dart';
// import 'package:sylo/src/components.dart';
// import 'package:sylo/src/config.dart';
// import 'package:sylo/src/utils.dart';
// import 'package:sylo/view_model/auth/registration_view_model.dart';
//
// class SetUpProfileScreen extends ConsumerStatefulWidget {
//   const SetUpProfileScreen({super.key});
//
//   @override
//   ConsumerState<SetUpProfileScreen> createState() => _SetUpProfileScreenState();
// }
//
// class _SetUpProfileScreenState extends ConsumerState<SetUpProfileScreen> {
//   List<String> gender = ['Male', 'Female'];
//   final TextEditingController dateController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//
//     var registrationProvider = ref.watch(registrationViewModel);
//     return Scaffold(
//       appBar: AppBars.mainAppBar(context,
//           backgroundColor: AppColors.kWhite,
//           arrowBackColor: AppColors.kBlack4,),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           child: SingleChildScrollView(
//             child: Padding(
//               padding:  EdgeInsets.symmetric(vertical: 10.h),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//
//                   TextView(
//                     text: TTexts.setupProfile,
//                     fontSize: 18.spMin,
//                     fontWeight: FontWeight.w600,
//                   ),
//                   SizedBox(
//                     height: 12.h,
//                   ),
//                   TextView(
//                     text: TTexts.pleaseEnterDetailsToSetup,
//                     maxLines: 2,
//                     color: AppColors.kSubText500,
//                     fontSize: 16spMin,
//                   ),
//                   SizedBox(
//                     height: 24.h,
//                   ),
//                   Form(
//                     // key: registrationProvider.registrationFormKey,
//                     child: Column(
//                       children: [
//                         CustomTextField(
//                             fieldLabel: TTexts.medicalNumber,
//                             hint: TTexts.medicalNumber,
//                             // controller: registrationProvider.firstNameController,
//                             keyboardType: TextInputType.text,
//                             validator: (value) =>
//                                 Validators().validateEmptyField(value),
//                             onChanged: (value) =>
//                                 registrationProvider.updateRegisterButtonState()),
//                         SizedBox(
//                           height: 12.h,
//                         ),
//                         CustomDropDownField(
//                           fieldLabel: TTexts.gender,
//                           items: gender,
//                           hint:  TTexts.gender,
//                           validator: (value)=>Validators().validateNullTextField(value),
//                           onChanged: (value) {
//                             // issueLogProvider.category = value!;
//                             // logger.d(issueLogProvider.category);
//                           },
//                         ),
//                         SizedBox(
//                           height: 12.h,
//                         ),
//                         CustomTextField(
//                             fieldLabel: TTexts.dateOfBirth,
//                             hint: TTexts.dateOfBirth,
//                             controller: dateController,
//                             keyboardType: TextInputType.text,
//                             showSuffixIcon: true,
//                             trailing: Icon(Icons.calendar_today_outlined, color: AppColors.kSubText400, size: 21.r,),
//                             onTap: ()async{
//                               FocusScope.of(context).requestFocus(FocusNode()); // Prevent keyboard from showing
//                               DateTime? pickedDate = await showDatePicker(
//                                 context: context,
//                                 initialDate: DateTime.now(),
//                                 firstDate: DateTime(1800), // Earliest date
//                                 lastDate: DateTime.now(), // Latest date
//                               );
//
//                               if (pickedDate != null) {
//                                 // Format the date and update the text field
//                                 String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
//                                 dateController.text = formattedDate;
//                               }
//                             },
//                             validator: (value) =>
//                                 Validators().validateEmptyField(value),
//                             onChanged: (value) =>
//                                 registrationProvider.updateRegisterButtonState()),
//
//
//                         SizedBox(
//                           height: 12.h,
//                         ),
//                         CustomDropDownField(
//                           fieldLabel: TTexts.sexAssignedAtBirth,
//                           items: gender,
//                           hint:  TTexts.sexAssignedAtBirth,
//                           validator: (value)=>Validators().validateNullTextField(value),
//                           onChanged: (value) {
//                             // issueLogProvider.category = value!;
//                             // logger.d(issueLogProvider.category);
//                           },
//                         ),
//                         SizedBox(
//                           height: 12.h,
//                         ),
//                         CustomTextField(
//                             fieldLabel: TTexts.height,
//                             hint: TTexts.height,
//                             // controller: registrationProvider.firstNameController,
//                             keyboardType: TextInputType.number,
//                             validator: (value) =>
//                                 Validators().validateEmptyField(value),
//                             onChanged: (value) =>
//                                 registrationProvider.updateRegisterButtonState()),
//                         SizedBox(
//                           height: 12.h,
//                         ),
//                         CustomTextField(
//                             fieldLabel: TTexts.weight,
//                             hint: TTexts.weight,
//                             // controller: registrationProvider.firstNameController,
//                             keyboardType: TextInputType.number,
//                             validator: (value) =>
//                                 Validators().validateEmptyField(value),
//                             onChanged: (value) =>
//                                 registrationProvider.updateRegisterButtonState()),
//                         SizedBox(
//                           height: 12.h,
//                         ),
//
//                         CustomTextField(
//                             fieldLabel: TTexts.bmiText,
//                             hint: TTexts.bmiText,
//                             // controller: registrationProvider.firstNameController,
//                             keyboardType: TextInputType.text,
//                             readOnly: true,
//                             validator: (value) =>
//                                 Validators().validateEmptyField(value),
//                             onChanged: (value) =>
//                                 registrationProvider.updateRegisterButtonState()),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 20.h,
//                   ),
//                   // SizedBox(height: 2.h),
//                   DefaultButtonMain(
//                     text: TTexts.saveSetup,
//                     // buttonState:
//                     // registrationProvider.buttonRegisterState!.buttonState,
//                     onPressed: () {
//                       context.push(AppRouteNames.dashboardScreen);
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
// }
