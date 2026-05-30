import 'package:either_dart/either.dart';

import '../../../core/model/general_api_response.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../../home/data/models/category_model.dart';

abstract class SectionsRepository {
  Future<Either<FailureEntity,GeneralApiResponse<List<CategoryModel>>>> getCategory();


}