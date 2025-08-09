// import 'package:flutter/material.dart';
// import 'package:sylo/src/components.dart';
// import 'package:sylo/src/config.dart';
// import 'package:sylo/view/components/faq_tile.dart';
//
//
// class FaqScreen extends StatelessWidget {
//   const FaqScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBars.mainAppBar(
//         context,
//         backgroundColor: AppColors.kScaffoldBackgroundColor,
//         arrowBackColor: AppColors.kBlack4,
//         text: TTexts.fAq,
//         textSize: 28,
//         bottomVisible: true,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(8),
//           child: Container(
//             height: 8,
//             color: const Color(0xFFF4F4F4), // Your separator color
//           ),
//
//         ),
//
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//   FaqTile(
//   faqItems: [
//     FaqItem(
//       question: TTexts.faqQ1,
//       answer: TTexts.faqA1,
//     ),
//     FaqItem(
//       question: TTexts.faqQ2,
//       answer: TTexts.faqA2,
//     ),
//         FaqItem(
//       question: TTexts.faqQ1,
//       answer: TTexts.faqA1,
//     ),
//     FaqItem(
//       question: TTexts.faqQ2,
//       answer: TTexts.faqA2,
//     ),
//         FaqItem(
//       question: TTexts.faqQ1,
//       answer: TTexts.faqA1,
//     ),
//     FaqItem(
//       question: TTexts.faqQ2,
//       answer: TTexts.faqA2,
//     ),
//        FaqItem(
//       question: TTexts.faqQ2,
//       answer: TTexts.faqA2,
//     ),
//   ],
//   plusIconPath: 'assets/icons/plus.svg',
//   minusIconPath: 'assets/icons/minus.svg',
// ),
//
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }
