import '../../domain/entities/section_entity.dart';

class SectionModel extends SectionEntity {
  SectionModel({
    super.id,
    super.englishName,
    super.arabicName,
    super.sort,
    super.icon,
    super.isDefault,
    super.numberOfItemsInMainPage,
    super.items,
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      id: json['id'],
      englishName: json['englishName'],
      arabicName: json['arabicName'],
      sort: json['sort'],
      icon: json['icon'],
      isDefault: json['isDefault'],
      numberOfItemsInMainPage: json['numberOfItemsInMainPage'],
      items: json['items'] != null
          ? List<SectionItemModel>.from(
              json['items'].map((x) => SectionItemModel.fromJson(x)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'englishName': englishName,
      'arabicName': arabicName,
      'sort': sort,
      'icon': icon,
      'isDefault': isDefault,
      'numberOfItemsInMainPage': numberOfItemsInMainPage,
      'items': items?.map((x) => (x as SectionItemModel).toJson()).toList(),
    };
  }
}

class SectionItemModel extends SectionItemEntity {
  SectionItemModel({
    super.id,
    super.partNo,
    super.branchSalesPrice,
    super.purchasePrice,
    super.taxPercentage,
    super.englishName,
    super.arabicName,
    super.quantity,
    super.maxValueForSale,
    super.parent,
    super.isInStock,
    super.isReserved,
    super.minesSell,
    super.isServic,
    super.sectionId,
    super.notes,
    super.arabicDescription,
    super.englishDescription,
    super.imagePath,
    super.okasionId,
    super.priceInOkasion,
    super.okasionDiscountPercentage,
    super.itemRate,
    super.itemQuantityInOkasion,
    super.measurementUnitID,
    super.measurementunitsArName,
    super.measurementunitsEnName,
    super.measurementFactor,
  });

  factory SectionItemModel.fromJson(Map<String, dynamic> json) {
    return SectionItemModel(
      id: json['id'],
      partNo: json['partNo'],
      branchSalesPrice: json['branchSalesPrice'],
      purchasePrice: json['purchasePrice'],
      taxPercentage: json['taxPercentage'],
      englishName: json['englishName'],
      arabicName: json['arabicName'],
      quantity: json['quantity'],
      maxValueForSale: json['maxValueForSale'],
      parent: json['parent'],
      isInStock: json['isInStock'],
      isReserved: json['isReserved'],
      minesSell: json['minesSell'],
      isServic: json['isServic'],
      sectionId: json['sectionId'],
      notes: json['notes'],
      arabicDescription: json['arabicDescription'],
      englishDescription: json['englishDescription'],
      imagePath: json['imagePath'],
      okasionId: json['okasionId'],
      priceInOkasion: json['priceInOkasion'],
      okasionDiscountPercentage: json['okasionDiscountPercentage'],
      itemRate: json['itemRate'],
      itemQuantityInOkasion: json['itemQuantityInOkasion'],
      measurementUnitID: json['measurementUnitID'],
      measurementunitsArName: json['measurementunitsArName'],
      measurementunitsEnName: json['measurementunitsEnName'],
      measurementFactor: json['measurementFactor'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'partNo': partNo,
      'branchSalesPrice': branchSalesPrice,
      'purchasePrice': purchasePrice,
      'taxPercentage': taxPercentage,
      'englishName': englishName,
      'arabicName': arabicName,
      'quantity': quantity,
      'maxValueForSale': maxValueForSale,
      'parent': parent,
      'isInStock': isInStock,
      'isReserved': isReserved,
      'minesSell': minesSell,
      'isServic': isServic,
      'sectionId': sectionId,
      'notes': notes,
      'arabicDescription': arabicDescription,
      'englishDescription': englishDescription,
      'imagePath': imagePath,
      'okasionId': okasionId,
      'priceInOkasion': priceInOkasion,
      'okasionDiscountPercentage': okasionDiscountPercentage,
      'itemRate': itemRate,
      'itemQuantityInOkasion': itemQuantityInOkasion,
      'measurementUnitID': measurementUnitID,
      'measurementunitsArName': measurementunitsArName,
      'measurementunitsEnName': measurementunitsEnName,
      'measurementFactor': measurementFactor,
    };
  }
}
