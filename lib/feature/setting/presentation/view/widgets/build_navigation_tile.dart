import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';
import 'build_icon.dart';

class BuildNavigationTile extends StatelessWidget {
  const BuildNavigationTile({
    super.key,
    required this.onTap,
    required this.title,
    required this.icon,
    required this.iconColor,
    this.subtitle,
  });

  final VoidCallback onTap;
  final String title;
  final IconData icon;
  final Color iconColor;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: BuildIcon(icon: icon, iconColor: iconColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle != null
          ? Text(subtitle!, style: const TextStyle(color: AppColors.greyColor))
          : null,
      trailing: const Icon(
        Icons.arrow_forward_ios, // iOS style arrow
        size: 18,
        color: AppColors.greyColor,
      ),
    );
  }
}
