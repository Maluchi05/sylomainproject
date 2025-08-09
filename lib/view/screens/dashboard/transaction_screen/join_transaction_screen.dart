import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';

import '../../../../src/components.dart';
import '../../../../src/utils.dart';

class TransactionPreview extends ConsumerWidget {
  final String creator;
  final String transactionId;
  final String description;
  final double price;

  const TransactionPreview({super.key, required this.creator, required this.transactionId, required this.description, required this.price});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var trxProvider = ref.watch(trxViewModel);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       TextView( text: 'Transaction Preview', fontWeight: FontWeight.bold, fontSize: 18,),
        const SizedBox(height: 24),
        _buildRow('Creator:', creator),
        const SizedBox(height: 16),
        _buildRow('Description:', description),
        const SizedBox(height: 16),
        _buildRow('Price:', 'NGN ${price.toStringAsFixed(2)}'),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DefaultButtonMain(
              width: 145.w,
              buttonState: trxProvider.isLoadingTransactions ? ButtonState.loading : ButtonState.idle,
              onPressed: (){
                trxProvider.joinATransaction( context, transactionId).then((val){
                });
              }, textColor: AppColors.kWhite,
              borderColor:  AppColors.kGreen,  color: AppColors.kGreen,
              text: "Accept", ),
            const SizedBox(width: 12),

            DefaultButtonMain(
              width: 145.w,
              buttonState: trxProvider.isLoadingTransactionUpdate? ButtonState.loading : ButtonState.idle,
              onPressed: (){
                trxProvider.rejectATransaction(context, transactionId).then((val){
                });
              }, textColor: AppColors.kWhite,
              borderColor:  AppColors.kRed,  color: AppColors.kRed,
              text: "Reject", ),
          ],
        )
      ],
    );
  }



  Widget _buildRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       TextView( text:
          label,  fontWeight: FontWeight.w600,
         fontSize: 14,
        ),
        const SizedBox(height: 4),
       TextView( text: value,   fontSize: 15,
        ),
      ],
    );
  }


}
