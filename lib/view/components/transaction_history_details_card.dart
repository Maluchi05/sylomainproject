import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/utils/custom_print.dart';
class TransactionHistoryDetailsCard extends StatelessWidget {

  final Transaction trxResponseModel;

  const TransactionHistoryDetailsCard({
    super.key,
    required this.trxResponseModel,
  });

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


  @override
  Widget build(BuildContext context) {
    logger.w(trxResponseModel.toJson());
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
        text: "Transaction Detail",
        textSize: 20,
        bottomVisible: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(8),
          child: Container(
            height: 8,
            color: const Color(0xFFF4F4F4), // Your separator color
          ),

        ),

      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gap(100),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView( text:
                  "${trxResponseModel.userId!.lastName} ${trxResponseModel.userId!.lastName}",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                Row(
                  children: [
                    Icon(Icons.edit_note_sharp, size: 18.spMin,),
                    SizedBox(width: 12),
                    Icon(CupertinoIcons.chat_bubble_text_fill, size: 18.spMin),
                  ],
                ),
              ],
            ),
            TextView( text:
              trxResponseModel.userRole.toString(),
            ),
            const SizedBox(height: 16),

            // Amount & Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView( text:
                  'NGN ${double.parse(trxResponseModel.paymentAmount.toString()).toStringAsFixed(2)}',
                  color: AppColors.kPrimary1,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: getStatusColor(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: TextView( text:
                    trxResponseModel.status.toString(),   color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),

            // Escrow
            _labelValueRow('Escrow', trxResponseModel.locked == true ? 'Locked' : 'Not Locked'),
            const SizedBox(height: 16),

            // Contact & Created
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _labelValueColumn('Contact', trxResponseModel.email.toString()),
                _labelValueColumn(
                  'Created',
                  DateFormat.yMMMd().format(DateTime.parse(trxResponseModel.createdAt.toString())),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Transaction ID
            TextView( text:
              'Transaction ID', fontWeight: FontWeight.w500
            ),
            ///const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView( text:
                  trxResponseModel.id.toString(), overflow: TextOverflow.ellipsis,
                ),
                IconButton(
                  onPressed: () {
                    Clipboard.setData( ClipboardData(text: trxResponseModel.id.toString()));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: TextView( text:'Transaction ID copied', color: AppColors.kWhite,)),
                    );
                  },
                  icon: Icon(Icons.copy, color: AppColors.kPrimaryBlack, size: 16),
                )
              ],
            ),
            const SizedBox(height: 16),

            // Description
            _labelValueRow('Description', trxResponseModel.productDetails!.description.toString()),
            const SizedBox(height: 24),

            // Buttons
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Handle submit waybill
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.kPrimary1,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: TextView( text:'Submit Waybill'),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    // TODO: Handle complete transaction
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: TextView( text:'Complete Transaction'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    // TODO: Handle cancel
                    Navigator.of(context).pop();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: BorderSide(color: Colors.red),
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: TextView( text:'Cancel'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }


  Widget _labelValueColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView( text: label,  fontWeight: FontWeight.w500),
        const SizedBox(height: 4),
        TextView( text: value,  )
      ],
    );
  }

  Widget _labelValueRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView( text: label,  fontWeight: FontWeight.w500),
        const SizedBox(height: 4),
        TextView( text: value,  )
      ],
    );
  }

}