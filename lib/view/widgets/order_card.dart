import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class OrderCard extends StatelessWidget {
  final String dateTime;
  final String status;
  final String serviceName;
  final int bookings;
  final String serviceId;
  final String imageAssetPath;

  const OrderCard({
    super.key,
    required this.dateTime,
    required this.status,
    required this.serviceName,
    required this.bookings,
    required this.serviceId,
    required this.imageAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero, // Prevent extra outer space
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ImageView.asset(
                imageAssetPath, // Use AppImagesPngs.successPngIcon or path
                width: 76.w,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: dateTime,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.spMin,
                  ),
                  SizedBox(height: 4.h),
                  TextView(
                    text: serviceName,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.spMin,
                  ),
                  SizedBox(height: 2.h),
                  TextView(
                    text: "$bookings booked",
                    color: Colors.grey,
                    fontSize: 12.spMin,
                  ),
                  TextView(
                    text: "Service ID: $serviceId",
                    color: Colors.grey,
                    fontSize: 12.spMin,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: status == "Completed"
                    ? Colors.green.withValues(alpha: 0.1)
                    : Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextView(
                text: status,
                color: status == "Completed" ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w600,
                fontSize: 12.spMin,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
