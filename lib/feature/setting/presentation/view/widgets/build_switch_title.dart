import 'package:e_commerce_app/feature/setting/presentation/view/widgets/build_icon.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class BuildSwitchTitle extends StatelessWidget {
  const BuildSwitchTitle({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final bool value;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        secondary: BuildIcon(icon: icon, iconColor: iconColor),
        value: value,
        activeColor: AppColors.blueAccentColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        onChanged: onChanged,
      ),
    );
  }
}
