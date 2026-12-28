import 'package:either_dart/either.dart';
import '../../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/request/forget_password_request.dart';
import '../entities/login_entity.dart';
import '../repositories/login_repository.dart';

class ForgetPasswordUseCase {
  final LoginRepository repository;

  ForgetPasswordUseCase({required this.repository});

  Future<Either<FailureEntity, LoginResponseEntity>> call(ForgetPasswordParameters params) {
    return repository.forgetPassword(params);
  }
}
