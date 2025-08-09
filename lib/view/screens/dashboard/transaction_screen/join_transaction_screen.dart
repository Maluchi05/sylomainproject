import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/app_bars.dart';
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
                        trxProvider.joinATransaction( context, _transactionIdController.text).then((val){
                        });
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

    var trxProvider = ref.watch(trxViewModel);
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Transaction Preview',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              _buildRow('Creator:', creator),
              const SizedBox(height: 16),
              _buildRow('Description:', description),
              const SizedBox(height: 16),
              _buildRow('Price:', '₦${price.toStringAsFixed(2)}'),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  DefaultButtonMain(
                    width: 150.w,
                    buttonState: trxProvider.isLoadingTransactions ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      trxProvider.joinATransaction( context, _transactionIdController.text).then((val){
                      });
                    }, textColor: AppColors.kWhite,
                    borderColor:  AppColors.kGreen,  color: AppColors.kGreen,
                    text: "Accept", ),
                  const SizedBox(width: 12),

                  DefaultButtonMain(
                    width: 150.w,
                    buttonState: trxProvider.isLoadingTransactionUpdate ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      trxProvider.acceptAndUpdateATransaction(transactionId: transactionId, description: description, price: price.toString() ).then((val){
                      });
                    }, textColor: AppColors.kWhite,
                    borderColor:  AppColors.kGreen,  color: AppColors.kGreen,
                    text: "Accept", ),

                  DefaultButtonMain(
                    width: 150.w,
                    buttonState: trxProvider.isLoadingTransactions ? ButtonState.loading : ButtonState.idle,
                    onPressed: (){
                      trxProvider.rejectATransaction(transactionId).then((val){
                      });
                    }, textColor: AppColors.kWhite,
                    borderColor:  AppColors.kRed,  color: AppColors.kRed,
                    text: "Reject", ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
      ],
    );
  }






}