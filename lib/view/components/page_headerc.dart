import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart' as image_view;
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/custom_text.dart';

class PageHeaderc extends StatelessWidget implements PreferredSizeWidget {
  final String image, title;
  //final VoidCallback onTap;

  const PageHeaderc({
    super.key,
    required this.image,
    required this.title,
    // required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: title,
            fontFamily: TTexts.satoshiFont,
            fontSize: 28.spMin,
            fontWeight: FontWeight.w400,
            color: Colors.black,
            maxLines: 1,
            textAlign: TextAlign.right,
          ),

          /// Spacer in the middle
          const Spacer(),

          GestureDetector(
            // onTap: onTap,
            child: Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                border: Border.all(color: AppColors.kPurpleLight),
              ),
              child: Center(
                // Center the smaller icon inside the larger container
                child: image_view.SvgPicture.asset(
                  image,
                  height: 24, // smaller than the container
                  width: 24,
                ),
              ),
            ),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 8, color: const Color(0xFFF4F4F4)),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);
}
