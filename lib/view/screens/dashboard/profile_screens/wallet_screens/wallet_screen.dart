import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/model/response/wallet_history_response.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view/widgets/empty_state_screen.dart';
import 'package:sylo/view_model/dashboard/wallet_view_model.dart';

import '../../../../../src/components.dart';

class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});



  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  @override
  void didChangeDependencies() {
   ref.watch(walletViewModel).fetchUserWallet();
   ref.watch(walletViewModel).fetchWalletHistory(context, searchString: "");
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
     var walletProvider =   ref.watch(walletViewModel);
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: AppBars.mainAppBar(context,
          backgroundColor: AppColors.kScaffoldBackgroundColor,
          arrowBackColor: null, isVisible: false, bottomVisible: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(8),
            child: Container(
              height: 8,
              color: const Color(0xFFF6F8FA), // Your separator color
            ),

          ),
          text: "Wallet"),
      body: XResponsiveWrap.mobile( onRefresh: (){
        walletProvider.fetchUserWallet();
        return  walletProvider.fetchWalletHistory(context);
      },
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
                  color: Colors.black. withValues(alpha: 0.05),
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
                  fontSize: 14.spMin,
                  color: Colors.grey.shade600,
                ),
                SizedBox(height: 8.h),
                TextView(
                  text: UtilFunctions.formatAmount(double.parse(walletProvider.walletBalanceResponse?.data?.wallet?.balance.toString() ?? "0")),
                  fontSize: 32.spMin,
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
                        isLoading: walletProvider.isLoadingFunding,
                        onTap: () {
                          walletProvider.checkFundingReadiness();
                        }),
                    _walletAction(
                        icon: Icons.arrow_downward,
                        label: 'Withdraw',
                        isLoading: walletProvider.isLoadingWithdrawal,
                        onTap: () {}),
                    _walletAction(
                        icon: Icons.sync_alt,
                        label: 'Transfer',
                        isLoading: walletProvider.isLoadingTransfer,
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
            fontSize: 16.spMin,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          SizedBox(height: 12.h),

          // Transaction List
          walletProvider.walletHistory.isEmpty ?  const EmptyStateScreen( stateType: EmptyStateType.walletHistory,
          ) :  Column(
            children: [
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: walletProvider.walletHistory.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    var model = walletProvider.walletHistory[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 20.h),
                      child: _transactionItem(  trxResponseModel: model,),);
                  }),
            ],
          )
        ],
      ),
    );
  }

  Widget _walletAction(
      {required IconData icon,
        required String label,
        required bool isLoading,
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
            child: Visibility(
              visible: !isLoading,
              replacement: SizedBox( width: 24, height: 24, child: CircularProgressIndicator(color: AppColors.kPrimary1) ,),
                child: Icon(icon, color: AppColors.kPrimary1, size: 24.spMin)),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12.spMin,
              color: Colors.black87,
            ),
          )
        ],
      ),
    );
  }

  Widget _transactionItem({
    required WalletTransactions trxResponseModel,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(
            trxResponseModel.type?.toLowerCase() == "deposit" ? Icons.arrow_downward : Icons.arrow_upward,
            color:  trxResponseModel.type?.toLowerCase() == "deposit"  ? Colors.green : Colors.red,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: trxResponseModel.type!.toLowerCase(),
                    fontSize : 14.spMin,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                TextView(
                  text: UtilFunctions.formatDate( trxResponseModel.createdAt.toString(), ),
                    fontSize: 12.spMin,
                    color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
          TextView(
           text: "NGN ${UtilFunctions.formatAmount(double.parse(trxResponseModel.amount.toString()))}",
              fontSize: 14.spMin,
              fontWeight: FontWeight.bold,
              color:  trxResponseModel.type?.toLowerCase() == "deposit"  ? Colors.green : Colors.red,
          ),
        ],
      ),
    );
  }
}
