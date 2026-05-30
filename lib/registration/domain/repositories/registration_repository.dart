import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/registration_request.dart';
import '../entities/registration_entity.dart';

abstract class RegistrationRepository {
  Future<Either<FailureEntity, RegistrationResponseEntity>> register(RegistrationParams params);
}
