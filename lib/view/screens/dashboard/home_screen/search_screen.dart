import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Search Field
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.kAsh,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ImageView.svg(AppImagesSvgs.searchIcon),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: const TextView(
                          text: "Search stylist, services or products",
                          maxLines: 1,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    ImageView.svg(AppImagesSvgs.filterIcon),
                  ],
                ),
              ),

              SizedBox(height: 15.h),

              /// Results Header
              const TextView(
                text: "Results (10)",
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),

              SizedBox(height: 16.h),

              /// Results List
              Expanded(
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) => searchItem(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Search Item Card
  Widget searchItem() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: const Color(0xFF2B2A28),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.asset(
                AppImagesPngs.searchItem,
                width: 100.w,
                height: 90.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade300,
                    ),
                    width: 100.w,
                    height: 90.h,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            SizedBox(width: 12.w),

            /// Details & Button
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  TextView(
                    text: 'Bone Straight',
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.white,
                  ),
                  SizedBox(height: 6),
                  TextView(
                    text: "Men's haircuts",
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                  SizedBox(height: 4),
                  TextView(
                    text: "124 reviews",
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ],
              ),
            ),

            SizedBox(width: 8.w),

            /// Buy Now Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.kPrimary1,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: const Text(
                "Buy Now",
                style: TextStyle(fontSize: 13.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
















/*import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15.spMin),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(15.w),
                height: 56.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.backgroundAsh,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ImageView.svg(AppImagesSvgs.searchIcon),

                    TextView(
                      text: "Search stylist, services or products",
                      maxLines: 1,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),

                    ImageView.svg(AppImagesSvgs.filterIcon),
                  ],
                ),
              ),
              SizedBox(height: 32.h),
              const TextView(
                text: "Result(10)",
                maxLines: 1,
                fontWeight: FontWeight.w600,
                fontSize: 22,
              ),
              SizedBox(height: 10.h),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return searchItem();
                  },
                  itemCount: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget searchItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 100.w,
            height: 90.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              image: const DecorationImage(
                image: AssetImage(AppImagesPngs.searchItem),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: 'Bone Straight',
                fontWeight: FontWeight.w400,
                fontSize: 20,
              ),
              TextView(
                text: "Men's haircuts",
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
              TextView(
                text: "reviews",
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, // Background color
              foregroundColor: Colors.white, // Text color// Shadow
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Center(child: Text("Buy Now")),
          ),
        ],
      ),
    );
  }
}

 */
