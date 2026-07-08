import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/themes/app_colors.dart';
import '../../../../../core/themes/app_styles.dart';
import '../../../domain/entities/product_entity.dart';
import '../../manager/product_cubit/product_cubit.dart';
import 'add_edit_product_dialog.dart';
import 'rating_stars_widget.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.index,
  });

  final ProductEntity product;
  final int index;

  void _onEdit(BuildContext context) {
    AddEditProductDialog.show(context, product: product);
  }

  void _onDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => _DeleteConfirmationDialog(
        productTitle: product.title,
        onConfirm: () {
          context.read<ProductCubit>().deleteProduct(product);
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.accentPurple.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onEdit(context),
          borderRadius: BorderRadius.circular(18),
          splashColor: AppColors.accentPurple.withValues(alpha: 0.1),
          highlightColor: AppColors.accentPurple.withValues(alpha: 0.05),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildPriceTag(),
                const SizedBox(width: 14),
                Expanded(child: _buildDetails()),
                _buildActions(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriceTag() {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentGreen.withValues(alpha: 0.15),
            AppColors.accentBlue.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.accentGreen.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.attach_money_rounded,
            color: AppColors.accentGreen,
            size: 18,
          ),
          const SizedBox(height: 2),
          Text(
            product.price.toStringAsFixed(
              product.price.truncateToDouble() == product.price ? 0 : 2,
            ),
            style: const TextStyle(
              color: AppColors.accentGreen,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.title,
          style: AppStyles.cardTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          product.description,
          style: AppStyles.caption.copyWith(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        RatingStarsWidget(rating: product.rating, size: 14),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      children: [
        _ActionIcon(
          icon: Icons.edit_rounded,
          color: AppColors.accentBlue,
          onTap: () => _onEdit(context),
          tooltip: 'Edit',
        ),
        const SizedBox(height: 8),
        _ActionIcon(
          icon: Icons.delete_rounded,
          color: AppColors.accentRed,
          onTap: () => _onDelete(context),
          tooltip: 'Delete',
        ),
      ],
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.color,
    required this.onTap,
    required this.tooltip,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
      ),
    );
  }
}

class _DeleteConfirmationDialog extends StatelessWidget {
  const _DeleteConfirmationDialog({
    required this.productTitle,
    required this.onConfirm,
  });

  final String productTitle;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.accentRed.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.accentRed.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.delete_forever_rounded,
                color: AppColors.accentRed,
                size: 32,
              ),
            ),
            const SizedBox(height: 18),
            const Text('Delete Product?', style: AppStyles.subHeading),
            const SizedBox(height: 8),
            Text(
              'Are you sure you want to delete\n"$productTitle"?',
              textAlign: TextAlign.center,
              style: AppStyles.body.copyWith(color: AppColors.textHint),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: AppColors.textHint.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: AppStyles.buttonText.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentRed,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Delete',
                      style: AppStyles.buttonText.copyWith(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
