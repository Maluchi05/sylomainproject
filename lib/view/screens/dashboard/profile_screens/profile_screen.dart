import 'package:go_router/go_router.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/utils/launcher.dart';
import 'package:sylo/view/components/user_profile_card.dart';
import 'package:sylo/view/widgets/profile_list.dart';

import '../../../../src/models.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool isLogOutLoading = false;

  @override
  void didChangeDependencies() {
    var profileProvider = ref.watch(profileViewModel);
    profileProvider.getAppVersion();
    profileProvider.loadData(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var profileProvider = ref.watch(profileViewModel);

    return Scaffold(
      body: SafeArea(
        child: XResponsiveWrap.mobile(
          onRefresh: () => profileProvider
              .loadData(context)
              .then((value) => profileProvider.getAppVersion()),
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 22.h),
                  const Text(
                    TTexts.profileText,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 40.h),
                  UserProfileCard( name: '${DummyData.firstName ?? ''} ${DummyData.lastName}', email: DummyData.emailAddress ?? '',),
                  SizedBox(height: 32.h),

                  // ✅ Fix: Replace Expanded with SizedBox + shrinkWrap
                  SizedBox(
                    height: 600.h, // Set a height that fits your layout
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        SizedBox(height: 12.h),
                        const QmDivider(),
                        SizedBox(height: 12.h),
                        ProfileList(
                          iconPath: AppImagesSvgs.boxIcon,
                          name: TTexts.securitySettings,
                          trailing: Icon(Icons.chevron_right, size: 24),
                          onTap: () {
                            context.push(AppRouteNames.kycSetUpScreen);
                          },
                        ),
                        // SizedBox(height: 12.h),
                        // const QmDivider(),
                        // SizedBox(height: 12.h),
                        // ProfileList(
                        //   iconPath: AppImagesSvgs.boxIcon,
                        //   name: TTexts.myWallet,
                        //   trailing: Icon(Icons.chevron_right, size: 24),
                        //   onTap: () {
                        //    context.push(AppRouteNames.walletScreen);
                        //   },
                        // ),
                        SizedBox(height: 12.h),
                        const QmDivider(),
                        SizedBox(height: 12.h),
                        ProfileList(
                          iconPath: AppImagesSvgs.boxIcon,
                          name: TTexts.privacyPolicy,
                             trailing: GestureDetector(
                           onTap: () { launchInURL(Uri.parse("https://paywithsylo.com/privacy"));
                                     },
                           child: Icon(Icons.chevron_right, size: 24),
                    ),
                        ),
                        SizedBox(height: 12.h),
                        const QmDivider(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 8,
              color: const Color(0xFFF4F4F4), // Upper separator
            ),
            //LogoutContainer(onTap: () {}),
            DefaultButtonMain(
              text: TTexts.updateChangeText,
              onPressed: () {
                profileProvider.updateUserProfile(context);
              },
            ),
            Container(
              height: 8,
              color: const Color(0xFFF4F4F4), // Upper separator
            ),
          ],
        ),
        
      ),
    );
  }

  Widget divider() {
    return const QmDivider();
  }
}
