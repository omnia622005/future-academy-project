import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../auth/login/data/data_source/remote/login_remote_data_source.dart';
import '../../auth/login/data/repositories/login_repository_impl.dart';
import '../../auth/login/domain/repositories/login_repository.dart';
import '../../auth/login/domain/use_case/forget_password_use_case.dart';
import '../../auth/login/domain/use_case/login_use_case.dart';
import '../../auth/login/domain/use_case/remove_account_use_case.dart';
import '../../auth/login/domain/use_case/send_otp_use_case.dart';
import '../../auth/login/presentation/cubit/login_cubit.dart';
import '../../auth/registration/data/data_source/registration_remote_data_source.dart';
import '../../auth/registration/data/repositories/registration_repository_impl.dart';
import '../../auth/registration/domain/repositories/registration_repository.dart';
import '../../auth/registration/domain/use_case/register_use_case.dart';
import '../../auth/registration/presentation/cubit/registration_cubit.dart';
import '../../home/data/data_source/home_remote_data_source.dart';
import '../../home/data/repositories/home_repository_impl.dart';
import '../../home/domain/repositories/home_repository.dart';

import '../../home/domain/use_case/category_use_case.dart';
import '../../home/domain/use_case/company_id.dart';
import '../../home/domain/use_case/get_items_use_case.dart';
import '../../home/domain/use_case/get_item_details_use_case.dart';
import '../../home/domain/use_case/home_category_use_case.dart';
import '../../home/domain/use_case/home_slider_use_case.dart';
import '../database/local_database.dart';
import '../network/dio/handle_dio.dart';

import '../../branches/data/data_source/branches_remote_data_source.dart';
import '../../branches/data/repositories/branches_repository_impl.dart';
import '../../branches/domain/repositories/branches_repository.dart';
import '../../branches/domain/use_case/get_branches_use_case.dart';
import '../../branches/presentation/cubit/branches_cubit.dart';
import '../../menu/data/repositories/menu_repository_impl.dart';
import '../../menu/domain/repositories/menu_repository.dart';
import '../../menu/domain/use_case/get_saved_user_use_case.dart';
import '../../menu/domain/use_case/logout_use_case.dart';
import '../../menu/presentation/cubit/menu_cubit.dart';
import '../../shopping/data/repositories/cart_repository_impl.dart';
import '../../shopping/domain/repositories/cart_repository.dart';
import '../../shopping/domain/use_case/cart_use_cases.dart';
import '../../shopping/presentation/cubit/cart_cubit.dart';
import '../../favorites/data/repositories/favorite_repository_impl.dart';
import '../../favorites/domain/repositories/favorite_repository.dart';
import '../../favorites/domain/use_case/favorite_use_cases.dart';
import '../../favorites/presentation/cubit/favorite_cubit.dart';


final getIt = GetIt.instance;

