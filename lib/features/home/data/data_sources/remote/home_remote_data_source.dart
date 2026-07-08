import 'package:clean_arch_test/core/network/api_service/api_service.dart';
import 'package:clean_arch_test/features/home/data/models/products/product.dart';
import 'package:clean_arch_test/features/home/data/models/products/products_model.dart';

import '../../../../../core/network/api_service/api_constants.dart';

abstract class HomeRemoteDataSource {
  Future<List<Product>> fetchAllProducts();
  Future<List<Product>> fetchProductsWithLimitAndSkip({
    int? limit,
    required int skip,
  });
  Future<Product> updateProduct(Product newProduct);
  Future<Product> addProduct(Product product);
  Future<Product> deleteProduct(Product product);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiService _apiService;

  HomeRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<Product>> fetchAllProducts() async {
    final response = await _apiService.fetch(ApiConstants.allProducts);
    return ProductsModel.fromJson(response).products ?? [];
  }

  @override
  Future<Product> updateProduct(Product newProduct) async {
    final data = <String, dynamic>{};
    if (newProduct.title != null) data['title'] = newProduct.title;
    if (newProduct.description != null) data['description'] = newProduct.description;
    if (newProduct.price != null) data['price'] = newProduct.price;
    if (newProduct.rating != null) data['rating'] = newProduct.rating;

    final response = await _apiService.put(
      '${ApiConstants.updateProduct}${newProduct.id!}',
      data: data,
    );
    return Product.fromJson(response);
  }

  @override
  Future<Product> addProduct(Product product) async {
    final response = await _apiService.post(
      ApiConstants.addProduct,
      data: product.toJson(),
    );
    return Product.fromJson(response);
  }

  @override
  Future<Product> deleteProduct(Product product) async {
    final response = await _apiService.delete(
      '${ApiConstants.deleteProduct}${product.id!}',
    );
    return Product.fromJson(response);
  }

  @override
  Future<List<Product>> fetchProductsWithLimitAndSkip({
    int? limit,
    required int skip,
  }) async {
    final response = await _apiService.fetch(
      ApiConstants.limitAndSkip(limit: limit, skip: skip),
    );
    return ProductsModel.fromJson(response).products ?? [];
  }
}
