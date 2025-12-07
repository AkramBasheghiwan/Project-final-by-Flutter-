import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/profile/presentation/views/widgets/buid_info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart'; // For iOS styling

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor, // نفس الخلفية الرمادية الفاتحة
      appBar: AppBar(
        title: Text(
          AppStrings.profile,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // قسم صورة الملف الشخصي
            const SizedBox(height: 10),
            _buildProfileHeader(),
            const SizedBox(height: 30),

            // البطاقة الأولى: القائمة الرئيسية
            BuidInfoCard(
              children: [
                _buildNavigationTile(
                  title: AppStrings.myOrders,
                  icon: Icons.shopping_bag_rounded,
                  iconColor: Colors.orange,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildNavigationTile(
                  title: AppStrings.favorites,
                  icon: Icons.favorite_rounded,
                  iconColor: Colors.pink,
                  onTap: () {},
                ),
                _buildDivider(),
                _buildNavigationTile(
                  title: AppStrings.addresses,
                  icon: Icons.location_on_rounded,
                  iconColor: Colors.blue,
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 20),

            // البطاقة الثانية: تسجيل الخروج
            BuidInfoCard(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  leading: _buildIcon(Icons.logout_rounded, Colors.red),
                  title: const Text(
                    AppStrings.logout,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.red, // جعل النص أحمر للتمييز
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

  // --- Helper Widgets (نفس الأدوات المستخدمة سابقاً للحفاظ على التناسق) ---

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundColor:
                    Colors.grey, // يمكن استبدالها بصورة NetworkImage
                child: Icon(Icons.person, size: 70, color: Colors.white),
              ),
            ),
            // أيقونة تعديل صغيرة فوق الصورة
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.blueAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 20, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          AppStrings.userName,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          AppStrings.userEmail,
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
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
        color: Colors.grey,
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
