import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../data/model/categories_image_model.dart';

class BuildCategories extends StatelessWidget {
  final int itemIndex;
  final GestureTapCallback? onTap;
  const BuildCategories({
    super.key,
    required this.onTap,
    required this.itemIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.1,
          width: MediaQuery.of(context).size.width * 0.2,
          decoration: BoxDecoration(
            color: AppColors.blackColor,
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(categoriesImageList[itemIndex].image),
            ),
          ),
        ),
      ),
    );
  }
}