Future<void> setDi() async {

  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DioClient>(() => DioClient(dio: getIt<Dio>()));
  getIt.registerLazySingleton<LocalDatabase>(() => LocalDatabase());

  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(dioClient: getIt<DioClient>()),
  );
  getIt.registerLazySingleton<BranchesRemoteDataSource>(
    () => BranchesRemoteDataSource(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(homeRemoteDataSource: getIt<HomeRemoteDataSource>()),
  );
  getIt.registerLazySingleton<BranchesRepository>(
    () => BranchesRepositoryImpl(branchesRemoteDataSource: getIt<BranchesRemoteDataSource>()),
  );


  getIt.registerLazySingleton<CategoryUseCase>(
    () => CategoryUseCase(homeRepository: getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<HomeSliderUseCase>(
    () => HomeSliderUseCase(homeRepository: getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<HomeCategoryUseCase>(
    () => HomeCategoryUseCase(homeRepository: getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<GetItemsUseCase>(
    () => GetItemsUseCase(homeRepository: getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<GetItemDetailsUseCase>(
    () => GetItemDetailsUseCase(homeRepository: getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<GetBranchesUseCase>(
    () => GetBranchesUseCase(repository: getIt<BranchesRepository>()),

  );
  getIt.registerLazySingleton<CompanyIdUseCase>(
    () => CompanyIdUseCase(homeRepository: getIt<HomeRepository>()),);



  getIt.registerFactory<BranchesCubit>(
    () => BranchesCubit(getBranchesUseCase: getIt<GetBranchesUseCase>()),
  );
  getIt.registerFactory<RegistrationCubit>(
    () => RegistrationCubit(registerUseCase: getIt<RegisterUseCase>()),
  );
  getIt.registerLazySingleton<RegistrationRemoteDataSource>(
        () => RegistrationRemoteDataSource(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<RegistrationRepository>(
        () => RegistrationRepositoryImpl(remoteDataSource: getIt<RegistrationRemoteDataSource>()),
  );
  getIt.registerLazySingleton<RegisterUseCase>(
        () => RegisterUseCase(repository: getIt<RegistrationRepository>()),
  );
  getIt.registerLazySingleton<LoginRemoteDataSource>(
        () => LoginRemoteDataSource(dioClient: getIt<DioClient>()),

  );
  getIt.registerLazySingleton<LoginRepository>(
        () => LoginRepositoryImpl(remoteDataSource: getIt<LoginRemoteDataSource>()),
  );
  getIt.registerLazySingleton<LoginUseCase>(
        () => LoginUseCase(repository: getIt<LoginRepository>()),
  );
  getIt.registerLazySingleton<RemoveAccountUseCase>(
        () => RemoveAccountUseCase(repository: getIt<LoginRepository>()),
  );
  getIt.registerLazySingleton<ForgetPasswordUseCase>(
        () => ForgetPasswordUseCase(repository: getIt<LoginRepository>()),
  );
  getIt.registerLazySingleton<SendOtpUseCase>(
        () => SendOtpUseCase(repository: getIt<LoginRepository>()),
  );

  getIt.registerFactory<LoginCubit>(
        () => LoginCubit(
          loginUseCase: getIt<LoginUseCase>(),
          removeAccountUseCase: getIt<RemoveAccountUseCase>(),
          forgetPasswordUseCase: getIt<ForgetPasswordUseCase>(),
          sendOtpUseCase: getIt<SendOtpUseCase>(),
        ),
  );

  // Menu Registration
  getIt.registerLazySingleton<MenuRepository>(
    () => MenuRepositoryImpl(localDatabase: getIt<LocalDatabase>()),
  );
  getIt.registerLazySingleton<GetSavedUserUseCase>(
    () => GetSavedUserUseCase(repository: getIt<MenuRepository>()),
  );
  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(repository: getIt<MenuRepository>()),
  );
  getIt.registerFactory<MenuCubit>(
    () => MenuCubit(
      getSavedUserUseCase: getIt<GetSavedUserUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
    ),
  );

  // Cart Registration
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDatabase: getIt<LocalDatabase>()),
  );
  getIt.registerLazySingleton<GetCartItemsUseCase>(
    () => GetCartItemsUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<UpdateCartQuantityUseCase>(
    () => UpdateCartQuantityUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<RemoveFromCartUseCase>(
    () => RemoveFromCartUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<ClearCartUseCase>(
    () => ClearCartUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerFactory<CartCubit>(
    () => CartCubit(
      getCartItemsUseCase: getIt<GetCartItemsUseCase>(),
      addToCartUseCase: getIt<AddToCartUseCase>(),
      updateCartQuantityUseCase: getIt<UpdateCartQuantityUseCase>(),
      removeFromCartUseCase: getIt<RemoveFromCartUseCase>(),
      clearCartUseCase: getIt<ClearCartUseCase>(),
    ),
  );

  // Favorite Registration
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(localDatabase: getIt<LocalDatabase>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<AddToFavoritesUseCase>(
    () => AddToFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<RemoveFromFavoritesUseCase>(
    () => RemoveFromFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<IsFavoriteUseCase>(
    () => IsFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerFactory<FavoriteCubit>(
    () => FavoriteCubit(
      getFavoritesUseCase: getIt<GetFavoritesUseCase>(),
      addToFavoritesUseCase: getIt<AddToFavoritesUseCase>(),
      removeFromFavoritesUseCase: getIt<RemoveFromFavoritesUseCase>(),
      isFavoriteUseCase: getIt<IsFavoriteUseCase>(),
    ),
  );

}
