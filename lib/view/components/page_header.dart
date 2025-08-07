import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart' as image_view;
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/custom_text.dart';

class PageHeader extends StatelessWidget implements PreferredSizeWidget {
  final String image, title;
  final VoidCallback onTap;

  const PageHeader({
    super.key,
    required this.image,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: onTap,
              child: image_view.SvgPicture.asset
              (image, height: 12, width: 12),
            ),
          ),
          Center(
            child: TextView(
              text: title,
              fontFamily: TTexts.satoshiFont,
              fontSize: 28.spMin,
              fontWeight: FontWeight.w400,
              color: Colors.black,
              maxLines: 1,
              textAlign: TextAlign.center,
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
