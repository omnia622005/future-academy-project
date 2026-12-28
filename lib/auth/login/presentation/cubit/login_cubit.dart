import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/database/local_database.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../../core/network/local/cache_helper.dart';
import '../../data/models/request/forget_password_request.dart';
import '../../data/models/request/login_request.dart';
import '../../domain/use_case/forget_password_use_case.dart';
import '../../domain/use_case/login_use_case.dart';
import '../../domain/use_case/remove_account_use_case.dart';
import '../../domain/use_case/send_otp_use_case.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;
  final RemoveAccountUseCase removeAccountUseCase;
  final ForgetPasswordUseCase forgetPasswordUseCase;
  final SendOtpUseCase sendOtpUseCase;
  final LocalDatabase localDatabase = LocalDatabase();

  LoginCubit({
    required this.loginUseCase,
    required this.removeAccountUseCase,
    required this.forgetPasswordUseCase,
    required this.sendOtpUseCase,
  }) : super(LoginInitial());

  Future<void> login(LoginParameters params) async {
    emit(LoginLoading());
    final result = await loginUseCase(params);
    result.fold(
      (failure) {
        String message = "An error occurred";
        if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        } else if (failure is ErrorResponse) {
          message = failure.message ?? message;
        }
        emit(LoginError(message: message));
      },
      (success) async {
        if (success.data != null) {
          if (success.data!.token != null) {
            await CacheHelper.saveData(key: 'token', value: success.data!.token);
          }
          await localDatabase.saveUser(success.data!);
        }
        emit(LoginSuccess());
      },
    );
  }

  Future<void> removeAccount() async {
    emit(LoginLoading());
    final result = await removeAccountUseCase();
    result.fold(
      (failure) {
        String message = "An error occurred";
        if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        } else if (failure is ErrorResponse) {
          message = failure.message ?? message;
        }
        emit(LoginError(message: message));
      },
      (success) async {
        await CacheHelper.removeData(key: 'token');
        await localDatabase.deleteUser();
        emit(LoginSuccess());
      },
    );
  }

  Future<void> sendOtp(String phone) async {
    emit(LoginLoading());
    final result = await sendOtpUseCase(phone);
    result.fold(
      (failure) {
        String message = "An error occurred";
        if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        } else if (failure is ErrorResponse) {
          message = failure.message ?? message;
        }
        emit(LoginError(message: message));
      },
      (success) {
        emit(SendOtpSuccess());
      },
    );
  }

  Future<void> forgetPassword(ForgetPasswordParameters params) async {
    emit(LoginLoading());
    final result = await forgetPasswordUseCase(params);
    result.fold(
      (failure) {
        String message = "An error occurred";
        if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        } else if (failure is ErrorResponse) {
          message = failure.message ?? message;
        }
        emit(LoginError(message: message));
      },
      (success) {
        emit(LoginSuccess());
      },
    );
  }
}
