import '../../../home/domain/entities/item_entity.dart';

class CartItem {
  final ItemEntity item;
  final int quantity;

  CartItem({required this.item, required this.quantity});

  double get totalPrice => (item.price ?? 0) * quantity;

  CartItem copyWith({
    ItemEntity? item,
    int? quantity,
  }) {
    return CartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}
