import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/registration_request.dart';
import '../../domain/use_case/register_use_case.dart';
import 'registration_state.dart';

class RegistrationCubit extends Cubit<RegistrationState> {
  final RegisterUseCase registerUseCase;

  RegistrationCubit({required this.registerUseCase}) : super(RegistrationInitial());

  Future<void> register(RegistrationParams params) async {
    emit(RegistrationLoading());
    final result = await registerUseCase(params);
    result.fold(
      (failure) {
        String message = "An error occurred";
        if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        } else if (failure is ErrorResponse) {
          message = failure.message ?? message;
        }
        emit(RegistrationError(message: message));
      },
      (success) => emit(RegistrationSuccess()),
    );
  }
}
