import 'package:clean_arch_test/core/database/hive_services/hive_services.dart';
import 'package:clean_arch_test/core/network/api_service/api_constants.dart';
import 'package:clean_arch_test/features/home/data/models/products/product.dart';

import '../../../../../core/database/hive_services/cache_constants.dart';

abstract class HomeLocalDataSource {
  List<Product> getCachedProducts({int? limit, required int skip});
  void saveProducts(List<Product> newProducts);
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final HiveServices _hiveServices;

  HomeLocalDataSourceImpl(this._hiveServices);

  @override
  List<Product> getCachedProducts({int? limit, required int skip}) {
    final allProducts = _hiveServices.getBoxList<Product>(
      boxName: CacheConstants.productsBox,
    );
    return allProducts
        .skip(skip)
        .take(limit ?? ApiConstants.defaultLimitProducts)
        .toList();
  }

  @override
  Future<void> saveProducts(List<Product> newProducts) async {
    final productsMap = {for (var product in newProducts) product.id!: product};

    await _hiveServices.saveMapInBox<Product>(
      boxName: CacheConstants.productsBox,
      map: productsMap,
    );
  }
}
