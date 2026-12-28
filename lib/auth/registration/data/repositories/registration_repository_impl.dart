import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../domain/entities/registration_entity.dart';
import '../../domain/repositories/registration_repository.dart';
import '../data_source/registration_remote_data_source.dart';
import '../models/registration_request.dart';

class RegistrationRepositoryImpl implements RegistrationRepository {
  final RegistrationRemoteDataSource remoteDataSource;

  RegistrationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<FailureEntity, RegistrationResponseEntity>> register(RegistrationParams params) async {
    try {
      final result = await remoteDataSource.register(params);
      return Right(result);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
