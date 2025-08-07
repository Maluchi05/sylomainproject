import 'package:flutter/material.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/info_card.dart';

class CustomerSupportScreen extends StatelessWidget {
  const CustomerSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
        text: TTexts.contactUs,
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
            const SizedBox(height: 24),
            const TextView(
              text: TTexts.contactUsSub,
              color: AppColors.kSubText,
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 24.h),
            InfoCard(
              titleText: TTexts.customerSupport,
              infoItems: [
                InfoItem(
                  iconPath: AppImagesSvgs.callIcon,
                  labelText: TTexts.contactNumber,
                  valueText: TTexts.contactNo,
                ),
                InfoItem(
                  iconPath: AppImagesSvgs.mailIcon,
                  labelText: TTexts.emailAddress,
                  valueText: TTexts.emailSylo,
                ),
              ],
            ),
            SizedBox(height: 16.h),
            InfoCard(
              titleText: TTexts.customerSupport,
              infoItems: [
                InfoItem(
                  iconPath: AppImagesSvgs.mailIcon,
                  labelText: TTexts.instagramIn,
                  valueText: TTexts.contactNo,
                ),
                InfoItem(
                  iconPath: AppImagesSvgs.mailIcon,
                  labelText: TTexts.twitterIn,
                  valueText: TTexts.emailSylo,
                ),
                InfoItem(
                  iconPath: AppImagesSvgs.mailIcon,
                  labelText: TTexts.facebookIn,
                  valueText: TTexts.emailSylo,
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Center(
              child: ImageView.asset(AppImagesPngs.syloLogo, width: 76.w),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
