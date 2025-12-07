import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/profile/presentation/views/widgets/buid_info_card.dart';
import 'package:e_commerce_app/feature/profile/presentation/views/widgets/build_profile_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart'; // For iOS styling

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        title: Text(
          AppStrings.profile,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.blackColor,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const BuildProfileHeader(),
            const SizedBox(height: 30),

            BuidInfoCard(
              children: [
                _buildNavigationTile(
                  title: AppStrings.myOrders,
                  icon: Icons.shopping_bag_rounded,
                  iconColor: AppColors.orangeColor,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildNavigationTile(
                  title: AppStrings.favorites,
                  icon: Icons.favorite_rounded,
                  iconColor: AppColors.pinkColor,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildNavigationTile(
                  title: AppStrings.addresses,
                  icon: Icons.location_on_rounded,
                  iconColor: AppColors.blueColor,
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 20),

            BuidInfoCard(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  leading: _buildIcon(
                    Icons.logout_rounded,
                    AppColors.primaryColor,
                  ),
                  title: const Text(
                    AppStrings.logout,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationTile({
    required String title,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: _buildIcon(icon, iconColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(
        CupertinoIcons.chevron_forward,
        size: 18,
        color: AppColors.greyColor,
      ),
    );
  }

  Widget _buildIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 0.5, indent: 64);
  }
}
