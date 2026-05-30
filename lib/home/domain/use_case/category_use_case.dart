
import 'package:either_dart/either.dart';

import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';

import '../../data/models/category_model.dart';

import '../repositories/home_repository.dart';

class CategoryUseCase {
  HomeRepository homeRepository ;
  CategoryUseCase({required this.homeRepository});
  Future<Either<FailureEntity,GeneralApiResponse<List<CategoryModel>>>> call(){
    return homeRepository.getCategory();

  }

}


