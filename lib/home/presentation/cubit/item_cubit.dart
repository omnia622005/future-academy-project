import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../domain/use_case/get_item_details_use_case.dart';
import '../../domain/use_case/get_items_use_case.dart';
import 'item_state.dart';

class ItemCubit extends Cubit<ItemState> {
  final GetItemsUseCase getItemsUseCase;
  final GetItemDetailsUseCase getItemDetailsUseCase;

  ItemCubit({
    required this.getItemsUseCase,
    required this.getItemDetailsUseCase,
  }) : super(ItemState());

  Future<void> getBooksBySection(num sectionId) async {
    emit(state.copyWith(status: ItemStatus.loading));
    final result = await getItemsUseCase.call(sectionId);
    result.fold(
      (failure) => emit(state.copyWith(
        status: ItemStatus.error,
        errorMessage: _mapFailureToMessage(failure),
      )),
      (response) => emit(state.copyWith(
        status: ItemStatus.success,
        bookList: response.data,
      )),
    );
  }

  Future<void> getBookDetails(num itemId) async {
    emit(state.copyWith(status: ItemStatus.loading));
    final result = await getItemDetailsUseCase.call(itemId);
    result.fold(
      (failure) => emit(state.copyWith(
        status: ItemStatus.error,
        errorMessage: _mapFailureToMessage(failure),
      )),
      (response) => emit(state.copyWith(
        status: ItemStatus.success,
        bookDetails: response.data,
      )),
    );
  }

  String _mapFailureToMessage(FailureEntity failure) {
    if (failure is ErrorResponse) {
      return failure.message ?? "Error occurred";
    } else if (failure is ExceptionCatcher) {
      return "Data Parsing Error";
    } else if (failure is NoConnectionException) {
      return "No Internet Connection";
    } else if (failure is ServerFailure) {
      return "Server Error";
    } else {
      return "Something went wrong: ${failure.toString()}";
    }
  }
}
