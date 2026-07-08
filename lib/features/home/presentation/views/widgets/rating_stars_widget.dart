import 'package:flutter/material.dart';
import '../../../../../core/themes/app_colors.dart';

class RatingStarsWidget extends StatelessWidget {
  const RatingStarsWidget({
    super.key,
    required this.rating,
    this.size = 16,
    this.showValue = true,
  });

  final double rating;
  final double size;
  final bool showValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          final starValue = index + 1;
          IconData icon;
          Color color;

          if (rating >= starValue) {
            icon = Icons.star_rounded;
            color = AppColors.starFilled;
          } else if (rating >= starValue - 0.5) {
            icon = Icons.star_half_rounded;
            color = AppColors.starFilled;
          } else {
            icon = Icons.star_rounded;
            color = AppColors.starEmpty;
          }

          return Padding(
            padding: const EdgeInsets.only(right: 1),
            child: Icon(icon, size: size, color: color),
          );
        }),
        if (showValue) ...[
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              color: AppColors.starFilled,
              fontSize: size * 0.75,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
