import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../auth/login/domain/entities/login_entity.dart';
import '../repositories/menu_repository.dart';

class GetSavedUserUseCase {
  final MenuRepository repository;

  GetSavedUserUseCase({required this.repository});

  Future<Either<FailureEntity, LoginDataEntity?>> call() async {
    return await repository.getSavedUser();
  }
}
