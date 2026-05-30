import '../../../home/domain/entities/category_entity.dart';

enum CategoryStatus { initial, loading, success, error }

class CategoryState {
  final CategoryStatus status;
  final List<CategoryEntity>? categoryList;
  final CategoryEntity? selectedCategory;
  final String? errorMessage;

  CategoryState({
    this.status = CategoryStatus.initial,
    this.categoryList,
    this.selectedCategory,
    this.errorMessage,
  });

  CategoryState copyWith({
    CategoryStatus? status,
    List<CategoryEntity>? categoryList,
    CategoryEntity? selectedCategory,
    String? errorMessage,
  }) {
    return CategoryState(
      status: status ?? this.status,
      categoryList: categoryList ?? this.categoryList,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
