import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/view/components/page_headerc.dart';

import '../../../components/booking_card.dart';


class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBackgroundColor,
      appBar: PageHeaderc(
        title: TTexts.orderText,
        image: AppImagesSvgs.filter,
        // onTap: () {
        //   navigateGoRouterPush(context, AppRouteNames.customerSupportScreen);
        // },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0), // add padding if needed
          child: Column(
            children: [
              BookingCard(
                dateTime: "17 November 2025, 10:00",
                status: "Completed",
                serviceName: "Braids",
                bookings: 53,
                serviceId: "#945920", image: '',
                //imageAssetPath: "assets/images/order_image.png", // update path
              ),
              // Add more BookingCard widgets if needed
            ],
          ),
        ),
      ),
    );
  }
}
