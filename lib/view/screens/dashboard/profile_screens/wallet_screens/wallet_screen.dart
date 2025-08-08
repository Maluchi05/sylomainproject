import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/view/components/custom_text.dart';

import '../../../../../src/components.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBars.mainAppBar(context,
          backgroundColor: AppColors.kScaffoldBackgroundColor,
          arrowBackColor: Colors.black, isVisible: true, bottomVisible: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(8),
            child: Container(
              height: 8,
              color: const Color(0xFFF6F8FA), // Your separator color
            ),

          ),
          text: "Wallet"),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wallet Balance Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black. withOpacity(0.05),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: 'Total Balance',
                      fontSize: 14.sp,
                      color: Colors.grey.shade600,
                  ),
                  SizedBox(height: 8.h),
                  TextView(
                    text: '\$12,450.75',
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _walletAction(
                          icon: Icons.add_circle_outline,
                          label: 'Add Funds',
                          onTap: () {}),
                      _walletAction(
                          icon: Icons.arrow_downward,
                          label: 'Withdraw',
                          onTap: () {}),
                      _walletAction(
                          icon: Icons.sync_alt,
                          label: 'Transfer',
                          onTap: () {}),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 30.h),

            // Section Title
            TextView(
              text: 'Recent Transactions',
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
            ),
            SizedBox(height: 12.h),

            // Transaction List
            Column(
              children: List.generate(5, (index) {
                return _transactionItem(
                  title: 'Transfer to Marshal',
                  date: 'Aug 3, 2025',
                  amount: '-\$250.00',
                  isCredit: false,
                );
              }),
            )
          ],
        ),
      ),
    );
  }

  Widget _walletAction(
      {required IconData icon,
        required String label,
        required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.backgroundAsh,//const Color(0xFFECEFFC),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: const Color(0xFF475AD7), size: 24.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              color: Colors.black87,
            ),
          )
        ],
      ),
    );
  }

  Widget _transactionItem({
    required String title,
    required String date,
    required String amount,
    required bool isCredit,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(
            isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: isCredit ? Colors.green : Colors.red,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: title,
                    fontSize : 14.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                TextView(
                  text: date,
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
          TextView(
           text: amount,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: isCredit ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }
}
