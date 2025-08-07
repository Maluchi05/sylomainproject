import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/view/components/custom_text.dart'; // For TextView
import 'package:sylo/view/components/image_view.dart'; // For ImageView

class SavedProducts extends StatelessWidget {
  final String imagePath;
  final String productName;
  final String rating;
  final String price;
  final VoidCallback? onTapFavorite;
  final VoidCallback? onTapCard;

  const SavedProducts({
    super.key,
    required this.imagePath,
    required this.productName,
    required this.rating,
    required this.price,
    this.onTapFavorite,
    this.onTapCard,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12.w),
        margin: EdgeInsets.symmetric(vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.kWhite,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.kGrayBorder, width: 1.w),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with Favorite
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: ImageView.asset(
                    imagePath,
                    
                    width: double.infinity,
                    height: 120.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: onTapFavorite,
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.purple,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            // Product name
            TextView(
              text: productName,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 6.h),

            // Rating
            Row(
              children: [
                Icon(Icons.star, color: Colors.purple, size: 14.r),
                SizedBox(width: 4.w),
                TextView(
                  text: rating,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // Price
            TextView(
              text: price,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
