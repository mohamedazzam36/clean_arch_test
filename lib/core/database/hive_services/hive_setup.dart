import 'dart:developer';

import 'package:clean_arch_test/core/database/hive_services/cache_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:clean_arch_test/features/home/data/models/products/product.dart';

class HiveSetup {
  HiveSetup._();
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ProductAdapter());
    await Hive.openBox<Product>(CacheConstants.productsBox);
    log(Hive.box<Product>(CacheConstants.productsBox).values.toList().length.toString());
  }
}
