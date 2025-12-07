import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class BuildSectionHeader extends StatelessWidget {
  const BuildSectionHeader({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.greyColor,
        ),
      ),
    );
  }
}
