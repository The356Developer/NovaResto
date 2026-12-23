import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novaresto/core/di/injection.dart';
import 'package:novaresto/core/router/app_router.dart';
import 'package:novaresto/core/theme/app_theme.dart';
import 'package:novaresto/features/cart/presentation/cart_cubit.dart';
import 'package:novaresto/features/menu/presentation/menu_cubit.dart';
import 'package:novaresto/features/order/presentation/order_cubit.dart';
import 'package:novaresto/features/profile/presentation/profile_cubit.dart';

class NovaRestoApp extends StatelessWidget {
  const NovaRestoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<MenuCubit>()),
        BlocProvider.value(value: sl<CartCubit>()),
        BlocProvider.value(value: sl<OrderCubit>()),
        BlocProvider.value(value: sl<ProfileCubit>()),
      ],
      child: MaterialApp.router(
        title: 'NovaResto',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}
