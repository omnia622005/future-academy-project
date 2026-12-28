import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/local/cache_helper.dart';

import 'core/di/service_locator.dart';
import 'core/navigation_cubit.dart';
import 'core/routes/main_routs.dart';
import 'core/routes/routs.dart';
import 'core/theme/dark_theme.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'shopping/presentation/cubit/cart_cubit.dart';
import 'menu/presentation/cubit/menu_cubit.dart';
import 'favorites/presentation/cubit/favorite_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await CacheHelper.init();
  
  await setDi();

  String? token = CacheHelper.getData(key: 'token');
  String initialRoute = (token != null) ? Routes.mainHome : Routes.login;

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      child: MyApp(initialRoute: initialRoute),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(create: (context) => getIt<CartCubit>()..getCartItems()),
        BlocProvider(create: (context) => NavigationCubit()),
        // توفير MenuCubit و FavoriteCubit على مستوى التطبيق بالكامل
        BlocProvider(create: (context) => getIt<MenuCubit>()..getMenuData()),
        BlocProvider(create: (context) => getIt<FavoriteCubit>()..getFavorites()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            onGenerateRoute: RouteGenerator.generateRoute,
            debugShowCheckedModeBanner: false,
            initialRoute: initialRoute, 
            themeMode: themeMode,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: lightTheme(),
            darkTheme: darkTheme(),
          );
        },
      ),
    );
  }
}
