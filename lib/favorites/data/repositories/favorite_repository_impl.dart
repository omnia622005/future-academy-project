import 'package:either_dart/either.dart';
import '../../../../core/database/local_database.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../home/domain/entities/item_entity.dart';
import '../../domain/repositories/favorite_repository.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final LocalDatabase localDatabase;

  FavoriteRepositoryImpl({required this.localDatabase});

  @override
  Future<Either<FailureEntity, List<ItemEntity>>> getFavorites() async {
    try {
      final favorites = await localDatabase.getFavorites();
      return Right(favorites);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> addToFavorites(ItemEntity item) async {
    try {
      await localDatabase.insertFavorite(item);
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> removeFromFavorites(num id) async {
    try {
      await localDatabase.deleteFavorite(id);
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, bool>> isFavorite(num id) async {
    try {
      final result = await localDatabase.isFavorite(id);
      return Right(result);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
