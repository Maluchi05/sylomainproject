import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/view/screens/dashboard/transaction_screen/transaction_details_screen.dart';


class CreateTransactionScreen extends StatefulWidget {
  const CreateTransactionScreen({Key? key}) : super(key: key);

  @override
  State<CreateTransactionScreen> createState() => _CreateTransactionScreenState();
}

class _CreateTransactionScreenState extends State<CreateTransactionScreen> {
  String selectedRole = 'Seller';

  @override
  Widget build(BuildContext context) {
   // ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      backgroundColor: AppColors.kWhite,//const Color(0xFF0C1B2A),
      /*appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),//const Color(0xFF0C1B2A),
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: CircleAvatar(
            backgroundColor: AppColors.kPrimary1,
            child: Icon(Icons.menu, color: Colors.black),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications, color: AppColors.kPrimary1, size: 35),
                onPressed: () {},
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '9',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundColor: Colors.yellow[800],
              child: Container(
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
              )
            ),
          ),
        ],
      ),

       */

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
          text: "Create Transactions"),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),

            //I'm commenting sections from the website but im not sure you'll like them here


            /*Text(
              "Create Transaction",
              style: GoogleFonts.poppins(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFD1A845),
              ),
            ),

             */
            SizedBox(height: 20.h),
            /*
            Row(

              children: [
                stepIndicator(isActive: true, number: 1),
                Expanded(
                  child: Row(
                    children: [
                      Container(height: 4.h, color: AppColors.kPrimary1),
                      Container(height: 4.h, color: Color(0xFF1F2A38)),
                    ],
                  ),
                ),
                stepIndicator(isActive: false, number: 2),
              ],
            ),

             */


            SizedBox(height: 30.h),

            Center(
              child: TextView(
                  text: 'Im a',
                color: AppColors.kBackgroundDark,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 20.h),
            optionCard('Buyer', Icons.shopping_cart, selectedRole == 'Buyer'),
            SizedBox(height: 15.h),
            optionCard('Seller', Icons.store, selectedRole == 'Seller'),
            const Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kPrimary1,
                  padding:
                  EdgeInsets.symmetric(horizontal: 60.w, vertical: 14.h),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TransactionDetailsPage2(),
                    ),
                  );
                },
                child: Text(
                  'Next',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 25.h),
          ],
        ),
      ),
    );
  }
/*
  Widget stepIndicator({required bool isActive, required int number}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFD1A845) : const Color(0xFF1F2A38),
        shape: BoxShape.circle,
      ),
      child: Text(
        '$number',
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

 */

  Widget optionCard(String title, IconData icon, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedRole = title;
        });
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.kPrimary2,
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected
              ? Border.all(color: AppColors.kPrimary1, width: 2)
              : null,
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColors.kPrimary1.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor:
              isSelected ? AppColors.kPrimary1 : AppColors.kPrimary2,
              child: Icon(icon, color: Colors.white),
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}






















/*
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/config/app_images.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/utils.dart';
import 'package:sylo/view_model/dashboard/trx_view_model.dart';


class CreateTransactionScreen extends ConsumerStatefulWidget {
  const CreateTransactionScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CreateTransactionScreen> createState() => _CreateTransactionScreenState();
}

class _CreateTransactionScreenState extends ConsumerState<CreateTransactionScreen> {
  String selectedRole = 'Seller';

  @override
  Widget build(BuildContext context) {
    var trxProvider = ref.watch(trxViewModel);

   // ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),//const Color(0xFF0C1B2A),
      /*appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),//const Color(0xFF0C1B2A),
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: CircleAvatar(
            backgroundColor: AppColors.kPrimary1,
            child: Icon(Icons.menu, color: Colors.black),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications, color: AppColors.kPrimary1, size: 35),
                onPressed: () {},
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '9',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              backgroundColor: Colors.yellow[800],
              child: Container(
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
              )
            ),
          ),
        ],
      ),

       */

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
          text: "Create Transactions"),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),

            //I'm commenting sections from the website but im not sure you'll like them here


            /*Text(
              "Create Transaction",
              style: GoogleFonts.poppins(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFD1A845),
              ),
            ),

             */
            SizedBox(height: 20.h),
            /*
            Row(

              children: [
                stepIndicator(isActive: true, number: 1),
                Expanded(
                  child: Row(
                    children: [
                      Container(height: 4.h, color: AppColors.kPrimary1),
                      Container(height: 4.h, color: Color(0xFF1F2A38)),
                    ],
                  ),
                ),
                stepIndicator(isActive: false, number: 2),
              ],
            ),

             */


            SizedBox(height: 30.h),
            Center(
              child: Text(
                "I'm a",
                style: GoogleFonts.poppins(
                  color: AppColors.kBackgroundDark,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            optionCard('Buyer', Icons.shopping_cart, selectedRole == 'Buyer'),
            SizedBox(height: 15.h),
            optionCard('Seller', Icons.store, selectedRole == 'Seller'),
            const Spacer(),
            Center(
              child: DefaultButtonMain(
                width: double.infinity,
                buttonState: trxProvider.isCreatingTransaction
                    ? ButtonState.loading
                    : ButtonState.idle,
                onPressed: () {
                  // Example: Validate and proceed
                  // If you have a form:
                  // if (trxFormKey.currentState!.validate()) {
                  //   trxProvider.createTransaction(context, selectedRole);
                  // }

                  // If no form:
                  trxProvider.createTransaction(context, selectedRole);
                },
                text: "Next",
                textColor: AppColors.kWhite,
                borderRadius: 30.r,
                color: AppColors.kPrimary1,
                height: 48.h,
              ),
            ),

            SizedBox(height: 25.h),
          ],
        ),
      ),
    );
  }
/*
  Widget stepIndicator({required bool isActive, required int number}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFD1A845) : const Color(0xFF1F2A38),
        shape: BoxShape.circle,
      ),
      child: Text(
        '$number',
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

 */

  Widget optionCard(String title, IconData icon, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedRole = title;
        });
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: AppColors.kPrimary2,
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected
              ? Border.all(color: AppColors.kPrimary1, width: 2)
              : null,
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: AppColors.kPrimary1.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor:
              isSelected ? AppColors.kPrimary1 : AppColors.kPrimary2,
              child: Icon(icon, color: Colors.white),
            ),
            SizedBox(height: 10.h),
            Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}

 */