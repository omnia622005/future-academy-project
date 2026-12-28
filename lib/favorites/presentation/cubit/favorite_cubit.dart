import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../../home/domain/entities/item_entity.dart';
import '../../domain/use_case/favorite_use_cases.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final GetFavoritesUseCase getFavoritesUseCase;
  final AddToFavoritesUseCase addToFavoritesUseCase;
  final RemoveFromFavoritesUseCase removeFromFavoritesUseCase;
  final IsFavoriteUseCase isFavoriteUseCase;

  FavoriteCubit({
    required this.getFavoritesUseCase,
    required this.addToFavoritesUseCase,
    required this.removeFromFavoritesUseCase,
    required this.isFavoriteUseCase,
  }) : super(FavoriteInitial());

  List<num> _favoriteIds = [];

  Future<void> getFavorites() async {
    emit(FavoriteLoading());
    final result = await getFavoritesUseCase();
    result.fold(
      (failure) {
        String message = "Error loading favorites";
        if (failure is ErrorResponse) {
          message = failure.message ?? message;
        } else if (failure is ExceptionCatcher) {
          message = failure.message ?? message;
        }
        emit(FavoriteError(message));
      },
      (favorites) {
        _favoriteIds = favorites.map((e) => e.id ?? 0).toList();
        emit(FavoriteLoaded(favorites));
      },
    );
  }

  Future<void> toggleFavorite(ItemEntity item) async {
    final bool isFav = _favoriteIds.contains(item.id);
    
    if (isFav) {
      final result = await removeFromFavoritesUseCase(item.id ?? 0);
      result.fold(
        (failure) => null,
        (success) {
          _favoriteIds.remove(item.id);
          getFavorites();
        },
      );
    } else {
      final result = await addToFavoritesUseCase(item);
      result.fold(
        (failure) => null,
        (success) {
          _favoriteIds.add(item.id ?? 0);
          getFavorites();
        },
      );
    }
  }

  bool isBookFavorite(num id) {
    return _favoriteIds.contains(id);
  }
}
