import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/request/login_request.dart';
import '../entities/login_entity.dart';
import '../repositories/login_repository.dart';


class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase({required this.repository});

    Future<Either<FailureEntity, LoginResponseEntity>> call(LoginParameters params) async {
    return await repository.login(params);
  }
}
