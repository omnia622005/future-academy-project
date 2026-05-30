import 'package:either_dart/either.dart';

import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/category_model.dart';
import '../../data/models/company_model.dart';
import '../../data/models/home_slider_model.dart';
import '../../data/models/section_model.dart';
import '../entities/item_entity.dart';
import '../entities/item_detail_entity.dart';


abstract class HomeRepository {
  Future<Either<FailureEntity, GeneralApiResponse<List<CategoryModel>>>> getCategory();
  Future<Either<FailureEntity, GeneralApiResponse<List<HomeSliderModel>>>> getHomeSlider();
  Future<Either<FailureEntity, GeneralApiResponse<List<SectionModel>>>> getHomeCategory();
  Future<Either<FailureEntity, GeneralApiResponse<List<ItemEntity>>>> getItems(num sectionId);
  Future<Either<FailureEntity, GeneralApiResponse<ItemDetailEntity>>> getItemDetails(num itemId);
  Future<Either<FailureEntity, GeneralApiResponse<CompanyModel>>> getCompanyId() ;
}
