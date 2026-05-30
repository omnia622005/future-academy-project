import '../../domain/entities/item_entity.dart';
import '../../domain/entities/item_detail_entity.dart';

enum ItemStatus { initial, loading, success, error }

class ItemState {
  final ItemStatus status;
  final List<ItemEntity>? bookList;
  final ItemDetailEntity? bookDetails;
  final String? errorMessage;

  ItemState({
    this.status = ItemStatus.initial,
    this.bookList,
    this.bookDetails,
    this.errorMessage,
  });

  ItemState copyWith({
    ItemStatus? status,
    List<ItemEntity>? bookList,
    ItemDetailEntity? bookDetails,
    String? errorMessage,
  }) {
    return ItemState(
      status: status ?? this.status,
      bookList: bookList ?? this.bookList,
      bookDetails: bookDetails ?? this.bookDetails,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
