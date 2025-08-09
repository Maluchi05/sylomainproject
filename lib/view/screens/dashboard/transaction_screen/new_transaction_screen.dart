
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/model/local/dummy_data.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';

class NewTransactionScreen extends ConsumerStatefulWidget {
  final String trxType;

  const NewTransactionScreen( {super.key,  required this.trxType,});

  @override
  ConsumerState<NewTransactionScreen> createState() => _NewTransactionScreenState();
}

class _NewTransactionScreenState extends ConsumerState<NewTransactionScreen> {

  TextEditingController paymentAmountController = TextEditingController();
  TextEditingController paymentDescController = TextEditingController();


  final trxFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kWhite,
      appBar: AppBars.mainAppBar(
        context,
        text: "${widget.trxType} Transaction Details",
        backgroundColor: Colors.white,
        textSize: 20.spMin,
        arrowBackColor: Colors.black,
        buttonColor: Colors.white,
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: trxFormKey,
          child: Column(
            children: [
              // FORM CARD
              Column(
                children: [
                  Gap(20),
                  // TextView(
                  //   text: "Product Details",
                  //   color: AppColors.kTextBlack,
                  //   fontWeight: FontWeight.bold,
                  //   fontSize: 20.spMin,
                  // ),
                  // SizedBox(height: 20.h),
                  CustomTextField(
                    //height: ,   this one is biggest
                    fieldLabel: 'Product Description',
                    hint: 'Enter product description',
                    controller: paymentDescController,
                    validator:  (value)=> Validators().validateEmptyField(value),
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    fieldLabel: 'Price/Amount',
                    hint: 'Enter price/amount',
                    keyboardType: TextInputType.number,
                    controller: paymentAmountController,
                    validator: (value)=> Validators().validateEmptyField(value),
                  ),
                  SizedBox(height: 16.h),

                  // TextView(
                  //   text: "Contact Details",
                  //   color: AppColors.kTextBlack,
                  //   fontWeight: FontWeight.bold,
                  //   fontSize: 20.spMin,
                  // ),
                  CustomTextField(
                    initialValue: DummyData.emailAddress,
                    readOnly: true,
                    fieldLabel: 'Email Address',
                    validator:  (value)=> Validators().validateEmptyField(value),
                  ),
                ],
              ),


              Gap(50),
              // NEXT BUTTON

              DefaultButtonMain(
                text: 'Start Transaction',
                onPressed: (){

                  if (trxFormKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) {
                        return TransactionConfirmationDialog(
                          paymentAmount: paymentAmountController.text,
                          paymentDescription: paymentDescController.text,
                          selectedUserType: widget.trxType,
                        );
                      },
                    );
                  }



                } ,
              )
            ],
          ),
        ),
      ),
    );
  }
}











class TransactionConfirmationDialog extends ConsumerWidget {

  final String paymentAmount;
  final String paymentDescription;
  final String selectedUserType;

  const TransactionConfirmationDialog({super.key, required this.paymentAmount, required this.paymentDescription, required this.selectedUserType});


  @override
  Widget build(BuildContext context, WidgetRef ref) {

    var trxProvider =   ref.watch(trxViewModel);
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: "Create Escrow Transaction",
              fontSize: 20.spMin,
              fontWeight: FontWeight.bold,
              color: AppColors.kTextBlack,
            ),
            SizedBox(height: 30.h),

            Row(
              children: [
                Container(
                  height: 60.h,
                  width: 60.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.kPrimary1,
                  ),
                  child: Icon(Icons.person, color: AppColors.kWhite, size: 35.r,),
                ),
                SizedBox(width: 7.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                        text: 'Transaction',
                      color: AppColors.kTextBlack,
                      fontSize: 15.5.spMin,
                      fontWeight: FontWeight.bold,
                    ),
                    TextView(
                     text: "NGN " +UtilFunctions.formatAmount(double.parse(paymentAmount)),
                     // text: paymentAmount,
                      color: AppColors.kPrimary1Dark,
                      fontSize: 20.spMin,
                      fontWeight: FontWeight.bold,
                    )
                  ],
                )
              ],
            ),
            SizedBox(height: 16.h),
            TextView(
              text: "Are you sure you want to proceed with this transaction?",
                fontSize: 14.spMin,
                maxLines: 3,
                color: Colors.black54,
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 30.h),
            Row(
              children: [
                DefaultButtonMain(
                  text:   "Cancel",
                  width: 150.w,
                  color: Colors.white,
                  textColor: AppColors.kPrimary1,
                  onPressed: (){
                    context.pop();
                  },
                ),
                SizedBox(width: 10.w),

                DefaultButtonMain(
                  text:   "Confirm",
                  width: 150.w,
                  buttonState: trxProvider.isLoadingTransactions? ButtonState.loading: ButtonState.idle,
                  onPressed: (){
                    trxProvider.createATransaction(context, paymentAmount: paymentAmount, paymentDescription: paymentDescription, selectedUserType: selectedUserType);
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

