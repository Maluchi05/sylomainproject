import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/view/components/product_grid.dart';

class SavedItems extends ConsumerStatefulWidget {
  const SavedItems({super.key});

  @override
  ConsumerState<SavedItems> createState() => _SavedItemsState();
}

class _SavedItemsState extends ConsumerState<SavedItems> {
  // ✅ Use ProductModel, not SavedProducts
  final List<ProductModel> savedProducts = [
    ProductModel(
      imagePath: AppImagesPngs.hairn,
      name: TTexts.curlyHair,
      rating: TTexts.curlyHairR,
      price: TTexts.curlyHairPrice,
    ),
    ProductModel(
      imagePath: AppImagesPngs.hairnn,
      name: TTexts.curlyHair,
      rating: TTexts.curlyHairR,
      price: TTexts.curlyHairPrice,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final profileProvider = ref.watch(profileViewModel);

    return Scaffold(
      appBar: AppBars.mainAppBar(
        context,
        backgroundColor: AppColors.kScaffoldBackgroundColor,
        arrowBackColor: AppColors.kBlack4,
        text: TTexts.saveditemText,
        textSize: 28,
        bottomVisible: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(8),
          child: Container(height: 8, color: const Color(0xFFF4F4F4)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (profileProvider.showUploadIndicator)
                const LinearProgressIndicator(
                  color: AppColors.kPrimary1,
                  backgroundColor: AppColors.kNeutralTextGrey,
                ),
              const SizedBox(height: 24),

              // ✅ Display Product Grid
              ProductGrid(products: savedProducts),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
