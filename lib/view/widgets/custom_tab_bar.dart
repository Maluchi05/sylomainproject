
import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/image_view.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> tabs;
  final Color? dividerColor;
  final double? dividerHeight;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final Color? indicatorColor;
  final double? indicatorWidth;
  final double? fontSize;
  final String? fontFamily;
  final String? iconPath;
  final ScrollPhysics? physics;

  const CustomTabBar({
    super.key,
    required this.tabs,
    this.dividerColor,
    this.dividerHeight,
    this.labelColor,
    this.unselectedLabelColor,
    this.indicatorColor,
    this.physics,
    this.indicatorWidth,
    this.fontSize,
    this.fontFamily, this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return TabBar(
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: dividerColor ?? AppColors.kGreyText,
      dividerHeight: dividerHeight ?? 2.h,
      physics:  physics,
      labelColor: labelColor ?? AppColors.kPrimary1Dark,
      unselectedLabelColor: unselectedLabelColor ?? AppColors.kPrimaryBlack,
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: fontSize ?? 14.spMin,
        fontFamily: fontFamily ?? TTexts.satoshiFont,
        color: labelColor ?? AppColors.kPrimary1Dark,
      ),
      unselectedLabelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: fontSize ?? 14.spMin,
        fontFamily: fontFamily ?? TTexts.satoshiFont,
      ),
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          color: indicatorColor ?? AppColors.kPrimary1,
          width: indicatorWidth ?? 2.0.w,
        ),
      ),
      tabs: tabs.map((tab) => Tab(text: tab)).toList(),
    );
  }
}



class CustomIconTabBar extends StatefulWidget {
  final List<TabItem> tabs;
  final Color? dividerColor;
  final double? dividerHeight;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final Color? indicatorColor;
  final double? indicatorWidth;
  final double? fontSize;
  final String? fontFamily;
   final  TabController tabController;

  const CustomIconTabBar({
    super.key,
    required this.tabs,
    this.dividerColor,
    this.dividerHeight,
    this.labelColor,
    this.unselectedLabelColor,
    this.indicatorColor,
    this.indicatorWidth,
    this.fontSize,
    this.fontFamily, required this.tabController,
  });

  @override
  State<CustomIconTabBar> createState() => _CustomIconTabBarState();
}

class _CustomIconTabBarState extends State<CustomIconTabBar> with SingleTickerProviderStateMixin {
  // late TabController _tabController;

  @override
  void dispose() {
    widget.tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: widget.tabController,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: widget.dividerColor ?? AppColors.kGreyText,
      dividerHeight: widget.dividerHeight ?? 2.h,
      labelColor: widget.labelColor ?? AppColors.kPrimary1Dark,
      unselectedLabelColor: widget.unselectedLabelColor ?? AppColors.kPrimaryBlack,
      labelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: widget.fontSize ?? 14.spMin,
        fontFamily: widget.fontFamily ?? TTexts.satoshiFont,
        color: widget.labelColor ?? AppColors.kPrimary1Dark,
      ),
      unselectedLabelStyle: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: widget.fontSize ?? 14.spMin,
        fontFamily: widget.fontFamily ?? TTexts.satoshiFont,
      ),
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          color: widget.indicatorColor ?? AppColors.kPrimary1,
          width: widget.indicatorWidth ?? 2.0.w,
        ),
      ),
      tabs: widget.tabs.asMap().entries.map((entry) {
        final index = entry.key;
        final tab = entry.value;
        return _buildTab(tab, index);
      }).toList(),
    );
  }

  Widget _buildTab(TabItem tab, int index) {
    final isSelected = widget.tabController.index == index;
    final imageColor = isSelected
        ? (widget.indicatorColor ?? AppColors.kPrimary1)
        : (widget.unselectedLabelColor ?? AppColors.kPrimaryBlack);

    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(imageColor, BlendMode.srcIn),
            child: ImageView.svg(
              tab.imagePath,
              width: 20.w,
              height: 20.h,
            ),
          ),
           SizedBox(width: 8.w),
          Text( tab.text),
        ],
      ),
    );
  }
}

class TabItem {
  final String text;
  final String imagePath;

  const TabItem({required this.text, required this.imagePath});
}