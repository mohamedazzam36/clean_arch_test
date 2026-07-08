import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/domain/entities/product_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failures, List<ProductEntity>>> getAllProducts();
  Future<Either<Failures, List<ProductEntity>>> getProductsWithLimitAndSkip({
    int? limit,
    required int skip,
  });
  Future<Either<Failures, ProductEntity>> updateProduct(ProductEntity product);
  Future<Either<Failures, ProductEntity>> addProduct(ProductEntity product);
  Future<Either<Failures, ProductEntity>> deleteProduct(ProductEntity product);
}
