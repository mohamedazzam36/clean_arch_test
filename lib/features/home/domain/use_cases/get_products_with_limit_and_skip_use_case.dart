import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';

class GetProductsWithLimitAndSkipUseCase {
  final HomeRepo _homeRepo;

  GetProductsWithLimitAndSkipUseCase(this._homeRepo);

  Future<Either<Failures, List<ProductEntity>>> call({
    int? limit,
    required int skip,
  }) async => await _homeRepo.getProductsWithLimitAndSkip(limit: limit, skip: skip);
}
