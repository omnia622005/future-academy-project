import '../../domain/entities/branch_entity.dart';

class BranchModel extends BranchEntity {
  BranchModel({
    required super.id,
    super.englishName,
    super.arabicName,
    super.address,
    super.mobile,
    super.mainBranch,
    super.latitude,
    super.longitude,
    super.whatsApp,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      englishName: json['englishName'],
      arabicName: json['arabicName'],
      address: json['address'],
      mobile: json['mobile1'],
      mainBranch: json['mainBranch'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      whatsApp: json['whatsApp'],
    );
  }
}
