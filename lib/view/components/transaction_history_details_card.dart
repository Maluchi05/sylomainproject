import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/model/response/transaction_history_response.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/utils/custom_print.dart';
import 'package:sylo/utils/enums.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';
class TransactionHistoryDetailsCard extends ConsumerWidget {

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
  Widget build(BuildContext context, WidgetRef ref) {
    // logger.w(trxResponseModel.toJson());

    var trxProvider = ref.watch(trxViewModel);
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
        text: "Transaction Details",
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
        padding: EdgeInsets.all(14.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gap(100),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                trxResponseModel.participants!.isNotEmpty
                    ? TextView( text:
                  "${trxResponseModel.participants!.first.firstName.toString() ?? ''} ${trxResponseModel.participants?.first.lastName.toString() ?? ""}",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ) : TextView(text: "No Participant"),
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


                Visibility(
                  visible: trxResponseModel.selectedUserType.toString().toLowerCase() == "buyer" ,
                  replacement: DefaultButtonMain(
                    buttonState: trxProvider.isLoadingWeighBillTransaction ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                    }, textColor: AppColors.kWhite,
                    text: "Submit Weigh-bill", ),
                  child: DefaultButtonMain(
                    buttonState: trxProvider.isLoadingWeighBillTransaction ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      //trxProvider.completeATransaction(trxResponseModel.id.toString());
                    }, textColor: AppColors.kWhite,
                    text: "View Weigh-bill", ),
                ),


                const SizedBox(height: 12),


                Visibility(
                  visible: trxResponseModel.status.toString().toLowerCase() == "pending" ,
                  child: DefaultButtonMain(
                    buttonState: trxProvider.isLoadingConfirmTransaction ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      trxProvider.completeATransaction(trxResponseModel.id.toString());
                    }, textColor: AppColors.kWhite,
                    borderColor:  AppColors.kGreen,  color: AppColors.kGreen,
                    text: "Complete Transaction", ),
                ),

                const SizedBox(height: 12),

                Visibility(
                  visible: trxResponseModel.status.toString().toLowerCase() != "cancelled" ,
                  child: DefaultButtonMain(
                    buttonState: trxProvider.isLoadingCancelTransaction ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      trxProvider.cancelATransaction(trxResponseModel.id.toString());
                    },
                    loaderColor: AppColors.kRed,
                    color: AppColors.kWhite, textColor: Colors.red,
                    borderColor: Colors.red,
                    text: "Cancel", ),
                )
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