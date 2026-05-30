
import 'package:either_dart/either.dart';
import 'package:second_project/sections/domain/repositories/sections_repository.dart';

import '../../../../core/model/general_api_response.dart';

import '../../../core/network/dio/error/failure_intite.dart';
import '../../../home/data/models/category_model.dart';



class CategoryUseCase {
SectionsRepository sectionsRepository;
  CategoryUseCase({required this.sectionsRepository});
  Future<Either<FailureEntity,GeneralApiResponse<List<CategoryModel>>>> call(){
    return sectionsRepository.getCategory();

  }

}


