import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18), // Very dark BG
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'المزيد',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // User Profile Section
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E2824),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF33D176),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.mosque,
                      size: 40,
                      color: Color(0xFF33D176),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'مرحباً بك، عبدالله',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'المتابع لورد القرآن اليومي',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // General Settings
            _buildSectionHeader('الإعدادات العامة'),
            _buildListTile(
              context,
              icon: Icons.settings,
              title: 'الإعدادات',
              onTap: () {},
            ),
            _buildListTile(
              context,
              icon: Icons.translate,
              title: 'اللغة',
              subtitle: 'العربية',
              onTap: () {},
            ),
            _buildListTile(
              context,
              icon: Icons.dark_mode,
              title: 'الوضع الليلي',
              trailing: Switch(
                value: true, // Mock value
                onChanged: (val) {},
                activeColor: const Color(0xFF33D176),
                activeTrackColor: const Color(0xFF1E2824),
              ),
              onTap: () {},
            ),

            const SizedBox(height: 10),
            // App Support
            _buildSectionHeader('دعم التطبيق'),
            _buildListTile(
              context,
              icon: Icons.share,
              title: 'مشاركة التطبيق',
              onTap: () {},
            ),
            _buildListTile(
              context,
              icon: Icons.star,
              title: 'قيم التطبيق',
              onTap: () {},
            ),

            const SizedBox(height: 10),
            // About Us
            _buildSectionHeader('معلومات عنا'),
            _buildListTile(
              context,
              icon: Icons.info_outline,
              title: 'من نحن',
              onTap: () {},
            ),
            _buildListTile(
              context,
              icon: Icons.email,
              title: 'تواصل معنا',
              onTap: () {},
            ),
            _buildListTile(
              context,
              icon: Icons.privacy_tip,
              title: 'سياسة الخصوصية',
              onTap: () {},
            ),

            const SizedBox(height: 30),
            // Footer (Social Icons)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.code), // Mock for Github
                const SizedBox(width: 15),
                _buildSocialIcon(Icons.camera_alt), // Mock for Instagram
                const SizedBox(width: 15),
                _buildSocialIcon(Icons.close), // Mock for X
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'مُفْلِحُونَ',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const Text(
              'الإصدار 1.0.1',
              style: TextStyle(color: Colors.grey, fontSize: 10),
            ),
            const Text(
              'جميع الحقوق محفوظة © 2026',
              style: TextStyle(color: Colors.grey, fontSize: 10),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF33D176),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      onTap: onTap,
      title: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
      subtitle: subtitle != null
          ? Align(
              alignment: Alignment.centerRight,
              child: Text(
                subtitle,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            )
          : null,
      trailing: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2824),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF33D176), size: 20),
      ),
      leading:
          trailing ??
          const Icon(Icons.arrow_back_ios, color: Colors.grey, size: 14),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Icon(icon, color: Colors.grey, size: 20);
  }
}
