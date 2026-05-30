import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../domain/use_case/category_use_case.dart';
import '../../domain/use_case/company_id.dart';
import '../../domain/use_case/home_category_use_case.dart';
import '../../domain/use_case/home_slider_use_case.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required this.categoryUseCase,
    required this.homeSliderUseCase,
    required this.homeCategoryUseCase,
    required this.companyIdUseCase,
  }) : super(HomeState());
  final CompanyIdUseCase companyIdUseCase;

  final CategoryUseCase categoryUseCase;
  final HomeSliderUseCase homeSliderUseCase;
  final HomeCategoryUseCase homeCategoryUseCase;

  Future<void> getHomeSlider() async {
    emit(state.copyWith(sliderStatus: HomeStatus.loading));
    final response = await homeSliderUseCase.call();
    response.fold(
      (l) => emit(state.copyWith(sliderStatus: HomeStatus.error, errorMessage: _mapFailureToMessage(l))),
      (r) => emit(state.copyWith(sliderStatus: HomeStatus.success, sliderList: r.data)),
    );
  }

  Future<void> getCategory() async {
    emit(state.copyWith(categoryStatus: HomeStatus.loading));
    final response = await categoryUseCase.call();
    response.fold(
      (l) => emit(state.copyWith(categoryStatus: HomeStatus.error, errorMessage: _mapFailureToMessage(l))),
      (r) => emit(state.copyWith(categoryStatus: HomeStatus.success, categoryList: r.data)),
    );
  }

  Future<void> getHomeCategory() async {
    emit(state.copyWith(sectionsStatus: HomeStatus.loading));
    final response = await homeCategoryUseCase.call();
    response.fold(
      (l) => emit(state.copyWith(sectionsStatus: HomeStatus.error, errorMessage: _mapFailureToMessage(l))),
      (r) => emit(state.copyWith(sectionsStatus: HomeStatus.success, sectionsList: r.data)),
    );
  }
  Future<void> getCompanyId() async {

    final response = await companyIdUseCase.call();
    response.fold(
      (l) {

      },
      (r) {
emit(state.copyWith(companyData: r.data));
      },
    );

  }

  String _mapFailureToMessage(FailureEntity failure) {
    if (failure is ErrorResponse) {
      return failure.message ?? "Error occurred";
    } else if (failure is ExceptionCatcher) {
      return "Exception occurred";
    } else {
      return "No Internet Connection";
    }
  }
}
