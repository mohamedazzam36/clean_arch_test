import 'package:clean_arch_test/core/di/service_locator.dart';
import 'package:clean_arch_test/core/themes/app_colors.dart';
import 'package:clean_arch_test/features/home/presentation/manager/product_cubit/product_cubit.dart';
import 'package:clean_arch_test/features/home/presentation/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CleanArchApp extends StatelessWidget {
  const CleanArchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProductCubit>()..getProductsWithLimitAndSkip(skip: 0),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.primaryDark,
          colorScheme: const ColorScheme.dark(
            primary: AppColors.accentPurple,
            secondary: AppColors.accentBlue,
            surface: AppColors.surface,
          ),
          fontFamily: 'Roboto',
        ),
        home: const HomeView(),
      ),
    );
  }
}
