import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item.dart';
import '../../../home/domain/entities/item_entity.dart';
import '../../domain/use_case/cart_use_cases.dart';

class CartCubit extends Cubit<List<CartItem>> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartQuantityUseCase updateCartQuantityUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final ClearCartUseCase clearCartUseCase;

  CartCubit({
    required this.getCartItemsUseCase,
    required this.addToCartUseCase,
    required this.updateCartQuantityUseCase,
    required this.removeFromCartUseCase,
    required this.clearCartUseCase,
  }) : super([]);

  Future<void> getCartItems() async {
    final result = await getCartItemsUseCase();
    result.fold(
      (failure) => null, // Handle error if needed
      (items) => emit(items),
    );
  }

  Future<void> addToCart(ItemEntity item) async {
    final index = state.indexWhere((element) => element.item.id == item.id);
    if (index != -1) {
      await incrementQuantity(item.id ?? 0);
    } else {
      final cartItem = CartItem(item: item, quantity: 1);
      final result = await addToCartUseCase(cartItem);
      result.fold(
        (failure) => null,
        (success) => emit([...state, cartItem]),
      );
    }
  }

  Future<void> incrementQuantity(num itemId) async {
    final index = state.indexWhere((element) => element.item.id == itemId);
    if (index != -1) {
      final newQuantity = state[index].quantity + 1;
      final result = await updateCartQuantityUseCase(itemId, newQuantity);
      result.fold(
        (failure) => null,
        (success) {
          final newState = state.map((cartItem) {
            if (cartItem.item.id == itemId) {
              return cartItem.copyWith(quantity: newQuantity);
            }
            return cartItem;
          }).toList();
          emit(newState);
        },
      );
    }
  }

  Future<void> decrementQuantity(num itemId) async {
    final index = state.indexWhere((element) => element.item.id == itemId);
    if (index != -1 && state[index].quantity > 1) {
      final newQuantity = state[index].quantity - 1;
      final result = await updateCartQuantityUseCase(itemId, newQuantity);
      result.fold(
        (failure) => null,
        (success) {
          final newState = state.map((cartItem) {
            if (cartItem.item.id == itemId) {
              return cartItem.copyWith(quantity: newQuantity);
            }
            return cartItem;
          }).toList();
          emit(newState);
        },
      );
    }
  }

  Future<void> removeItem(num itemId) async {
    final result = await removeFromCartUseCase(itemId);
    result.fold(
      (failure) => null,
      (success) => emit(state.where((item) => item.item.id != itemId).toList()),
    );
  }

  Future<void> clearCart() async {
    final result = await clearCartUseCase();
    result.fold(
      (failure) => null,
      (success) => emit([]),
    );
  }

  double get totalPrice {
    return state.fold(0, (sum, item) => sum + ((item.item.price ?? 0) * item.quantity));
  }
}
