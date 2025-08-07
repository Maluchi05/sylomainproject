import 'package:sylo/src/config.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoader extends StatelessWidget {
  final int? itemCount;
  const ShimmerLoader({super.key,  this.itemCount});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount ?? 10, // Replace this with your actual list length
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Padding(
            padding: EdgeInsets.only( bottom: 10.h),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  // dense: true, // Minimizes height
                  visualDensity: VisualDensity(vertical: -1.r), // Reduce vertical spacing
                  leading: Container(
                    height: 30.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.r)),
                  ),
                  title: Container(
                    height: 8.h,
                    color: Colors.white,
                  ),
                  subtitle: Container(
                    height: 8.h,
                    color: Colors.white,
                  ),
                ),
                Container(
                  height: 8.h,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


class ShimmerCarousel extends StatelessWidget {
  const ShimmerCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return   Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: 200.h,
        width: double.infinity,
        decoration:   BoxDecoration(borderRadius: BorderRadius.circular(10.r),        color: Colors.white,
        ),
      ),
    );
  }
}
