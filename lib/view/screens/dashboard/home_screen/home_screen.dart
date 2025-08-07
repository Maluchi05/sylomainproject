import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/model/local/dummy_data.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  RangeValues _currentRangeValues = const RangeValues(20, 80);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: AppColors.kBackgroundDark,
                      image: const DecorationImage(
                        image: AssetImage(AppImagesPngs.profilePic),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: 55.h,
                    width: 55.w,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderAsh),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: ImageView.svg(AppImagesSvgs.notificationBell),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              TextView(
                text: 'Hi ${DummyData.firstName.toString()}!',
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 3.h),
              const TextView(
                text: 'No.4 Dreamland Estate, Obinze',
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),


              SizedBox(height: 24.h),


              Container(
                padding: EdgeInsets.all(15.w),
                height: 56.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundAsh,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GestureDetector(
                  onTap: () {
                    navigateGoRouterPush(context, AppRouteNames.searchScreen);
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ImageView.svg(AppImagesSvgs.searchIcon),

                      Expanded(
                        child: TextView(
                          text: "Search stylist, services or products",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                      ImageView.svg(AppImagesSvgs.filterIcon),
                    ],
                  ),
                ),
              ),



              SizedBox(height: 26.h),


              const TextView(
                text: 'Our Services',
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(height: 10),
              //wrap Expanded with sized box and specific size as constraint
              SizedBox(
                height: 150.h,
                child: Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return serviceList();
                    },
                    itemCount: 7,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ),


              SizedBox(height: 5.h),

              Padding(
                padding: EdgeInsets.all(8.h),
                child: Divider(height: 1.h),
              ),

//Im guessing this is for choosing vendor distance.....ill just comment it out for now

            /*
              RangeSlider(
                values: _currentRangeValues,
                min: 0,
                max: 100,
                divisions: 10,
                labels: RangeLabels(
                  _currentRangeValues.start.round().toString(),
                  _currentRangeValues.end.round().toString(),
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    _currentRangeValues = values;
                  });
                },
              ),
             */


              const TextView(
                text: 'Promotions',
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 14.h),
              SizedBox(
                height: 221.h,
                child: Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return promotionList();
                    },
                    itemCount: 7,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              const TextView(
                text: 'Our Products',
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 14.h),
              SizedBox(
                height: 300.h,
                child: Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) {
                      return productList();
                    },
                    itemCount: 7,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

 /* Widget serviceList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            height: 96.h,
            width: 96.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.backgroundAsh,
              image: const DecorationImage(
                image: AssetImage(AppImagesPngs.hairImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          const TextView(
            text: 'Buy Hair',
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  */

  Widget serviceList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 96.h,
            width: 96.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white, // optional: background color if image fails
              border: Border.all(
                color: AppColors.kPrimary1,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage(AppImagesPngs.hairImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          const TextView(
            text: 'Buy Hair',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }


  Widget promotionList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Container(
        height: 205.h,
        width: 348.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: AppColors.backgroundAsh,
          image: const DecorationImage(
            image: AssetImage(AppImagesPngs.image2),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget productList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Container(
        height: 200,
        width: 150,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.backgroundAsh,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: 135,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                image: const DecorationImage(
                  image: AssetImage(AppImagesPngs.hairBand),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            const TextView(
              text: 'Hair Band',
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 8.h),
            const TextView(
              text: 'Stylish hold for a neat, effortless look',
              fontSize: 10,
              fontWeight: FontWeight.w500,
              maxLines: 5,
            ),
          ],
        ),
      ),
    );
  }
}