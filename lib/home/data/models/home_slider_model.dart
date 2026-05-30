import '../../domain/entities/home_slider_entity.dart';

class HomeSliderModel extends HomeSliderEntity {
  HomeSliderModel({
    super.id,
    super.arabicDescription,
    super.englishDescription,
    super.imagePath,
    super.notes,
  });

  factory HomeSliderModel.fromJson(Map<String, dynamic> json) {
    return HomeSliderModel(
      id: json['id'],
      arabicDescription: json['arabicDescription'],
      englishDescription: json['englishDescription'],
      imagePath: json['imagePath'],
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'arabicDescription': arabicDescription,
      'englishDescription': englishDescription,
      'imagePath': imagePath,
      'notes': notes,
    };
  }
}
