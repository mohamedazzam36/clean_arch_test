import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/themes/app_colors.dart';
import '../../../domain/entities/product_entity.dart';
import '../../manager/product_cubit/product_cubit.dart';
import 'add_edit_product_dialog.dart';
import 'custom_app_bar.dart';
import 'product_list_view.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  List<ProductEntity> productsList = [];

  void _onAddProduct() {
    AddEditProductDialog.show(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            CustomAppBar(onAddPressed: _onAddProduct),
            const SizedBox(height: 8),
            // Divider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(
                color: AppColors.accentPurple.withValues(alpha: 0.15),
                thickness: 1,
              ),
            ),
            const SizedBox(height: 4),
            // Product list
            Expanded(
              child: BlocConsumer<ProductCubit, ProductState>(
                listener: (context, state) {
                  if (state is GetProductsWithLimitAndSkipSuccess) {
                    productsList.addAll(state.products);
                  } else if (state is GetAllProductsSuccess) {
                    productsList = state.products;
                  } else if (state is UpdateProductSuccess) {
                    final index = productsList.indexWhere(
                      (product) => product.id == state.product.id,
                    );
                    if (index != -1) {
                      productsList[index] = state.product;
                    }
                  } else if (state is DeleteProductSuccess) {
                    final index = productsList.indexWhere(
                      (product) => product.id == state.product.id,
                    );
                    if (index != -1) {
                      productsList.removeAt(index);
                    }
                  } else if (state is AddProductSuccess) {
                    productsList.add(state.product);
                  }
                },
                builder: (context, state) {
                  if (state is ProductLoading && productsList.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.accentPurple,
                        strokeWidth: 3,
                      ),
                    );
                  } else if (state is ProductError && productsList.isEmpty) {
                    return _ErrorWidget(
                      error: state.error,
                      onRetry: () {
                        context.read<ProductCubit>().getAllProducts();
                      },
                    );
                  } else {
                    return ProductsListView(
                      products: productsList,
                      isLoadingMore: state is ProductLoadingMore,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  const _ErrorWidget({
    required this.error,
    required this.onRetry,
  });

  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.accentRed.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: AppColors.accentRed,
                size: 48,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Something went wrong',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textHint,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 20),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
