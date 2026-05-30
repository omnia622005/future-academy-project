class SectionEntity {
  final num? id;
  final String? englishName;
  final String? arabicName;
  final num? sort;
  final String? icon;
  final bool? isDefault;
  final num? numberOfItemsInMainPage;
  final List<SectionItemEntity>? items;

  SectionEntity({
    this.id,
    this.englishName,
    this.arabicName,
    this.sort,
    this.icon,
    this.isDefault,
    this.numberOfItemsInMainPage,
    this.items,
  });
}

class SectionItemEntity {
  final num? id;
  final String? partNo;
  final num? branchSalesPrice;
  final num? purchasePrice;
  final num? taxPercentage;
  final String? englishName;
  final String? arabicName;
  final num? quantity;
  final num? maxValueForSale;
  final String? parent;
  final bool? isInStock;
  final bool? isReserved;
  final bool? minesSell;
  final bool? isServic;
  final num? sectionId;
  final String? notes;
  final String? arabicDescription;
  final String? englishDescription;
  final String? imagePath;
  final num? okasionId;
  final num? priceInOkasion;
  final num? okasionDiscountPercentage;
  final num? itemRate;
  final num? itemQuantityInOkasion;
  final num? measurementUnitID;
  final String? measurementunitsArName;
  final String? measurementunitsEnName;
  final num? measurementFactor;

  SectionItemEntity({
    this.id,
    this.partNo,
    this.branchSalesPrice,
    this.purchasePrice,
    this.taxPercentage,
    this.englishName,
    this.arabicName,
    this.quantity,
    this.maxValueForSale,
    this.parent,
    this.isInStock,
    this.isReserved,
    this.minesSell,
    this.isServic,
    this.sectionId,
    this.notes,
    this.arabicDescription,
    this.englishDescription,
    this.imagePath,
    this.okasionId,
    this.priceInOkasion,
    this.okasionDiscountPercentage,
    this.itemRate,
    this.itemQuantityInOkasion,
    this.measurementUnitID,
    this.measurementunitsArName,
    this.measurementunitsEnName,
    this.measurementFactor,
  });
}
