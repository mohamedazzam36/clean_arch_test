import 'package:clean_arch_test/core/network/api_service/api_service.dart';
import 'package:clean_arch_test/features/home/data/data_sources/remote/home_remote_data_source.dart';
import 'package:clean_arch_test/features/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/home/data/data_sources/local/home_local_data_source.dart';
import '../../features/home/data/repos/home_repo_impl.dart';
import '../../features/home/domain/repos/home_repo.dart';
import '../../features/home/domain/use_cases/add_product_use_case.dart';
import '../../features/home/domain/use_cases/delete_product_use_case.dart';
import '../../features/home/domain/use_cases/get_all_products_use_case.dart';
import '../../features/home/domain/use_cases/get_products_with_limit_and_skip_use_case.dart';
import '../../features/home/domain/use_cases/update_product_use_case.dart';
import '../database/hive_services/hive_services.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => ApiService(sl()));
  sl.registerLazySingleton(() => HiveServices());
  sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<HomeLocalDataSource>(() => HomeLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(homeRemoteDataSource: sl(), homeLocalDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetAllProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetProductsWithLimitAndSkipUseCase(sl()));
  sl.registerLazySingleton(() => AddProductUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl()));

  sl.registerFactory(() => ProductCubit(sl(), sl(), sl(), sl(), sl()));
}
