import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/image_view.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart'; // For .h and .spMin
// Needed for Svg rendering
// Make sure to import your ImageView and TextView if they are custom components

class ProfileList extends StatefulWidget {
  final String name;
  final String iconPath;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ProfileList({
    super.key,
    required this.name,
    required this.iconPath,
    this.trailing,
    this.onTap,
  });

  @override
  State<ProfileList> createState() => _ProfileListState();
}

class _ProfileListState extends State<ProfileList> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13.0, horizontal: 16.0),
        child: Row(
          children: [
            // Leading Icon
            ImageView.svg(widget.iconPath, height:24, width:24),

            const SizedBox(width: 16),

            // Label Text
            Expanded(
              child: Text(
                widget.name,
                style: TextStyle(
                  fontSize: 14.spMin,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),

            // Trailing widget or default arrow icon
            widget.trailing ??
                ImageView.svg(
                  'assets/images/svg/arrowRight.svg',
                  height: 16.h,
                  width: 16.h,
                  
                ),
          ],
        ),
      ),
    );
  }
}
