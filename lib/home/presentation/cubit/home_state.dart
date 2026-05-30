
import 'package:second_project/home/data/models/company_model.dart';

import '../../domain/entities/category_entity.dart';
import '../../domain/entities/home_slider_entity.dart';
import '../../domain/entities/section_entity.dart';

enum HomeStatus { initial, loading, success, error }

class HomeState {
  final HomeStatus sliderStatus;
  final HomeStatus categoryStatus;
  final HomeStatus sectionsStatus;
  final HomeStatus companyStatus;


  
  final List<HomeSliderEntity>? sliderList;
  final List<CategoryEntity>? categoryList;
  final List<SectionEntity>? sectionsList;
  final CompanyModel? companyData;


  final String? errorMessage;

  HomeState({
    this.sliderStatus = HomeStatus.initial,
    this.categoryStatus = HomeStatus.initial,
    this.sectionsStatus = HomeStatus.initial,
    this.companyStatus = HomeStatus.initial,

    this.sliderList,
    this.categoryList,
    this.sectionsList,
    this.errorMessage,
    this.companyData,
  });

  HomeState copyWith({
    HomeStatus? sliderStatus,
    HomeStatus? categoryStatus,
    HomeStatus? sectionsStatus,
    HomeStatus? companyStatus,
    List<HomeSliderEntity>? sliderList,
    List<CategoryEntity>? categoryList,
    List<SectionEntity>? sectionsList,
   CompanyModel? companyData,
    String? errorMessage,
  }) {
    return HomeState(
      sliderStatus: sliderStatus ?? this.sliderStatus,
      categoryStatus: categoryStatus ?? this.categoryStatus,
      sectionsStatus: sectionsStatus ?? this.sectionsStatus,
      companyStatus: companyStatus ?? this.companyStatus,
      companyData: companyData ?? this.companyData,
      sliderList: sliderList ?? this.sliderList,
      categoryList: categoryList ?? this.categoryList,
      sectionsList: sectionsList ?? this.sectionsList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
