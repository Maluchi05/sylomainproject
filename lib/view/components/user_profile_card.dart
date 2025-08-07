import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/utils/enums.dart';
import 'package:sylo/view/components/image_view.dart';

class UserProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final VoidCallback? onTap;

  const UserProfileCard({
    super.key,
    this.name = 'John Doe',
    this.email = 'johndoe@gmail.com',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Container(
          height: 100.h,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF3E3A35), Color(0xFF1E1B18)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 0.8,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileImage(imageType: ProfileImageType.user),
              SizedBox(width: 16.w),

              /// Name & Email Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w400,
                        fontSize: 13.5.sp,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 8.w),

              GestureDetector(
                onTap: () {
                  context.push(AppRouteNames.userDetailsScreen);
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: ImageView.svg(
                    AppImagesSvgs.arrowRightIcon,
                    color: Colors.white,
                    height: 16.h,
                    width: 16.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}














/*import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view/components/image_view.dart';

class UserProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final VoidCallback? onTap;

  const UserProfileCard({
    super.key,
    this.name = 'John Doe',
    this.email = 'johndoe@gmail.com',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF947432), Color(0xFF947432)], // Purple gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Avatar
              ProfileImage(imageType: ProfileImageType.user),
              const SizedBox(width: 12),
              // Name & Email
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      email,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () {
                  context.push(AppRouteNames.userDetailsScreen);
                },
                child: ImageView.svg(
                  AppImagesSvgs.arrowRightIcon,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/