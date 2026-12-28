import 'package:either_dart/either.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../../home/domain/entities/item_entity.dart';

abstract class FavoriteRepository {
  Future<Either<FailureEntity, List<ItemEntity>>> getFavorites();
  Future<Either<FailureEntity, void>> addToFavorites(ItemEntity item);
  Future<Either<FailureEntity, void>> removeFromFavorites(num id);
  Future<Either<FailureEntity, bool>> isFavorite(num id);
}
