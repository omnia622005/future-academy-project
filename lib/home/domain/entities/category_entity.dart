class CategoryEntity {
  final num? id;
  final String? manualCode;
  final String? englishName;
  final String? arabicName;
  final String? notes;
  final String? imagePath;
  final List<ItemCategoryEntity>? itemCategory;

  CategoryEntity({
    this.id,
    this.manualCode,
    this.englishName,
    this.arabicName,
    this.notes,
    this.imagePath,
    this.itemCategory,
  });
}

class ItemCategoryEntity {
  final num? id;
  final String? englishName;
  final String? arabicName;
  final String? imagePath;

  ItemCategoryEntity({
    this.id,
    this.englishName,
    this.arabicName,
    this.imagePath,
  });
}
