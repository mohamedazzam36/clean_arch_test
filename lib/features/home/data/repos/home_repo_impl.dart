import 'dart:developer';

import 'package:clean_arch_test/core/network/failures/api_failures.dart';
import 'package:clean_arch_test/core/network/failures/failures.dart';
import 'package:clean_arch_test/features/home/data/data_sources/local/home_local_data_source.dart';
import 'package:clean_arch_test/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:clean_arch_test/features/home/domain/entities/product_entity.dart';
import 'package:clean_arch_test/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_service/api_constants.dart';

class HomeRepoImpl extends HomeRepo {
  final HomeRemoteDataSource _homeRemoteDataSource;
  final HomeLocalDataSource _homeLocalDataSource;

  HomeRepoImpl({required this._homeRemoteDataSource, required this._homeLocalDataSource});

  @override
  Future<Either<Failures, ProductEntity>> addProduct(ProductEntity product) async {
    try {
      final response = await _homeRemoteDataSource.addProduct(product.toModel());
      return right(response.toEntity());
    } on DioException catch (e) {
      return left(ApiFailures.fromDioException(e));
    } catch (e) {
      return left(Failures('something went wrong with : ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failures, ProductEntity>> deleteProduct(ProductEntity product) async {
    try {
      final response = await _homeRemoteDataSource.deleteProduct(product.toModel());
      return right(response.toEntity());
    } on DioException catch (e) {
      return left(ApiFailures.fromDioException(e));
    } catch (e) {
      return left(Failures('something went wrong with : ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failures, List<ProductEntity>>> getAllProducts() async {
    try {
      final cachedProducts = _homeLocalDataSource.getCachedProducts(
        limit: ApiConstants.defaultMaxProducts,
        skip: 0,
      );

      if (cachedProducts.isNotEmpty) {
        log('got ${cachedProducts.length} products from local');
        return right(cachedProducts.map((e) => e.toEntity()).toList());
      }

      final response = await _homeRemoteDataSource.fetchAllProducts();

      _homeLocalDataSource.saveProducts(response);
      log('got ${response.length} products from api');
      return right(response.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return left(ApiFailures.fromDioException(e));
    } catch (e) {
      return left(Failures('something went wrong with : ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failures, ProductEntity>> updateProduct(ProductEntity product) async {
    try {
      final response = await _homeRemoteDataSource.updateProduct(product.toModel());
      return right(response.toEntity());
    } on DioException catch (e) {
      return left(ApiFailures.fromDioException(e));
    } catch (e) {
      return left(Failures('something went wrong with : ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failures, List<ProductEntity>>> getProductsWithLimitAndSkip({
    int? limit,
    required int skip,
  }) async {
    try {
      final cachedProducts = _homeLocalDataSource.getCachedProducts(
        limit: limit,
        skip: skip,
      );

      if (cachedProducts.isNotEmpty) {
        log('got ${cachedProducts.length} products from local');
        return right(cachedProducts.map((e) => e.toEntity()).toList());
      }

      final response = await _homeRemoteDataSource.fetchProductsWithLimitAndSkip(
        limit: limit,
        skip: skip,
      );

      _homeLocalDataSource.saveProducts(response);
      log('got ${response.length} products from api');
      return right(response.map((e) => e.toEntity()).toList());
    } on DioException catch (e) {
      return left(ApiFailures.fromDioException(e));
    } catch (e) {
      return left(Failures('something went wrong with : ${e.toString()}'));
    }
  }
}
