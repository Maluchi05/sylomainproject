import 'package:sylo/config/app_images.dart';

class OnBoardingItemModel {
  String title;
  String subTitle;
  String image;

  OnBoardingItemModel({
    required this.title,
    required this.subTitle,
    required this.image,
  });
}

List<OnBoardingItemModel> onboardingItemModel = [
  OnBoardingItemModel(
    title: "Built for Trust, Powered by Security.",
    image: AppImagesPngs.onboardingOne,
    subTitle:
        'With Sylo, no one gets paid until the job is done right.',
  ),
  OnBoardingItemModel(
    title: "Buyer Protection",
    image: AppImagesPngs.onboardingTwo,
    subTitle: 'Start using Sylo today and experience next-level buyer confidence.',
  ),
  OnBoardingItemModel(
    title: "Seller Protection",
    image: AppImagesPngs.onboardingThree,
    subTitle: 'As a seller, you deserve guaranteed payments. With Sylo',
  ),
  OnBoardingItemModel(
    title: "Fraud Protection",
    image: AppImagesPngs.onboardingFour,
    subTitle: 'We don’t just secure transactions — we help fight fraud.',
  ),
];
