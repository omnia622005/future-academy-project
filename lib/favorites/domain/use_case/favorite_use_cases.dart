import 'package:either_dart/either.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../../home/domain/entities/item_entity.dart';
import '../repositories/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository repository;
  GetFavoritesUseCase({required this.repository});
  Future<Either<FailureEntity, List<ItemEntity>>> call() => repository.getFavorites();
}

class AddToFavoritesUseCase {
  final FavoriteRepository repository;
  AddToFavoritesUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call(ItemEntity item) => repository.addToFavorites(item);
}

class RemoveFromFavoritesUseCase {
  final FavoriteRepository repository;
  RemoveFromFavoritesUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call(num id) => repository.removeFromFavorites(id);
}

class IsFavoriteUseCase {
  final FavoriteRepository repository;
  IsFavoriteUseCase({required this.repository});
  Future<Either<FailureEntity, bool>> call(num id) => repository.isFavorite(id);
}
