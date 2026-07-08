import 'package:flutter/material.dart';
import '../../../../../core/themes/app_colors.dart';
import '../../../../../core/themes/app_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated icon container
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.accentPurple.withValues(alpha: 0.15),
                  AppColors.accentBlue.withValues(alpha: 0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                color: AppColors.accentPurple.withValues(alpha: 0.2),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 52,
              color: AppColors.accentPurple.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'No Products Yet',
            style: AppStyles.subHeading.copyWith(
              color: AppColors.textPrimary.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Tap the "Add" button to create\nyour first product',
              textAlign: TextAlign.center,
              style: AppStyles.body.copyWith(
                color: AppColors.textHint,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
