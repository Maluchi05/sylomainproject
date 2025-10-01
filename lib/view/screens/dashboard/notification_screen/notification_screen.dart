import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/config/app_colors.dart';
import 'package:sylo/model/response/notification_response.dart';
import 'package:sylo/view/widgets/empty_state_screen.dart';
import 'package:sylo/view_model/dashboard/dashboard_view_model.dart';
import 'package:sylo/view_model/notifications_view_model.dart';

import 'package:sylo/src/components.dart';

import 'package:sylo/src/utils.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {



  final ScrollController _scrollController = ScrollController();

  @override
  void didChangeDependencies() {
    var notificationProvider = ref.watch(notificationsViewModel);
    // notificationProvider.fetchDoctorCategories(context);

    Future.microtask((){
      notificationProvider.fetchNotifications();
    });
    _scrollController.addListener(() {
      if (_scrollController.position.atEdge) {
        if (_scrollController.position.pixels == 0) {
          // onAtTop?.call();
        }
        // Reach the bottom of the list
        else {
          if (notificationProvider.canLoadMoreNotifications) {
            notificationProvider.fetchMoreNotifications( );
          }
        }
      }
    });


    super.didChangeDependencies();
  }




  @override
  Widget build(BuildContext context) {

    var notificationProvider = ref.watch(notificationsViewModel);
    return Scaffold(
      backgroundColor: AppColors.kTransparent,
      appBar: AppBars.mainAppBar(context,
        backgroundColor: AppColors.kTransparent,
        arrowBackColor: null,  isVisible: false,
        text: "Notification", ),

      body: XResponsiveWrap.mobile(
         loading: notificationProvider.isFetchingNotifications,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          backgroundColor: AppColors.kTransparent,
          onRefresh: () {
            return notificationProvider.fetchNotifications();
          },
          children: [

            notificationProvider.notificationList.isEmpty ?  const EmptyStateScreen( stateType: EmptyStateType.notification) : Column(
              children: [

                SizedBox(
                  height: 15.h,
                ),
                ListView.builder( shrinkWrap: true,
                    itemCount: notificationProvider.notificationList.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      var model = notificationProvider.notificationList[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: NotificationCard(notificationData: model,),
                      );
                    }),

                notificationProvider.canLoadMoreNotifications  == true
                    ? Center(child: loaderOne)
                    : Container(
                  height:
                  notificationProvider.canLoadMoreNotifications ? 60.h : 0,
                ),

                SizedBox(
                  height: 10.h,
                ),

              ],
            )

          ]),
    );
  }
}

class NotificationCard extends ConsumerWidget {

  final NotificationData notificationData;

  const NotificationCard({super.key, required this.notificationData});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 290.w,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(20.r),
                      child: Icon(Icons.notifications_active, color: AppColors.kPrimary2,),
                    ),
                    Gap(16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            child: SizedBox(
                              width: 301.w,
                              child: TextView(
                                text: notificationData.message.toString(),
                                maxLines: 4,
                                fontSize: 14.spMin,
                                fontWeight: FontWeight.w500,
                              ),
                            ), onTap: (){
                              ref.read(notificationsViewModel).updateNotificationById(notifId: notificationData.id.toString(), status: 'read');
                          },
                          ),
                          SizedBox(height: 5.h),
                          Visibility( visible:  true,
                          ///notificationData.type == "BOOKING_REQUEST",
                            child: DefaultButtonMain(
                              width: 135.w,
                              height: 36.h,
                              borderRadius: 4.r,
                              text: "dwdwdwd",
                              borderColor: AppColors.kPrimary2,
                              color: AppColors.kWhite,
                              textColor: AppColors.kPrimary2,
                              onPressed: (){
                                ref.read(dashboardViewModel).setPageIndex(selectedPageIndex: 2);
                              },

                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              TextView(
                text: UtilFunctions.getANotificationTime(notificationData.createdAt.toString(),) ?? "...",
                fontSize: 12.spMin,
                fontWeight: FontWeight.w500,
                color: AppColors.kGrey,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Divider(
            // endIndent: 28.0.w,
            color: AppColors.kDarkDividerColor,
            height: 1.0.h,
          ),
        ],
      ),
    );
  }
}
