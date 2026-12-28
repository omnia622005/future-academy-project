import 'package:either_dart/either.dart';
import '../../../../../core/network/dio/error/failure_intite.dart';
import '../entities/login_entity.dart';
import '../repositories/login_repository.dart';

class RemoveAccountUseCase {
  final LoginRepository repository;

  RemoveAccountUseCase({required this.repository});

  Future<Either<FailureEntity, LoginResponseEntity>> call() async {
    return await repository.removeAccount();
  }
}
