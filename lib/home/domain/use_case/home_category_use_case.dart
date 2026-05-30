import 'package:either_dart/either.dart';

import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/section_model.dart';
import '../repositories/home_repository.dart';

class HomeCategoryUseCase{
  HomeRepository? homeRepository ;
  HomeCategoryUseCase({this.homeRepository});
  Future<Either<FailureEntity,GeneralApiResponse<List<SectionModel>>>> call(){
    return homeRepository!.getHomeCategory();

  }
}