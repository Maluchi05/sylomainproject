import 'package:flutter/material.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/info_text_block.dart';


class TermsAndConditions extends StatefulWidget {
  const TermsAndConditions({super.key});

  @override
  State<TermsAndConditions> createState() => _TermsAndConditionsState();
}

class _TermsAndConditionsState extends State<TermsAndConditions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
        text: TTexts.termsAndConditions,
        textSize: 28,
        bottomVisible: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(8),
          child: Container(
            height: 8,
            color: const Color(0xFFF4F4F4), // Your separator color
          ),
        
        ),
        
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
 InfoTextBlock(
  title:TTexts.faqA1,
  content:TTexts.introductionTextA,
),
SizedBox(height:10),
 InfoTextBlock(
  title:TTexts. eligibilityText,
  content:TTexts. eligibilityTextA,
),
SizedBox(height:10),
 InfoTextBlock(
  title:TTexts.accountrRegistrationandResponsibilitiesText,
  content:TTexts.accountrRegistrationandResponsibilitiesTextA,
),
SizedBox(height:10),
 InfoTextBlock(
  title:TTexts.servicesOverviewText,
  content:TTexts.servicesOverviewTextA,
),



           
          ],
        ),
      ),
    );
  }
}
