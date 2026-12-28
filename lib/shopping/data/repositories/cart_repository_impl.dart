import 'package:either_dart/either.dart';
import '../../../../core/database/local_database.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final LocalDatabase localDatabase;

  CartRepositoryImpl({required this.localDatabase});

  @override
  Future<Either<FailureEntity, List<CartItem>>> getCartItems() async {
    try {
      final items = await localDatabase.getCartItems();
      return Right(items);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> addToCart(CartItem item) async {
    try {
      await localDatabase.insertCartItem(item);
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> updateQuantity(num id, int quantity) async {
    try {
      await localDatabase.updateCartItemQuantity(id, quantity);
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> removeFromCart(num id) async {
    try {
      await localDatabase.deleteCartItem(id);
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }

  @override
  Future<Either<FailureEntity, void>> clearCart() async {
    try {
      await localDatabase.clearCart();
      return const Right(null);
    } catch (e) {
      return Left(ExceptionCatcher(message: e.toString()));
    }
  }
}
