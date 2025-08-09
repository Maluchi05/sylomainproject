
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/screens.dart';
import 'package:sylo/utils/alerts.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';


class DashBoardScreen extends ConsumerStatefulWidget {
  final int currentIndex;
  const DashBoardScreen({super.key, required this.currentIndex});

  @override
  ConsumerState<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends ConsumerState<DashBoardScreen> {

  List<Widget> dashboardPages = [
    const HomeScreen(),
    const TransactionHistoryScreen(status: "All"),
    const WalletScreen(),
    const ProfileScreen(),
  ];

  // @override
  // void didChangeDependencies() async {
  //   Future.microtask(() async {
  //     await ref.read(dashboardViewModel).setPageIndex(selectedPageIndex: widget.currentIndex ?? 0);
  //   });
  //   super.didChangeDependencies();
  // }


  @override
  void initState() {
    Future.microtask(() async {
      await ref.read(dashboardViewModel).setPageIndex(selectedPageIndex: widget.currentIndex ?? 0);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var dashProvider = ref.watch(dashboardViewModel);
    var themeMode = ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);

    return PopScope(
      onPopInvokedWithResult: (didPop, val) async {
        return await displayExitDialog(
          context,
          theme: theme,
          themeMode: themeMode,
        );
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: dashboardPages[dashProvider.currentIndex],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16.r),
              topLeft: Radius.circular(16.r),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              type: BottomNavigationBarType.fixed,
              currentIndex: dashProvider.currentIndex,
              onTap: (index) {
                dashProvider.setPageIndex(selectedPageIndex: index);
              },
              showUnselectedLabels: true,
              selectedItemColor: AppColors.kPrimary1,
              unselectedItemColor: AppColors.kSubText600,
              selectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                fontWeight: FontWeight.w400,
              ),
              items: [
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 0
                        ? AppImagesPngs.homeIconSelectedPng
                        : AppImagesPngs.homeIconPng,
                    fallback: Icons.home,
                  ),
                  label: TTexts.homeText,
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 1
                        ? AppImagesPngs.walletIconSelectedPng
                        : AppImagesPngs.walletIconPng,
                    fallback: Icons.account_balance_wallet,
                  ),
                  label: "Transactions",
                ),
                // BottomNavigationBarItem(
                //   icon: _buildIcon(
                //     dashProvider.currentIndex == 2
                //         ? AppImagesPngs.rewardIconSelected
                //         : AppImagesPngs.rewardIcon,
                //     fallback: Icons.card_giftcard,
                //   ),
                //   label: "Create",
                // ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 3
                        ? AppImagesPngs.cardIconSelectedPng
                        : AppImagesPngs.cardIconPng,
                    fallback: Icons.credit_card,
                  ),
                  label: "History",
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 4
                        ? AppImagesPngs.historySelectedIconPng
                        : AppImagesPngs.historyIconPng,
                    fallback: Icons.person,
                  ),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),


        // CurvedNavigationBar(
        //   index: dashProvider.currentIndex,
        //   height: 60.h,
        //   backgroundColor: Colors.transparent, // So you see the page beneath
        //   color: Colors.white,
        //   buttonBackgroundColor: AppColors.kPrimary1,
        //   animationCurve: Curves.easeInOut,
        //   animationDuration: const Duration(milliseconds: 300),
        //   onTap: (index) {
        //     dashProvider.setPageIndex(selectedPageIndex: index);
        //   },
        //   items: [
        //     _buildNavIcon(
        //       dashProvider.currentIndex == 0
        //           ? AppImagesPngs.homeIconSelectedPng
        //           : AppImagesPngs.homeIconPng,
        //       fallback: Icons.home,
        //     ),
        //     _buildNavIcon(
        //       dashProvider.currentIndex == 1
        //           ? AppImagesPngs.rewardIconSelected
        //           : AppImagesPngs.rewardIcon,
        //       fallback: Icons.card_giftcard,
        //     ),
        //
        //     _buildNavIcon(
        //       dashProvider.currentIndex == 2
        //           ? AppImagesPngs.walletIconSelectedPng
        //           : AppImagesPngs.walletIconPng,
        //       fallback: Icons.account_balance_wallet,
        //     ),
        //
        //     _buildNavIcon(
        //       dashProvider.currentIndex == 3
        //           ? AppImagesPngs.historySelectedIconPng
        //           : AppImagesPngs.historyIconPng,
        //       fallback: Icons.person,
        //     ),
        //     // _buildNavIcon(
        //     //   dashProvider.currentIndex == 3
        //     //       ? AppImagesPngs.cardIconSelectedPng
        //     //       : AppImagesPngs.cardIconPng,
        //     //   fallback: Icons.credit_card,
        //     // ),
        //
        //   ],
        // ),

      ),
    );
  }

  Widget _buildNavIcon(String assetPath, {required IconData fallback}) {
    return Image.asset(
      assetPath,
      width: 28.w,
      height: 28.h,
      errorBuilder: (context, error, stackTrace) {
        return Icon(fallback, size: 28.w);
      },
    );
  }


  Widget _buildIcon(String assetPath, {required IconData fallback}) {
    return Image.asset(
      assetPath,
      width: 24.w,
      height: 24.h,
      errorBuilder: (context, error, stackTrace) {
        return Icon(fallback, size: 24.w);
      },
    );
  }
}












