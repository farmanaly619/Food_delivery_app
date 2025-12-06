import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'My Account',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.accentBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.textDark,
                size: 20,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Picture - Updated to use local asset
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 3),
              ),
              child: // In HomeHeader and AccountScreen, use this for profile images:
                  ClipOval(
                child: Image.asset(
                  'assets/download.jpg',
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) => Container(
                        color: AppColors.primary,
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                  // NO loadingBuilder here for Image.asset
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Farman Ali',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const Text(
              'farman.ali@example.com',
              style: TextStyle(fontSize: 16, color: AppColors.textLight),
            ),
            const SizedBox(height: 30),
            _buildOptionTile(
              context,
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () => print('Edit Profile tapped'),
            ),
            _buildOptionTile(
              context,
              icon: Icons.location_on_outlined,
              title: 'Delivery Addresses',
              onTap: () => print('Delivery Addresses tapped'),
            ),
            _buildOptionTile(
              context,
              icon: Icons.payment_outlined,
              title: 'Payment Methods',
              onTap: () => print('Payment Methods tapped'),
            ),
            _buildOptionTile(
              context,
              icon: Icons.notifications_none,
              title: 'Notifications',
              onTap: () => print('Notifications tapped'),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Support',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textLight,
                ),
              ),
            ),
            const SizedBox(height: 10),
            _buildOptionTile(
              context,
              icon: Icons.help_outline,
              title: 'Help Center',
              onTap: () => print('Help Center tapped'),
            ),
            _buildOptionTile(
              context,
              icon: Icons.info_outline,
              title: 'About App',
              onTap: () => print('About App tapped'),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  print('User logged out');
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/onboarding',
                    (Route<dynamic> route) => false,
                  );
                },
                icon: const Icon(Icons.logout, color: AppColors.background),
                label: const Text(
                  'Log Out',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.background,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppColors.accentBackground,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textLight,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
