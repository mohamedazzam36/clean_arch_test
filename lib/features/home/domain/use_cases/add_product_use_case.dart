import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';

import '../entities/product_entity.dart';

class AddProductUseCase {
  final HomeRepo _homeRepo;

  AddProductUseCase(this._homeRepo);

  Future<Either<Failures, ProductEntity>> call(ProductEntity product) async =>
      await _homeRepo.addProduct(product);
}
