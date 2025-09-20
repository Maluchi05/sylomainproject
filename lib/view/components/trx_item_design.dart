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
    return GestureDetector(
      onTap: (){
        context.push(AppRouteNames.trxDetailsScreen,extra: {
          "trxResponseModel" : trxResponseModel
        });

      },
      child: Card(
        color: AppColors.kWhite,
      elevation: 0,
      margin: EdgeInsets.only(bottom: 16.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: const Color(0xFFE0E0E0)), // light border
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Date and Status Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView(
                  text: UtilFunctions.formatDate(trxResponseModel.createdAt.toString()),
                  fontSize: 14.spMin,
                  fontWeight: FontWeight.w600,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: getStatusColor().withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: TextView(
                    text: UtilFunctions.capitalizeAllWord( trxResponseModel.status.toString()),
                    fontSize: 12.spMin,
                    fontWeight: FontWeight.w600,
                    color: getStatusColor()
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            /// Image and Details
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                    AppImagesPngs.orderImage,
                    width: 56.w,
                    height: 56.h,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon( color: AppColors.kPrimary1,
                        Icons.shopping_cart_checkout,
                        size: 56.w, // relative size using screen_util
                      );
                    },
                  ),
                ),

                SizedBox(width: 14.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                      text:  trxResponseModel.productDetails!.description.toString(),
                      fontSize: 16.spMin,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(height: 4.h),
                    // TextView(
                    //   text: '$bookings booked',
                    //   fontSize: 14.spMin,
                    //   color: Colors.grey,
                    // ),
                    // SizedBox(height: 2.h),
                    TextView(
                      text: 'Service ID: ${ trxResponseModel.id!.toString()}',
                      fontSize: 14.spMin,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    ),
    );
  }


  Color getStatusColor() {
    if (trxResponseModel.status == "cancelled") return Colors.red;
    switch (trxResponseModel.status.toString().toLowerCase()) {
      case 'pending':
        return AppColors.kPrimary1;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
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
                    fontSize: 12.spMin, fontWeight: FontWeight.w500
                ),
                TextView( text:  UtilFunctions.formatDate(trxResponseModel.createdAt.toString()),
                  fontSize: 12.spMin,  fontWeight: FontWeight.w500, color: Colors.grey,
                ),
              ],
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView( text: 'NGN ${UtilFunctions.formatAmount(double.parse(trxResponseModel.paymentAmount != null ? trxResponseModel.paymentAmount.toString() : '0'))}',
                    fontSize: 12.spMin, fontWeight: FontWeight.bold
                ),
                TextView( text:  UtilFunctions.capitalizeAllWord(trxResponseModel.userRole.toString()),
                  fontSize: 12.spMin,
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
