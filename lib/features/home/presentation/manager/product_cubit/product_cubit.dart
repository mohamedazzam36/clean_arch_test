import 'package:bloc/bloc.dart';
import 'package:clean_arch_test/features/home/domain/entities/product_entity.dart';
import 'package:clean_arch_test/features/home/domain/use_cases/get_all_products_use_case.dart';
import 'package:meta/meta.dart';

import '../../../domain/use_cases/add_product_use_case.dart';
import '../../../domain/use_cases/delete_product_use_case.dart';
import '../../../domain/use_cases/get_products_with_limit_and_skip_use_case.dart';
import '../../../domain/use_cases/update_product_use_case.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(
    this._addProductUseCase,
    this._deleteProductUseCase,
    this._updateProductUseCase,
    this._getAllProductsUseCase,
    this._getProductsWithLimitAndSkipUseCase,
  ) : super(ProductInitial());
  final AddProductUseCase _addProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;
  final DeleteProductUseCase _deleteProductUseCase;
  final GetAllProductsUseCase _getAllProductsUseCase;
  final GetProductsWithLimitAndSkipUseCase _getProductsWithLimitAndSkipUseCase;

  Future<void> getProductsWithLimitAndSkip({int? limit, required int skip}) async {
    if (state is ProductLoadingMore || state is ProductLoading) return;

    emit(ProductLoadingMore());
    final result = await _getProductsWithLimitAndSkipUseCase(limit: limit, skip: skip);
    result.fold(
      (failure) {
        emit(ProductError(error: failure.errMessage));
      },
      (products) {
        emit(GetProductsWithLimitAndSkipSuccess(products: products));
      },
    );
  }

  Future<void> getAllProducts() async {
    emit(ProductLoading());
    final result = await _getAllProductsUseCase();
    result.fold(
      (failure) {
        emit(ProductError(error: failure.errMessage));
      },
      (products) {
        emit(GetAllProductsSuccess(products: products));
      },
    );
  }

  Future<void> addProduct(ProductEntity product) async {
    emit(ProductLoading());
    final result = await _addProductUseCase(product);
    result.fold(
      (failure) {
        emit(ProductError(error: failure.errMessage));
      },
      (product) {
        emit(AddProductSuccess(product: product));
      },
    );
  }

  Future<void> deleteProduct(ProductEntity product) async {
    emit(ProductLoading());
    final result = await _deleteProductUseCase(product);
    result.fold(
      (failure) {
        emit(ProductError(error: failure.errMessage));
      },
      (product) {
        emit(DeleteProductSuccess(product: product));
      },
    );
  }

  Future<void> updateProduct(ProductEntity product) async {
    emit(ProductLoading());
    final result = await _updateProductUseCase(product);
    result.fold(
      (failure) {
        emit(ProductError(error: failure.errMessage));
      },
      (product) {
        emit(UpdateProductSuccess(product: product));
      },
    );
  }
}
