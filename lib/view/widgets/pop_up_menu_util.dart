import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/src/components.dart';

class PopUpMenuUtil {
  ///This is used to show dynamic util pop of menu
  ///USAGE EXAMPLE STARTS
  //showDynamicWidgetFullWidthPopupMenu<Wallets>(
  //   context: context,
  //   fieldKey: _fieldKey,
  //   items: fiatWalletProvider.fiatWalletResponseModel?.data?.wallets,
  //   itemBuilder: (item) => Row(
  //     children: [
  //       Icon(Icons.account_balance_wallet), // Replace with relevant icon if available
  //       SizedBox(width: 10),
  //       Text(item.currency?.name ?? 'Unknown Wallet'),
  //     ],
  //   ),
  //   onSelected: (wallet) {
  //     print("Selected wallet ID: ${wallet.id}");
  //   },
  // );

  ///USAGE EXAMPLE ENDS


  Future<void> showDynamicWidgetFullWidthPopupMenu<T>({
    required BuildContext context,
    required GlobalKey fieldKey,
    required List<T>? items,
    required Widget Function(T item) itemBuilder,
    required void Function(T value) onSelected,
    double horizontalPadding = 20.0,
    double? borderRadius,
    double? borderWidth
  }) async {
    final RenderBox renderBox =
    fieldKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
    Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset =
    renderBox.localToGlobal(Offset.zero, ancestor: overlay);

    double screenWidth = MediaQuery.of(context).size.width;
    double menuWidth = screenWidth - horizontalPadding.w * 2;

    final T? selected = await showMenu<T>(
      context: context,
      position: RelativeRect.fromLTRB(
        horizontalPadding.w,
        offset.dy + renderBox.size.height,
        horizontalPadding.w,
        0,
      ),
      constraints: BoxConstraints(
        minWidth: menuWidth,
        maxWidth: menuWidth,
      ),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
        side: BorderSide(color: AppColors.kAsh, width: borderWidth ?? 1.r),
      ),
      elevation: 0,
      items: items?.map((T item) {
        return PopupMenuItem<T>(
          value: item,
          child: itemBuilder(item),
        );
      }).toList() ??
          [],
    );

    if (selected != null) {
      onSelected(selected);
    }
  }


  // Future<void> showDynamicWidgetFullWidthPopupMenu<T>(
  //     {required BuildContext context,
  //       required GlobalKey fieldKey,
  //       required List<T> items,
  //       required Widget Function(T item)
  //       itemBuilder, // Custom builder for each item
  //       required void Function(T selectedItem) onSelected,
  //       double horizontalPadding = 20.0,
  //       double? borderRadius,
  //       double? borderWidth}) async {
  //   final RenderBox renderBox =
  //   fieldKey.currentContext!.findRenderObject() as RenderBox;
  //   final RenderBox overlay =
  //   Overlay.of(context).context.findRenderObject() as RenderBox;
  //   final Offset offset =
  //   renderBox.localToGlobal(Offset.zero, ancestor: overlay);
  //
  //   double screenWidth = MediaQuery.of(context).size.width;
  //   double menuWidth = screenWidth - horizontalPadding.w * 2;
  //
  //   final selectedIndex = await showMenu<int>(
  //     context: context,
  //     position: RelativeRect.fromLTRB(
  //       horizontalPadding.w,
  //       offset.dy + renderBox.size.height,
  //       horizontalPadding.w,
  //       0,
  //     ),
  //     constraints: BoxConstraints(
  //       minWidth: menuWidth,
  //       maxWidth: menuWidth,
  //     ),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
  //       side: BorderSide(color: AppColors.kAsh, width: borderWidth ?? 1.r),
  //     ),
  //     elevation: 0,
  //     items: items.asMap().entries.map((entry) {
  //       return PopupMenuItem<int>(
  //         value: entry.key,
  //         child: itemBuilder(entry.value), // Use custom item widget
  //       );
  //     }).toList(),
  //   );
  //
  //   if (selectedIndex != null) {
  //     onSelected(items[selectedIndex]);
  //   }
  // }



  ///USAGE EXAMPLE STARTS
  //PopUpMenuUtil().showFullWidthPopupMenu(
  //                   context: context,
  //                   fieldKey: _fieldKey,
  //                   items: ['Account 1', 'Account 2', 'Account 3'],
  //                   onSelected: (value) {
  //                     ScaffoldMessenger.of(context).showSnackBar(
  //                       SnackBar(content: Text('Selected: $value')),
  //                     );
  //                     // You can also set this value to your controller or state here
  //                   },
  //                 );

  ///USAGE EXAMPLE ENDS

  Future<void> showFullWidthPopupMenu(
      {required BuildContext context,
      required GlobalKey fieldKey,
      required List<String> items,
      required void Function(String selectedItem) onSelected,
      double horizontalPadding = 20.0,
      double? borderRadius,
      double? borderWidth}) async {
    final RenderBox renderBox =
        fieldKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final Offset offset =
        renderBox.localToGlobal(Offset.zero, ancestor: overlay);

    double screenWidth = MediaQuery.of(context).size.width;
    double menuWidth = screenWidth - horizontalPadding.w * 2;

    final selectedIndex = await showMenu<int>(
      context: context,
      position: RelativeRect.fromLTRB(
        horizontalPadding.w,
        offset.dy + renderBox.size.height,
        horizontalPadding.w,
        0,
      ),
      constraints: BoxConstraints(
        minWidth: menuWidth,
        maxWidth: menuWidth,
      ),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
        side: BorderSide(color: AppColors.kAsh, width: borderWidth ?? 1.r),
      ),
      elevation: 0,
      items: items
          .asMap()
          .entries
          .map((entry) => PopupMenuItem<int>(
                value: entry.key,
                child: TextView(text: entry.value),
              ))
          .toList(),
    );

    if (selectedIndex != null) {
      onSelected(items[selectedIndex]);
    }
  }
}
