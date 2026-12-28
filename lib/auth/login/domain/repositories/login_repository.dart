import 'package:either_dart/either.dart';
import '../../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/request/forget_password_request.dart';
import '../../data/models/request/login_request.dart';
import '../entities/login_entity.dart';

abstract class LoginRepository {
  Future<Either<FailureEntity, LoginResponseEntity>> login(LoginParameters params);
  Future<Either<FailureEntity, LoginResponseEntity>> removeAccount();
  Future<Either<FailureEntity, LoginResponseEntity>> forgetPassword(ForgetPasswordParameters params);
  Future<Either<FailureEntity, LoginResponseEntity>> sendOtp(String phone);
}
