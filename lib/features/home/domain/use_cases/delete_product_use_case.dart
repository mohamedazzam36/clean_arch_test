import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';

class DeleteProductUseCase {
  final HomeRepo _homeRepo;

  DeleteProductUseCase(this._homeRepo);

  Future<Either<Failures, ProductEntity>> call(ProductEntity product) async =>
      await _homeRepo.deleteProduct(product);
}
