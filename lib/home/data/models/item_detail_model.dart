import '../../domain/entities/item_detail_entity.dart';

class ItemDetailModel extends ItemDetailEntity {
  ItemDetailModel({
    super.id,
    super.arabicName,
    super.englishName,
    super.price,
    super.arabicDescription,
    super.englishDescription,
    super.images,
  });

  factory ItemDetailModel.fromJson(Map<String, dynamic> json) {
    return ItemDetailModel(
      id: json['id'],
      arabicName: json['arabicName'] ?? json['englishName'] ?? "",
      englishName: json['englishName'] ?? "",
      price: (json['branchSalesPrice'] as num?)?.toDouble() ?? 0.0,
      arabicDescription: json['arabicDescription'] ?? "",
      englishDescription: json['englishDescription'] ?? "",
      images: (json['itemImages'] as List?)
          ?.map((e) => ItemImageModel.fromJson(e))
          .toList() ?? [],
    );
  }
}

class ItemImageModel extends ItemImageEntity {
  ItemImageModel({super.imagePath, super.isDefault});

  factory ItemImageModel.fromJson(Map<String, dynamic> json) {
    return ItemImageModel(
      imagePath: json['imagePath'] ?? "",
      isDefault: json['isDefault'] ?? false,
    );
  }
}