/*
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/screens.dart';
import 'package:sylo/utils/alerts.dart';

class DashBoardScreen extends ConsumerStatefulWidget {
  final int? currentIndex;
  const DashBoardScreen({super.key, this.currentIndex});

  @override
  ConsumerState<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends ConsumerState<DashBoardScreen> {
  List<Widget> dashboardPages = [
    const HomeScreen(),
    const BookingsScreen(),
    const BookingsScreen(),
    const TransactionHistoryScreen(status: "All"),
    const ProfileScreen(),
  ];

  @override
  void didChangeDependencies() async {
    Future.microtask(() async {
      await ref
          .read(dashboardViewModel)
          .setPageIndex(selectedPageIndex: widget.currentIndex ?? 0);
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var dashProvider = ref.watch(dashboardViewModel);
    var themeMode = ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);

    return PopScope(
      onPopInvokedWithResult: (didPop, val) async {
        return await displayExitDialog(
          context,
          theme: theme,
          themeMode: themeMode,
        );
      },
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: dashboardPages[dashProvider.currentIndex],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(16.r),
              topLeft: Radius.circular(16.r),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              type: BottomNavigationBarType.fixed,
              currentIndex: dashProvider.currentIndex,
              onTap: (index) {
                dashProvider.setPageIndex(selectedPageIndex: index);
              },
              showUnselectedLabels: true,
              selectedItemColor: AppColors.kPrimary1,
              unselectedItemColor: AppColors.kSubText600,
              selectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                fontWeight: FontWeight.w400,
              ),
              items: [
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 0
                        ? AppImagesPngs.homeIconSelectedPng
                        : AppImagesPngs.homeIconPng,
                    fallback: Icons.home,
                  ),
                  label: TTexts.homeText,
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 1
                        ? AppImagesPngs.walletIconSelectedPng
                        : AppImagesPngs.walletIconPng,
                    fallback: Icons.account_balance_wallet,
                  ),
                  label: "Join",
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 2
                        ? AppImagesPngs.rewardIconSelected
                        : AppImagesPngs.rewardIcon,
                    fallback: Icons.card_giftcard,
                  ),
                  label: "Create",
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 3
                        ? AppImagesPngs.cardIconSelectedPng
                        : AppImagesPngs.cardIconPng,
                    fallback: Icons.credit_card,
                  ),
                  label: "History",
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                    dashProvider.currentIndex == 4
                        ? AppImagesPngs.historySelectedIconPng
                        : AppImagesPngs.historyIconPng,
                    fallback: Icons.person,
                  ),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(String assetPath, {required IconData fallback}) {
    return Image.asset(
      assetPath,
      width: 24.w,
      height: 24.h,
      errorBuilder: (context, error, stackTrace) {
        return Icon(fallback, size: 24.w);
      },
    );
  }
}
*/












