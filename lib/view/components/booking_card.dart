import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class BookingCard extends StatelessWidget {
  final String dateTime;
  final String status;
  final String serviceName;
  final int bookings;
  final String image,serviceId;
  

  const BookingCard({
    super.key,
    required this.dateTime,
    required this.status,
    required this.serviceName,
    required this.bookings,
    required this.serviceId,
    required  this.image
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.only(bottom: 16.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: const Color(0xFFE0E0E0)), // light border
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Date and Status Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView(
                  text: dateTime,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: TextView(
                    text: status,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            /// Image and Details
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                  AppImagesPngs.orderImage,
                  width: 56.w,
                  height: 56.h,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.shopping_cart_checkout,
                      size: 56.w, // relative size using screen_util
                    );
                  },
                ),
                ),

                SizedBox(width: 14.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text: serviceName,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 4.h),
                    TextView(
                      text: '$bookings booked',
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 2.h),
                    TextView(
                      text: 'Service ID: $serviceId',
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}


