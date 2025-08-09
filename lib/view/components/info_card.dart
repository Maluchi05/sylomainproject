import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class InfoItem {
  final String iconPath;
  final String labelText;
  final String valueText;

  InfoItem({
    required this.iconPath,
    required this.labelText,
    required this.valueText,
  });
}

class InfoCard extends StatelessWidget {
  final String titleText;
  final List<InfoItem> infoItems;

  const InfoCard({
    super.key,
    required this.titleText,
    required this.infoItems,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.kGrayContainer,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.kGrayBorderPin),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: titleText,
            color: AppColors.kTextBlack,
            fontSize: 18.spMin,
            fontWeight: FontWeight.normal,
          ),
          SizedBox(height: 24.h),
          ...infoItems.map((item) => Padding(
                padding: EdgeInsets.only(bottom: 18.h),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppColors.kGrayBorder,
                      ),
                      child: ImageView.svg(item.iconPath),
                    ),
                    SizedBox(width: 11.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: item.labelText,
                          color: AppColors.kSubText,
                          fontSize: 12.spMin,
                          fontWeight: FontWeight.normal,
                        ),
                        SizedBox(height: 8.h),
                        TextView(
                          text: item.valueText,
                          color: AppColors.kTextBlack,
                          fontSize: 16.spMin,
                          fontWeight: FontWeight.normal,
                        ),
                      ],
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
