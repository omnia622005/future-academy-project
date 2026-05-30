import 'package:either_dart/either.dart';

import '../../../../core/model/general_api_response.dart';
import '../../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/home_slider_model.dart';
import '../repositories/home_repository.dart';

class HomeSliderUseCase{
  HomeRepository? homeRepository ;
  HomeSliderUseCase({this.homeRepository});
  Future<Either<FailureEntity, GeneralApiResponse<List<HomeSliderModel>>>> call(){
    return homeRepository!.getHomeSlider();
  }}