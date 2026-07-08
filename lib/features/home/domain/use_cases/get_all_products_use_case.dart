import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';

class GetAllProductsUseCase {
  final HomeRepo _homeRepo;

  GetAllProductsUseCase(this._homeRepo);

  Future<Either<Failures, List<ProductEntity>>> call() async =>
      await _homeRepo.getAllProducts();
}
