import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/registration_request.dart';
import '../entities/registration_entity.dart';
import '../repositories/registration_repository.dart';

class RegisterUseCase {
  final RegistrationRepository repository;

  RegisterUseCase({required this.repository});

  Future<Either<FailureEntity, RegistrationResponseEntity>> call(RegistrationParams params) async {
    return await repository.register(params);
  }
}


