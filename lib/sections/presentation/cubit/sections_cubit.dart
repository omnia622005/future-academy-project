import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/sections/presentation/cubit/section_state.dart';

import '../../../core/network/dio/error/failure_intite.dart';
import '../../../home/domain/entities/category_entity.dart';
import '../../../home/domain/use_case/category_use_case.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit({required this.categoryUseCase}) : super(CategoryState());

  final CategoryUseCase categoryUseCase;

  Future<void> getCategory() async {
    emit(state.copyWith(status: CategoryStatus.loading));
    final response = await categoryUseCase.call();
    response.fold(
      (l) => emit(state.copyWith(status: CategoryStatus.error, errorMessage: _mapFailureToMessage(l))),
      (r) {
        emit(state.copyWith(status: CategoryStatus.success, categoryList: r.data));
      },
    );
  }
  void selectCategory(CategoryEntity category) {
    emit(state.copyWith(selectedCategory: category));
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
