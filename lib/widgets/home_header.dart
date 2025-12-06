import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onCartTap;
  const HomeHeader({super.key, required this.onCartTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Profile Picture - Updated to use local asset
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child:
              // In HomeHeader and AccountScreen, use this for profile images:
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
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Gilgit, Pakistan',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      size: 18,
                      color: AppColors.textLight,
                    ),
                  ],
                ),
                const Text(
                  'Farman Ali',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Container(
              width: 45,
              height: 45,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: AppColors.accentBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: IconButton(
                  icon: const Icon(
                    Icons.shopping_bag_outlined,
                    color: AppColors.textDark,
                    size: 24,
                  ),
                  onPressed: onCartTap,
                ),
              ),
            ),
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: AppColors.accentBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: IconButton(
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppColors.textDark,
                    size: 24,
                  ),
                  onPressed: () {
                    print('Menu tapped');
                  },
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
