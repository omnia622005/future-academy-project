import 'package:either_dart/either.dart';
import '../../../../core/database/local_database.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../../core/network/local/cache_helper.dart';
import '../../../auth/login/domain/entities/login_entity.dart';
import '../../domain/repositories/menu_repository.dart';

class MenuRepositoryImpl implements MenuRepository {
  final LocalDatabase localDatabase;

  MenuRepositoryImpl({required this.localDatabase});

  @override
  Future<Either<FailureEntity, LoginDataEntity?>> getSavedUser() async {
    try {
      final user = await localDatabase.getUser();
      return Right(user);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> logout() async {
    try {
      await CacheHelper.removeData(key: 'token');
      await localDatabase.deleteUser();
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
