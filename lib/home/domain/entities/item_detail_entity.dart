class ItemDetailEntity {
  final num? id;
  final String? arabicName;
  final String? englishName;
  final double? price;
  final String? arabicDescription;
  final String? englishDescription;
  final List<ItemImageEntity>? images;

  ItemDetailEntity({
    this.id,
    this.arabicName,
    this.englishName,
    this.price,
    this.arabicDescription,
    this.englishDescription,
    this.images,
  });
}

class ItemImageEntity {
  final String? imagePath;
  final bool? isDefault;

  ItemImageEntity({this.imagePath, this.isDefault});
}
