import 'package:either_dart/either.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class GetCartItemsUseCase {
  final CartRepository repository;
  GetCartItemsUseCase({required this.repository});
  Future<Either<FailureEntity, List<CartItem>>> call() => repository.getCartItems();
}

class AddToCartUseCase {
  final CartRepository repository;
  AddToCartUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call(CartItem item) => repository.addToCart(item);
}

class UpdateCartQuantityUseCase {
  final CartRepository repository;
  UpdateCartQuantityUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call(num id, int quantity) => repository.updateQuantity(id, quantity);
}

class RemoveFromCartUseCase {
  final CartRepository repository;
  RemoveFromCartUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call(num id) => repository.removeFromCart(id);
}

class ClearCartUseCase {
  final CartRepository repository;
  ClearCartUseCase({required this.repository});
  Future<Either<FailureEntity, void>> call() => repository.clearCart();
}
