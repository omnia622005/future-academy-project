class CompanyModel {
  final int? companyId;
  final int? onlinBranchId;
  final int? onlinStorId;
  final String? companyEnName;
  final String? companyArName;
  final String? companyAddress;
  final String? companyTelephone1;
  final String? companyTelephone2;
  final String? companyFax;
  final String? companyMobile1;
  final String? companyMobile2;
  final String? companyWebsite;
  final String? companyEmail;
  final String? branchArName;
  final String? branchEnName;
  final String? storeArName;
  final String? storeEnName;
  final String? logo;
  final String? logoImage;
  final int? numberOfDeliveryDays;

  CompanyModel({
    this.companyId,
    this.onlinBranchId,
    this.onlinStorId,
    this.companyEnName,
    this.companyArName,
    this.companyAddress,
    this.companyTelephone1,
    this.companyTelephone2,
    this.companyFax,
    this.companyMobile1,
    this.companyMobile2,
    this.companyWebsite,
    this.companyEmail,
    this.branchArName,
    this.branchEnName,
    this.storeArName,
    this.storeEnName,
    this.logo,
    this.logoImage,
    this.numberOfDeliveryDays,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      companyId: json['companyId'],
      onlinBranchId: json['onlinBranchId'],
      onlinStorId: json['onlinStorId'],
      companyEnName: json['companyEnName'],
      companyArName: json['companyArName'],
      companyAddress: json['companyAddress'],
      companyTelephone1: json['companyTelephone1'],
      companyTelephone2: json['companyTelephone2'],
      companyFax: json['companyFax'],
      companyMobile1: json['companyMobile1'],
      companyMobile2: json['companyMobile2'],
      companyWebsite: json['companyWebsite'],
      companyEmail: json['companyEmail'],
      branchArName: json['branchArName'],
      branchEnName: json['branchEnName'],
      storeArName: json['storeArName'],
      storeEnName: json['storeEnName'],
      logo: json['logo'],
      logoImage: json['logoImage'],
      numberOfDeliveryDays: json['numberOfDeliveryDays'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'companyId': companyId,
      'onlinBranchId': onlinBranchId,
      'onlinStorId': onlinStorId,
      'companyEnName': companyEnName,
      'companyArName': companyArName,
      'companyAddress': companyAddress,
      'companyTelephone1': companyTelephone1,
      'companyTelephone2': companyTelephone2,
      'companyFax': companyFax,
      'companyMobile1': companyMobile1,
      'companyMobile2': companyMobile2,
      'companyWebsite': companyWebsite,
      'companyEmail': companyEmail,
      'branchArName': branchArName,
      'branchEnName': branchEnName,
      'storeArName': storeArName,
      'storeEnName': storeEnName,
      'logo': logo,
      'logoImage': logoImage,
      'numberOfDeliveryDays': numberOfDeliveryDays,
    };
  }
}
