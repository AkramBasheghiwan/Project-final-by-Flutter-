import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/setting/presentation/view/widgets/build_navigation_tile.dart';
import 'package:e_commerce_app/feature/setting/presentation/view/widgets/build_settings_card.dart';
import 'package:e_commerce_app/feature/setting/presentation/view/widgets/build_switch_title.dart';
import 'package:e_commerce_app/feature/setting/presentation/view/widgets/bulid_section_header.dart';
import 'package:flutter/material.dart';

class SettingViewBody extends StatelessWidget {
  const SettingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor, // Light grey background
      appBar: AppBar(
        title: const Text(
          AppStrings.settings,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BuildSectionHeader(title: AppStrings.generalSection),
          const SizedBox(height: 8),
          BuildSettingsCard(
            children: [
              BuildSwitchTitle(
                title: AppStrings.darkMode,
                icon: Icons.dark_mode,
                iconColor: AppColors.purpleColor2,
                value: false,
                onChanged: (val) {},
              ),
              _buildDivider(),
              BuildSwitchTitle(
                title: AppStrings.notifications,
                icon: Icons.notifications,
                iconColor: AppColors.purpleColor2,
                value: true,
                onChanged: (val) {},
              ),
              _buildDivider(),
              BuildNavigationTile(
                title: AppStrings.language,
                subtitle: AppStrings.languageSubtitle,
                icon: Icons.language,
                iconColor: AppColors.orangeColor,
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 24),

          BuildSectionHeader(title: AppStrings.supportSection),

          const SizedBox(height: 8),

          BuildSettingsCard(
            children: [
              BuildNavigationTile(
                title: AppStrings.privacySecurity,
                icon: Icons.lock,
                iconColor: AppColors.greenColor,
                onTap: () {},
              ),
              _buildDivider(),
              BuildNavigationTile(
                title: AppStrings.helpSupport,
                icon: Icons.help,
                iconColor: Colors.teal,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 0.5, indent: 60);
  }
}
