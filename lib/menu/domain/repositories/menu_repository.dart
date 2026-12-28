import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../auth/login/domain/entities/login_entity.dart';

abstract class MenuRepository {
  Future<Either<FailureEntity, LoginDataEntity?>> getSavedUser();
  Future<Either<FailureEntity, void>> logout();
}
