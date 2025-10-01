
import 'package:flutter/material.dart';
import 'package:sylo/utils/enums.dart';
import 'package:sylo/view/components/custom_text.dart';

import '../../src/config.dart';

class EmptyStateScreen extends StatelessWidget {

  final VoidCallback? onPressed;
  final EmptyStateType stateType;

  const EmptyStateScreen({super.key, this.onPressed, required this.stateType});


  @override
  Widget build(BuildContext context) {
    return Container(height: 700, width: 400.w,color: Colors.transparent,
      child: Scaffold(
        backgroundColor: AppColors.kTransparent,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ImageView.asset(
              //   AppImagesPngs.noConsultation,
              //   height: 100.h,
              //   width: 100.w,
              // ),
              // SizedBox(
              //   height: 40.h,
              // ),
              // TextView(
              //   text: stateType == EmptyStateType.transactions ? TTexts.noAppointmentText :
              //   stateType ==  EmptyStateType.doctorList ? TTexts.noDoctors : TTexts.noConsultationYetText,
              //   fontSize: 20.spMin,
              //   fontWeight: FontWeight.w900,
              // ),
              // SizedBox(
              //   height: 12.h,
              // ),
              TextView(
                text: "No ${stateType.name}",
                maxLines: 3,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 45.h,),
            ////  DefaultButtonMain(text: TTexts.bookNow, onPressed: onPressed,)
            ],
          ),
        ),
      ),
    );
  }
}
