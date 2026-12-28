import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer';
import 'package:second_project/core/routes/routs.dart';
import 'package:second_project/home/domain/entities/item_entity.dart';
import 'package:second_project/home/presentation/screen/main_home_view.dart';
import 'package:second_project/notifications/presentation/notivication_view.dart';
import 'package:second_project/branches/presentation/screen/branches_view.dart';
import 'package:second_project/branches/presentation/cubit/branches_cubit.dart';
import '../../auth/login/presentation/cubit/login_cubit.dart';
import '../../auth/login/presentation/login_screen.dart';
import '../../auth/login/presentation/screens/forget_password_screen.dart';
import '../../auth/registration/presentation/cubit/registration_cubit.dart';
import '../../auth/registration/presentation/screen/register_screen.dart';
import '../../home/domain/use_case/category_use_case.dart';
import '../../home/domain/use_case/company_id.dart';
import '../../home/domain/use_case/get_item_details_use_case.dart';
import '../../home/domain/use_case/get_items_use_case.dart';
import '../../home/domain/use_case/home_category_use_case.dart';
import '../../home/domain/use_case/home_slider_use_case.dart';
import '../../home/presentation/cubit/home_cubit.dart';
import '../../home/presentation/cubit/item_cubit.dart';
import '../../home/presentation/screen/book_screen.dart';
import '../../home/presentation/screen/item_details.dart';
import '../../menu/presentation/cubit/menu_cubit.dart';
import '../../favorites/presentation/cubit/favorite_cubit.dart';
import '../../favorites/presentation/screen/favorites_screen.dart';

import '../../sections/presentation/cubit/sections_cubit.dart';
import '../di/service_locator.dart';

class RouteGenerator {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    log("RouteGenerator: Navigating to ${settings.name}");
    
    switch (settings.name) {
      case Routes.mainHome:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => HomeCubit(
                  categoryUseCase: getIt<CategoryUseCase>(),
                  homeSliderUseCase: getIt<HomeSliderUseCase>(),
                  homeCategoryUseCase: getIt<HomeCategoryUseCase>(),
                  companyIdUseCase: getIt<CompanyIdUseCase>(),
                ),
              ),
              BlocProvider(
                create: (context) => CategoryCubit(
                  categoryUseCase: getIt<CategoryUseCase>(),
                ),
              ),
              BlocProvider(
                create: (context) => getIt<LoginCubit>(),
              ),
              BlocProvider(
                create: (context) => getIt<MenuCubit>()..getMenuData(),
              ),
              BlocProvider(
                create: (context) => getIt<FavoriteCubit>()..getFavorites(),
              ),
            ],
            child: const MainHomeView(), 
          ),
        );

      case Routes.bookCollections:
        final sectionId = settings.arguments as num?;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => ItemCubit(
              getItemsUseCase: getIt<GetItemsUseCase>(),
              getItemDetailsUseCase: getIt<GetItemDetailsUseCase>(),
            )..getBooksBySection(sectionId ?? 0),
            child: BookScreen(sectionId: sectionId),
          ),
        );

      case Routes.bookDetails:
        final item = settings.arguments as ItemEntity;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => ItemCubit(
              getItemsUseCase: getIt<GetItemsUseCase>(),
              getItemDetailsUseCase: getIt<GetItemDetailsUseCase>(),
            )..getBookDetails(item.id ?? 0),
            child: BuyBook(item: item),
          ),
        );

      case Routes.notifications:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Notifications(),
        );

      case Routes.login:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );

      case Routes.branches:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => getIt<BranchesCubit>(),
            child: const BranchesView(),
          ),
        );

      case Routes.register:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => getIt<RegistrationCubit>(),
            child: const RegisterScreen(),
          ),
        );

      case Routes.favorites:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const FavoritesScreen(),
        );

      case Routes.forgetPassword:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const ForgetPasswordScreen(),
          ),
        );

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Page not found')),
      ),
    );
  }
}
