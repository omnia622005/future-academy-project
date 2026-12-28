import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../data_source/remote/login_remote_data_source.dart';
import '../models/request/forget_password_request.dart';
import '../models/request/login_request.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginRemoteDataSource remoteDataSource;

  LoginRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<FailureEntity, LoginResponseEntity>> login(LoginParameters params) async {
    try {
      final result = await remoteDataSource.login(params);
      if (result.statusCode == 200) {
        return Right(result);
      }
      return Left(ErrorResponse(result.message));
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, LoginResponseEntity>> removeAccount() async {
    try {
      final result = await remoteDataSource.removeAccount();
      if (result.statusCode == 200) {
        return Right(result);
      }
      return Left(ErrorResponse(result.message));
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, LoginResponseEntity>> forgetPassword(ForgetPasswordParameters params) async {
    try {
      final result = await remoteDataSource.forgetPassword(params);
      if (result.statusCode == 200) {
        return Right(result);
      }
      return Left(ErrorResponse(result.message));
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, LoginResponseEntity>> sendOtp(String phone) async {
    try {
      final result = await remoteDataSource.sendOtp(phone);
      if (result.statusCode == 200) {
        return Right(result);
      }
      return Left(ErrorResponse(result.message));
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
