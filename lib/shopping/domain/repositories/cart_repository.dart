import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/cart_item.dart';

abstract class CartRepository {
  Future<Either<FailureEntity, List<CartItem>>> getCartItems();
  Future<Either<FailureEntity, void>> addToCart(CartItem item);
  Future<Either<FailureEntity, void>> updateQuantity(num id, int quantity);
  Future<Either<FailureEntity, void>> removeFromCart(num id);
  Future<Either<FailureEntity, void>> clearCart();
}
