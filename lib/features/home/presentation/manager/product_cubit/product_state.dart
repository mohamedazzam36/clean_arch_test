part of 'product_cubit.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductLoadingMore extends ProductState {}

final class GetAllProductsSuccess extends ProductState {
  final List<ProductEntity> products;
  GetAllProductsSuccess({required this.products});
}

final class GetProductsWithLimitAndSkipSuccess extends ProductState {
  final List<ProductEntity> products;
  GetProductsWithLimitAndSkipSuccess({required this.products});
}

final class UpdateProductSuccess extends ProductState {
  final ProductEntity product;
  UpdateProductSuccess({required this.product});
}

final class DeleteProductSuccess extends ProductState {
  final ProductEntity product;
  DeleteProductSuccess({required this.product});
}

final class AddProductSuccess extends ProductState {
  final ProductEntity product;
  AddProductSuccess({required this.product});
}

final class ProductError extends ProductState {
  final String error;
  ProductError({required this.error});
}
