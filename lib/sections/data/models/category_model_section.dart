

import '../../domain/entities/category_entity_section.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel({
    super.id,
    super.manualCode,
    super.englishName,
    super.arabicName,
    super.notes,
    super.imagePath,
    super.itemCategory,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      manualCode: json['manualCode'],
      englishName: json['englishName'],
      arabicName: json['arabicName'],
      notes: json['notes'],
      imagePath: json['imagePath'],
      itemCategory: json['itemCategory'] != null
          ? List<ItemCategoryModel>.from(
              json['itemCategory'].map((x) => ItemCategoryModel.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'manualCode': manualCode,
      'englishName': englishName,
      'arabicName': arabicName,
      'notes': notes,
      'imagePath': imagePath,
      'itemCategory': itemCategory
          ?.map((x) => (x as ItemCategoryModel).toJson())
          .toList(),
    };
  }
}

class ItemCategoryModel extends ItemCategoryEntity {
  ItemCategoryModel({
    super.id,
    super.englishName,
    super.arabicName,
    super.imagePath,
  });

  factory ItemCategoryModel.fromJson(Map<String, dynamic> json) {
    return ItemCategoryModel(
      id: json['id'],
      englishName: json['englishName'],
      arabicName: json['arabicName'],
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'englishName': englishName,
      'arabicName': arabicName,
      'imagePath': imagePath,
    };
  }
}
