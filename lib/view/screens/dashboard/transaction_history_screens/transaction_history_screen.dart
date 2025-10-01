

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sylo/src/components.dart';
import 'package:sylo/view/widgets/custom_tab_bar.dart';
import 'package:sylo/view/widgets/empty_state_screen.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';

import 'package:sylo/src/config.dart';

import '../../../../src/utils.dart';

class TransactionHistoryScreen extends ConsumerStatefulWidget {
  final String status;

  const TransactionHistoryScreen({super.key, required this.status});

  @override
  ConsumerState<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends ConsumerState<TransactionHistoryScreen> {


  @override
  void initState() {
    Future.microtask((){
      ref.read(trxViewModel).fetchTransactions(context, status: widget.status, );
    });
    super.initState();
  }

  final List<String> tabs = ['All', 'Active', 'Completed', 'Cancelled'];
  @override
  Widget build(BuildContext context) {

    // var trxProvider = ref.watch(trxViewModel);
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
                height: 8,
                color: const Color(0xFFF6F8FA), // Your separator color
              ),

            ),
            text: "Transactions"),
        body: SafeArea(
          child: Column(
            children: [
              CustomTabBar(
                physics: const NeverScrollableScrollPhysics(),
                tabs: tabs,
              ),

              Expanded(
                child: const TabBarView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    // Placeholder content for each tab
                    TransactionListFilter( status: "all",),
                    TransactionListFilter( status: "active",),
                    TransactionListFilter( status: "completed",),
                    TransactionListFilter( status: "cancelled",),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }



}



class TransactionListFilter extends ConsumerStatefulWidget {

  final String status;
  const TransactionListFilter({super.key, required this.status});

  @override
  ConsumerState<TransactionListFilter> createState() => _TransactionListFilterState();
}

class _TransactionListFilterState extends ConsumerState<TransactionListFilter> {



  @override
  void initState() {
    Future.microtask((){
      ref.read(trxViewModel).fetchTransactions(context,
        status: widget.status, );
    });

    super.initState();
  }




  @override
  Widget build(BuildContext context) {

    var trxProvider = ref.watch(trxViewModel);

    return XResponsiveWrap.mobile( loading: trxProvider.isLoadingTransactions,
        backgroundColor:Colors.transparent,
        onRefresh: (){

      logger.w(widget.status);
          return     ref.watch(trxViewModel).fetchTransactions(context,
            status: widget.status );
        },
        children: [
          trxProvider.transactionList.isEmpty ?  const EmptyStateScreen( stateType: EmptyStateType.transactions,
          ) :  Column(
            children: [
              ListView.builder(
                  shrinkWrap: true,
                  itemCount: trxProvider.transactionList.length,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    var model = trxProvider.transactionList[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 20.h),
                      child: TrxItemDesign(  trxResponseModel: model,),);
                  }),
            ],
          )
        ]);
  }
}


