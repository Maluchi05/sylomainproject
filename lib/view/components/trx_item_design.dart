import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/config.dart';

import '../../src/components.dart';
import '../../src/utils.dart';

class TrxItemDesign extends StatelessWidget {
  final Transaction trxResponseModel;

  const TrxItemDesign({super.key, required this.trxResponseModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 0.w),
      child: GestureDetector(
        onTap: (){
          context.push(AppRouteNames.trxDetailsScreen,extra: {
            "trxResponseModel" : trxResponseModel
          });

        },
        child: Card(
          surfaceTintColor: Colors.white,
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: SizedBox(
            height: 80.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Row(
                children: [
                  Container(
                    height: 40.h,
                    width: 40.h,
                    decoration: BoxDecoration(
                      color: AppColors.kPrimary1.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: const Icon(Icons.wallet_giftcard, color: AppColors.kPrimary1),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: trxResponseModel.productDetails?.description ?? "No Description",
                          maxLines: 1,
                          textOverflow: TextOverflow.ellipsis,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        SizedBox(height: 4.h),
                        TextView(
                          text: UtilFunctions.formatDate(trxResponseModel.createdAt.toString()),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.grey.shade600,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TextView(
                        text: 'NGN ${UtilFunctions.formatAmount(double.parse(trxResponseModel.paymentAmount != null ? trxResponseModel.paymentAmount.toString() : '0'))}',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                        decoration: BoxDecoration(
                          color: getColour(trxResponseModel.userRole.toString()).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: TextView(
                          text: UtilFunctions.capitalizeAllWord(trxResponseModel.userRole.toString()),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: getColour(trxResponseModel.buyerConfirmed.toString().toLowerCase()),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color getColour(String status) {
    final normalized = status.toLowerCase();
    if (normalized == "debit") return Colors.red;
    return Colors.green;
  }
}














/*
import 'package:flutter/material.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/src/config.dart';

import '../../src/components.dart';
import '../../src/utils.dart';

class TrxItemDesign extends StatelessWidget {
  final Transaction trxResponseModel;

  const TrxItemDesign({super.key, required this.trxResponseModel});

  @override
  Widget build(BuildContext context) {
     return SizedBox( height: 80.h,
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
        child: Card(surfaceTintColor: Colors.white, color: AppColors.kGrey,
          child: ListTile(
            //minLeadingWidth: 50,
            leading: const Icon(Icons.wallet_giftcard, color: AppColors.kPrimary1,),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView(
                    text: trxResponseModel.productDetails!.description.toString(),
                    maxLines: 1,
                    textOverflow: TextOverflow.ellipsis,
                    fontSize: 12.sp, fontWeight: FontWeight.w500
                ),
                TextView( text:  UtilFunctions.formatDate(trxResponseModel.createdAt.toString()),
                  fontSize: 12.sp,  fontWeight: FontWeight.w500, color: Colors.grey,
                ),
              ],
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView( text: 'NGN ${UtilFunctions.formatAmount(double.parse(trxResponseModel.paymentAmount != null ? trxResponseModel.paymentAmount.toString() : '0'))}',
                    fontSize: 12.sp, fontWeight: FontWeight.bold
                ),
                TextView( text:  UtilFunctions.capitalizeAllWord(trxResponseModel.userRole.toString()),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,  color:  getColour(
                      trxResponseModel.buyerConfirmed.toString().toLowerCase()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  getColour(status) {
    if (status.toString().toLowerCase() == "debit") {
      return Colors.red;
    } else {
      return Colors.green;
    }
  }
}

 */
