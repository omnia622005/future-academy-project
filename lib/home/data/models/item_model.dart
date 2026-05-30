import '../../domain/entities/item_entity.dart';

class ItemModel extends ItemEntity {
  ItemModel({
    super.id,
    super.arabicName,
    super.englishName,
    super.price,
    super.imagePath,
    super.arabicDescription,
    super.englishDescription,
    super.sectionId,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      id: json['id'],
      arabicName: json['arabicName'],
      englishName: json['englishName'],
      price: (json['branchSalesPrice'] as num?)?.toDouble(),
      imagePath: json['imagePath'],
      arabicDescription: json['arabicDescription'],
      englishDescription: json['englishDescription'],
      sectionId: json['sectionId'],
    );
  }
}