/*
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:sylo/src/screens.dart';
import 'package:sylo/utils/alerts.dart';


class DashBoardScreen extends ConsumerStatefulWidget {
  final int? currentIndex;
  const DashBoardScreen({super.key, this.currentIndex});

  @override
  ConsumerState<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends ConsumerState<DashBoardScreen> {


  @override
  void didChangeDependencies() async {
    Future.microtask(() async {

      await ref
          .read(dashboardViewModel)
          .setPageIndex(selectedPageIndex: widget.currentIndex ?? 0);
    });


    super.didChangeDependencies();
  }

  List<Widget> dashboardPages = [
    const HomeScreen(),
    const BookingsScreen(),
    const BookingsScreen(),
    const TransactionHistoryScreen(status: "All"),
    const  ProfileScreen(),
  ];



  @override
  Widget build(BuildContext context) {
    var dashProvider = ref.watch(dashboardViewModel);
    var themeMode = ref.watch(themeViewModel).themeMode;
    var theme = Theme.of(context);
    return PopScope(
      onPopInvokedWithResult:  (didPop, val) async {
        return await displayExitDialog(
          context,
          theme: theme,
          themeMode: themeMode,
        );
      },
      child: Scaffold(
        // appBar: AppBar(
        //   backgroundColor: theme.scaffoldBackgroundColor,
        //   automaticallyImplyLeading: false,
        //   title: TextView(
        //     text: int.parse(profileProvider.profileData!.role.toString()) > 1
        //         ? dashProvider.getTitle().toString()
        //         : dashProvider.getGuestTitle().toString(),
        //     textStyle: theme.textTheme.titleLarge!.copyWith(
        //       fontSize: 20.spMin,
        //     ),
        //   ),
        //   centerTitle: false,
        //   leadingWidth: 50,
        //   leading: dashProvider.currentIndex == 0 &&
        //           int.parse(profileProvider.profileData!.role.toString()) > 1
        //       ? Center(
        //           child: ProfileImage(
        //           imageType: ProfileImageType.user,
        //           imageUrl:
        //               profileProvider.profileData?.profileImage ?? 'ded',
        //           width: 40.w,
        //           height: 40.h,
        //         ))
        //       : null,
        // ),
        // body: getDashboardPages()[dashProvider.currentIndex],
        body: dashboardPages[dashProvider.currentIndex],

        backgroundColor: theme.scaffoldBackgroundColor,
        bottomNavigationBar: Container(
          // height: 64.h,
          // padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(16.r),
                topLeft: Radius.circular(16.r)),
            // boxShadow: [
            //   BoxShadow(color: Colors.black38, spreadRadius: 0, blurRadius: 10),
            // ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child: BottomNavigationBar(
              showUnselectedLabels: true,
              useLegacyColorScheme: false,
              backgroundColor: Colors.white,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.kPrimary1,
              unselectedItemColor: AppColors.kSubText600,
              selectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: TTexts.satoshiFont,
                fontSize: 14.spMin,
                color: AppColors.kSubText600,
                fontWeight: FontWeight.w400,
              ),
              items: [
                BottomNavigationBarItem(
                    icon: ImageView.asset(
                      dashProvider.currentIndex == 0
                          ? AppImagesPngs.homeIconSelectedPng
                          : AppImagesPngs.homeIconPng,
                      width: 24.w,
                      height: 24.h,
                    ),
                    label: TTexts.homeText),
                BottomNavigationBarItem(
                    icon: ImageView.asset(
                      dashProvider.currentIndex == 1
                          ? AppImagesPngs.walletIconSelectedPng
                          : AppImagesPngs.walletIconPng,
                      width: 24.w,
                      height: 24.h,
                    ),
                    label: "Join"),
                BottomNavigationBarItem(
                    icon: ImageView.asset(
                      dashProvider.currentIndex == 2
                          ? AppImagesPngs.rewardIconSelected
                          : AppImagesPngs.rewardIcon,
                      width: 24.w,
                      height: 24.h,
                    ),
                    label: "Create"),
                BottomNavigationBarItem(
                    icon: ImageView.asset(
                      dashProvider.currentIndex == 3
                          ? AppImagesPngs.cardIconSelectedPng
                          : AppImagesPngs.cardIconPng,
                      width: 24.w,
                      height: 24.h,
                    ),
                    label: "History"),
                BottomNavigationBarItem(
                    icon: ImageView.asset(
                      dashProvider.currentIndex == 4
                          ? AppImagesPngs.historySelectedIconPng
                          : AppImagesPngs.historyIconPng,
                      width: 24.w,
                      height: 24.h,
                    ),
                    label: "Profile"),
              ],
              onTap: (index) {
                // dashProvider.getDeviceLocation();
                dashProvider.setPageIndex(selectedPageIndex: index);
              },
              currentIndex: dashProvider.currentIndex,
            ),
          ),
        ),
      ),
    );
  }
}
// }


 */