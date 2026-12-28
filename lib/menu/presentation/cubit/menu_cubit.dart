import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../domain/use_case/get_saved_user_use_case.dart';
import '../../domain/use_case/logout_use_case.dart';
import 'menu_state.dart';

class MenuCubit extends Cubit<MenuState> {
  final GetSavedUserUseCase getSavedUserUseCase;
  final LogoutUseCase logoutUseCase;

  MenuCubit({
    required this.getSavedUserUseCase,
    required this.logoutUseCase,
  }) : super(MenuInitial());

  Future<void> getMenuData() async {
    emit(MenuLoading());
    final result = await getSavedUserUseCase();
    result.fold(
      (failure) {
        String message = "Error loading user data";
        if (failure is ErrorResponse) {
          message = failure.message ?? message;
        } else if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        }
        emit(MenuError(message));
      },
      (user) => emit(MenuLoaded(user)),
    );
  }

  Future<void> logout() async {
    emit(MenuLoading());
    final result = await logoutUseCase();
    result.fold(
      (failure) {
        String message = "Logout failed";
        if (failure is ErrorResponse) {
          message = failure.message ?? message;
        } else if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        }
        emit(MenuError(message));
      },
      (success) => emit(MenuLogoutSuccess()),
    );
  }
}
