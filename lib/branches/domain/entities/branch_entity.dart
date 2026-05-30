class BranchEntity {
  final int id;
  final String? englishName;
  final String? arabicName;
  final String? address;
  final String? mobile;
  final bool? mainBranch;
  final double? latitude;
  final double? longitude;
  final String? whatsApp;

  BranchEntity({
    required this.id,
    this.englishName,
    this.arabicName,
    this.address,
    this.mobile,
    this.mainBranch,
    this.latitude,
    this.longitude,
    this.whatsApp,
  });
}
