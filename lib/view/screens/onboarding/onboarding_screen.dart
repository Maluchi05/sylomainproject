import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sylo/model/local/onboarding_items_model.dart';
import 'package:sylo/routing/app_routing.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final int numPages = onboardingItemModel.length;
  final PageController pageController = PageController(initialPage: 0);
  int currentPage = 0;

  List<Widget> buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < numPages; i++) {
      list.add(i == currentPage ? indicator(true) : indicator(false));
    }
    return list;
  }

  Widget indicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: EdgeInsets.only(right: 9.w),
      height: 7.h,
      width: isActive ? 27.w : 27.w,
      decoration: BoxDecoration(
        color: isActive ? AppColors.kPrimary1 : AppColors.kGrayContainer,
        borderRadius: BorderRadius.all(Radius.circular(9.r)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(right: 20.w, top: 28.h),
              child: currentPage != numPages - 1 ? skipButton() : Container(),
            ),
            Expanded(
              child: PageView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                controller: pageController,
                onPageChanged: (int page) {
                  setState(() {
                    currentPage = page;
                  });
                },
                itemCount: numPages,
                itemBuilder: (ctx, index) {
                  return SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 20.h,
                          ),
                          ImageView.asset(
                            onboardingItemModel[index].image.toString(),
                            height: 388.h,
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          TextItems(
                            index: index,
                          ),
                          SizedBox(
                            height: 48.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: buildPageIndicator(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    DefaultButtonMain(
                      text: TTexts.createAccount,
                      onPressed: () {
                        navigateGoRouterPush(
                            context, AppRouteNames.registrationScreen);
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    alreadyHaveAccount(),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  skipButton() {
    return Align(
        alignment: Alignment.topRight,
        child: InkWell(
          onTap: () {
             pageController.animateToPage(
              numPages - 1,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 7.h),
            child: TextView(
              text: TTexts.skip,
              fontSize: 16.spMin,
              fontWeight: FontWeight.w600,
              color: AppColors.kPrimary1,
            ),
          ),
        ));
  }

  alreadyHaveAccount() {
    return Center(
      child: RichText(
        text: TextSpan(
          text: '${TTexts.alreadyHaveAnAccountText} ',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16.spMin,
            fontFamily: TTexts.satoshiFont,
            fontWeight: FontWeight.w400,
          ),
          children: <TextSpan>[
            TextSpan(
                text: TTexts.login,
                style: TextStyle(
                  color: AppColors.kPrimary1,
                  fontSize: 16.spMin,
                  fontWeight: FontWeight.w600,
                  fontFamily: TTexts.satoshiFont,
                  decorationColor: AppColors.kPrimary1,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () =>
                      navigateGoRouterPush(context, AppRouteNames.loginScreen)),
          ],
        ),
      ),
    );
  }
}

class TextItems extends StatelessWidget {
  const TextItems({
    super.key,
    // required this.size,
    required this.index,
  });

  //final Size size;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        // width: 355.w,
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextView(
          text: onboardingItemModel[index].title,
          fontSize: 24.spMin,
          fontWeight: FontWeight.w600,
          maxLines: 3,
          textAlign: TextAlign.center,
        ),
        SizedBox(
          height: 12.h,
        ),
        TextView(
          text: onboardingItemModel[index].subTitle,
          fontSize: 16.spMin,
          fontWeight: FontWeight.w400,
          maxLines: 3,
          color: AppColors.kSubTextOnboarding,
          textAlign: TextAlign.center,
        ),
      ],
    ));
  }
}
