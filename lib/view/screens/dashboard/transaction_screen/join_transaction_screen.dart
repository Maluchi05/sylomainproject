import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/page_headerc.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';

import '../../../../src/components.dart';
import '../../../../src/utils.dart';
import '../../../components/booking_card.dart';



class JoinTransactionScreen extends ConsumerStatefulWidget {

  const JoinTransactionScreen({super.key});

  @override
  ConsumerState<JoinTransactionScreen> createState() =>
      TransactionHistoryScreenState();
}

class TransactionHistoryScreenState extends ConsumerState<JoinTransactionScreen> {


  final TextEditingController _transactionIdController = TextEditingController();
  final trxFormKey = GlobalKey<FormState>();

  final List<String> tabs = ['All', 'Active', 'Completed', 'Cancelled'];
  @override
  Widget build(BuildContext context) {

    var trxProvider = ref.watch(trxViewModel);
    return  DefaultTabController(
      length: tabs.length, // Number of tabs
      child: Scaffold(
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        appBar: AppBars.mainAppBar(context,
            backgroundColor: AppColors.kScaffoldBackgroundColor,
            arrowBackColor: null, isVisible: false, bottomVisible: true,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(8),
              child: Container(
                height: 12,
                color: const Color(0xFFF6F8FA), // Your separator color
              ),
            ),
            text: "Join Transactions"),
        body: Padding(
          padding: EdgeInsetsGeometry.all(15.r),
          child:  Form(
            key: trxFormKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Gap(50),
                const SizedBox(height: 16),
                TextView( text:
                'Please enter the Transaction ID you received from the person you are transacting with.',
                  textAlign: TextAlign.center, maxLines: 4,

                ),
                const SizedBox(height: 24),
                CustomTextField(fieldLabel: 'Transaction ID', hint: 'Enter transaction ID',
                  validator: (val) => Validators().validateEmptyTextField(val),
                  controller: _transactionIdController,),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child:  DefaultButtonMain(
                    buttonState: trxProvider.isLoadingTransactions ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){

                      if (trxFormKey.currentState!.validate()) {
                        trxProvider.findATransaction( context, _transactionIdController.text);
                      }

                    }, textColor: AppColors.kWhite,
                    text: "Join Transaction", ),


                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  

  void showTransactionPreviewDialog(BuildContext context, {

    required String creator,
    required String transactionId,
    required String description,
    required double price,
  }) {


  }

}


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
