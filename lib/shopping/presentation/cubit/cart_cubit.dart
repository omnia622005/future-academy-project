import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_item.dart';
import '../../../home/domain/entities/item_entity.dart';

class CartCubit extends Cubit<List<CartItem>> {
  CartCubit() : super([]);

  void addToCart(ItemEntity item) {
    final index = state.indexWhere((element) => element.item.id == item.id);
    if (index != -1) {
      incrementQuantity(item.id ?? 0);
    } else {
      emit([...state, CartItem(item: item, quantity: 1)]);
    }
  }

  void incrementQuantity(num itemId) {
    final newState = state.map((cartItem) {
      if (cartItem.item.id == itemId) {
        return cartItem.copyWith(quantity: cartItem.quantity + 1);
      }
      return cartItem;
    }).toList();
    emit(newState);
  }

  void decrementQuantity(num itemId) {
    final newState = state.map((cartItem) {
      if (cartItem.item.id == itemId && cartItem.quantity > 1) {
        return cartItem.copyWith(quantity: cartItem.quantity - 1);
      }
      return cartItem;
    }).toList();
    emit(newState);
  }

  void removeItem(num itemId) {
    emit(state.where((item) => item.item.id != itemId).toList());
  }

  void clearCart() {
    emit([]);
  }

  double get totalPrice {
    return state.fold(0, (sum, item) => sum + ((item.item.price ?? 0) * item.quantity));
  }
}
