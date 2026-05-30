import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../home/data/data_source/home_remote_data_source.dart';
import '../../home/data/repositories/home_repository_impl.dart';
import '../../home/domain/repositories/home_repository.dart';

import '../../home/domain/use_case/category_use_case.dart';
import '../../home/domain/use_case/company_id.dart';
import '../../home/domain/use_case/get_items_use_case.dart';
import '../../home/domain/use_case/get_item_details_use_case.dart';
import '../../home/domain/use_case/home_category_use_case.dart';
import '../../home/domain/use_case/home_slider_use_case.dart';
import '../network/dio/handle_dio.dart';

import '../../branches/data/data_source/branches_remote_data_source.dart';
import '../../branches/data/repositories/branches_repository_impl.dart';
import '../../branches/domain/repositories/branches_repository.dart';
import '../../branches/domain/use_case/get_branches_use_case.dart';
import '../../branches/presentation/cubit/branches_cubit.dart';

import '../../registration/data/data_source/registration_remote_data_source.dart';
import '../../registration/data/repositories/registration_repository_impl.dart';
import '../../registration/domain/repositories/registration_repository.dart';
import '../../registration/domain/use_case/register_use_case.dart';
import '../../registration/presentation/cubit/registration_cubit.dart';

final getIt = GetIt.instance;

Future<void> setDi() async {

  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DioClient>(() => DioClient(dio: getIt<Dio>()));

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
}
