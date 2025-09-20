import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/model/local/dummy_data.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';

import '../../../../src/utils.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {

  final TextEditingController _transactionIdController = TextEditingController();

  final trxFormKey = GlobalKey<FormState>();
  String selectedRole = '';


  @override
  Widget build(BuildContext context) {
    var trxProvider = ref.watch(trxViewModel);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.kBackgroundDark,
                      image: const DecorationImage(
                        image: AssetImage(AppImagesPngs.profilePic),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: 55.h,
                    width: 55.w,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderAsh),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: ImageView.svg(AppImagesSvgs.notificationBell),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              TextView(
                text: 'Hi ${DummyData.firstName.toString()}!',
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 3.h),
              const TextView(
                text: 'Welcome back',
                fontSize: 15,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: 30.h),

              Padding(
                padding: EdgeInsets.all(8.h),
                child: Divider(height: 1.h),
              ),

              const TextView(
                text: 'Create Transaction',
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),

              SizedBox( height: 150.h,
                child: Column(
                  children: [

                    SizedBox(height: 20.h),
                    Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        optionCard('Buyer', Icons.shopping_cart, selectedRole == 'Buyer'),
                        optionCard('Seller', Icons.store, selectedRole == 'Seller'),
                      ],
                    ),

                  ],
                ),
              ),

              SizedBox(height: 30.h),

              Padding(
                padding: EdgeInsets.all(8.h),
                child: Divider(height: 1.h),
              ),
              const TextView(
                text: 'Join Transaction',
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsetsGeometry.all(0.r),
                child:  Form(
                  key: trxFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      TextView( text:
                      'Please enter the Transaction ID you received from the person you are transacting with.',
                        textAlign: TextAlign.start, maxLines: 4,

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


              SizedBox(height: 5.h),


            ],
          ),
        ),
      ),
    );
  }


  Widget serviceList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 96.h,
            width: 96.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white, // optional: background color if image fails
              border: Border.all(
                color: AppColors.kPrimary1,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage(AppImagesPngs.hairImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          const TextView(
            text: 'Buy Hair',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }


  Widget promotionList() {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Container(
        height: 205.h,
        width: 348.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: AppColors.backgroundAsh,
          image: const DecorationImage(
            image: AssetImage(AppImagesPngs.image2),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }


  Widget optionCard(String title, IconData icon, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedRole = title;
        });

        context.push(AppRouteNames.newTrxScreen, extra: {
          "trxType" : selectedRole
        });
      },
      child: Container(
        width: 190.w,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.kPrimary1,
          borderRadius: BorderRadius.circular(12.r),
          // border: isSelected
          //     ? Border.all(color: AppColors.kPrimary1Dark, width: 2)
          //     : null,
          // boxShadow: [
          //   if (isSelected)
          //     BoxShadow(
          //       color: AppColors.kPrimary1Dark.withValues(alpha: 0.3),
          //       blurRadius: 10,
          //       offset: const Offset(0, 4),
          //     ),
          // ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.kPrimary1Dark,
              child: Icon(icon, color: Colors.white),
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16.spMin,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }

}