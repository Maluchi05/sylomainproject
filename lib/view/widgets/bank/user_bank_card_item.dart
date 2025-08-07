import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';

class UserBankCardItem extends ConsumerStatefulWidget {
  final String accountName;
  final String bankName;
  final String accountNumber;
  final bool? isDefault;
  final   VoidCallback onTap;
  const UserBankCardItem( { required this.accountName, required this.bankName, required this.accountNumber, required this.onTap, this.isDefault=false,  super.key});

  @override
  ConsumerState<UserBankCardItem> createState() => _UserBankCardItemState();
}

class _UserBankCardItemState extends ConsumerState<UserBankCardItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: widget.isDefault == true
              ? AppColors.kButtonFoundation
              : AppColors.kInActiveButton,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: widget.isDefault == true
                  ? AppColors.kFoundation
                  : AppColors.kDisabledButton,
              width: 1.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Column for left text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: widget.accountName,
                    fontSize: 14.spMin,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      TextView(
                        text: widget.bankName,
                        color: AppColors.kSubText,
                        fontSize: 12.spMin,
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      Icon(
                        Icons.circle,
                        size: 5.r,
                        color: AppColors.kGrayBorderPin,
                      ),
                      SizedBox(
                        width: 6.w,
                      ),
                      TextView(
                        text: widget.accountNumber,
                        color: AppColors.kSubText,
                        fontSize: 12.spMin,
                        fontWeight: FontWeight.normal,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Right-side text
            widget.isDefault == true
                ? Container(
              padding:
              EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.kGreenFoundation,
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Center(
                child: TextView(
                  text: TTexts.defaultText,
                  color: Colors.white,
                  fontSize: 12.spMin,
                  //fontWeight: FontWeight.bold,
                ),
              ),
            )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
