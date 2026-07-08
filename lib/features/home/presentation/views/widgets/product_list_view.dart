import 'package:clean_arch_test/features/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../domain/entities/product_entity.dart';
import 'empty_state_widget.dart';
import 'product_card.dart';

class ProductsListView extends HookWidget {
  const ProductsListView({
    super.key,
    required this.products,
    required this.isLoadingMore,
  });

  final List<ProductEntity> products;
  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const EmptyStateWidget();
    }
    final scrollController = useScrollController();
    final isDebouncing = useRef(false);

    void listener() {
      final currentPosition = scrollController.position.pixels;
      final maxPosition = scrollController.position.maxScrollExtent;
      final isNearEdge = currentPosition >= maxPosition * 0.9;

      if (isNearEdge && !isLoadingMore && !isDebouncing.value) {
        isDebouncing.value = true;
        debugPrint("call fetchProducts()");
        context.read<ProductCubit>().getProductsWithLimitAndSkip(
          skip: products.length,
        );
        Future.delayed(const Duration(milliseconds: 1000), () {
          isDebouncing.value = false;
        });
      }
    }

    useEffect(() {
      scrollController.addListener(listener);
      return () => scrollController.removeListener(listener);
    }, [products.length]);

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.only(top: 8, bottom: 100),
            physics: const BouncingScrollPhysics(),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(product: product, index: index);
            },
          ),
        ),

        isLoadingMore
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}
