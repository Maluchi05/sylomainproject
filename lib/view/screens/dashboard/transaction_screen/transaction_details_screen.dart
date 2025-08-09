
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/components.dart';

class TransactionDetailsPage2 extends StatelessWidget {
  const TransactionDetailsPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kWhite,
      appBar: AppBars.mainAppBar(
        context,
        text: "Transaction Details",
        backgroundColor: Colors.white,
        arrowBackColor: Colors.black,
        buttonColor: Colors.white,
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // FORM CARD
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6.r,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  TextView(
                    text: "Product Details",
                    color: AppColors.kTextBlack,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                  SizedBox(height: 20.h),
                  CustomTextField(
                    //height: ,   this one is biggest
                    fieldLabel: 'Product Description',
                    hint: 'Enter product description',
                  ),
                  SizedBox(height: 16.h),
                  CustomTextField(
                    fieldLabel: 'Price/Amount',
                    hint: 'Enter price/amount',
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 16.h),

                  TextView(
                    text: "Contact Details",
                    color: AppColors.kTextBlack,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                  CustomTextField(
                    fieldLabel: 'Email Address',
                    hint: '123@gmail.com',
                  ),

                  SizedBox(height: 16.h),

                  TextView(
                    text: "Amount: ",
                    color: AppColors.kTextBlack,
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                    textAlign: TextAlign.left,

                  ),

                ],
              ),
            ),

            const Spacer(),

            // NEXT BUTTON
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kPrimary1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) {
                      return TransactionConfirmationDialog(
                        onConfirm: () {
                          // Your transaction code here
                          print("Transaction Confirmed");
                        },
                      );
                    },
                  );
                },
                child: Text(
                  'Start Transaction',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}











class TransactionConfirmationDialog extends StatelessWidget {
  final VoidCallback onConfirm;

  const TransactionConfirmationDialog({
    super.key,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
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
            Row(
              children: [
                Container(
                  height: 60.h,
                  width: 60.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.kBackgroundDark,
                    image: const DecorationImage(
                      image: AssetImage(AppImagesPngs.profilePic),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 7.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                        text: 'Transaction',
                      color: AppColors.kTextBlack,
                      fontSize: 13.5,
                      fontWeight: FontWeight.bold,
                    ),
                    TextView(
                      text: '1,000,000',
                      color: AppColors.kPrimary1,
                      fontSize: 11,
                      fontWeight: FontWeight.normal,
                    )
                  ],
                )
              ],
            ),
            SizedBox(height: 16.h),
            TextView(
              text: "Confirm Transaction",
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.kTextBlack,
            ),
            SizedBox(height: 10.h),
            TextView(
              text: "Are you sure you want to proceed with this transaction?",
                fontSize: 14.sp,
                color: Colors.black54,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(
                        color: Colors.black87,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.kPrimary1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      onConfirm();
                    },
                    child: Text(
                      "Confirm",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}



///BELOW I MADE IT A STATEFUL WIDGET



// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:sylo/src/config.dart';
// import 'package:sylo/src/components.dart';
//
// class TransactionDetailsPage2 extends StatefulWidget {
//   const TransactionDetailsPage2({super.key});
//
//   @override
//   State<TransactionDetailsPage2> createState() => _TransactionDetailsPage2State();
// }
//
// class _TransactionDetailsPage2State extends State<TransactionDetailsPage2> {
//   final TextEditingController _amountController = TextEditingController();
//   String _enteredAmount = '';
//
//   @override
//   void initState() {
//     super.initState();
//     _amountController.addListener(() {
//       setState(() {
//         _enteredAmount = _amountController.text;
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     _amountController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.kWhite,
//       appBar: AppBars.mainAppBar(
//         context,
//         text: "Transaction Details",
//         backgroundColor: Colors.white,
//         arrowBackColor: Colors.black,
//         buttonColor: Colors.white,
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.w),
//         child: Column(
//           children: [
//             // FORM CARD
//             Container(
//               padding: EdgeInsets.all(16.w),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 6.r,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   TextView(
//                     text: "Product Details",
//                     color: AppColors.kTextBlack,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20.sp,
//                   ),
//                   SizedBox(height: 20.h),
//                   CustomTextField(
//                     fieldLabel: 'Product Description',
//                     hint: 'Enter product description',
//                   ),
//                   SizedBox(height: 16.h),
//                   CustomTextField(
//                     fieldLabel: 'Price/Amount',
//                     hint: 'Enter price/amount',
//                     keyboardType: TextInputType.number,
//                     controller: _amountController,
//                   ),
//                   SizedBox(height: 16.h),
//
//                   TextView(
//                     text: "Contact Details",
//                     color: AppColors.kTextBlack,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20.sp,
//                   ),
//                   CustomTextField(
//                     fieldLabel: 'Email Address',
//                     hint: '123@gmail.com',
//                   ),
//
//                   SizedBox(height: 16.h),
//
//                   TextView(
//                     text: "Amount: $_enteredAmount", // <-- live update here
//                     color: AppColors.kTextBlack,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 17.sp,
//                     textAlign: TextAlign.left,
//                   ),
//                 ],
//               ),
//             ),
//
//             const Spacer(),
//
//             // NEXT BUTTON
//             SizedBox(
//               width: double.infinity,
//               height: 48.h,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.kPrimary1,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12.r),
//                   ),
//                 ),
//                 onPressed: () {
//                   // Your next page navigation
//                 },
//                 child: Text(
//                   'Start Transaction',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white,
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//







