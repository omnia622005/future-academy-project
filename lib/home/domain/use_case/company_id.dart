import 'package:either_dart/either.dart';

import '../../../core/model/general_api_response.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../data/models/company_model.dart';
import '../repositories/home_repository.dart';

class CompanyIdUseCase {
  HomeRepository homeRepository ;
  CompanyIdUseCase({required this.homeRepository});
  Future<Either<FailureEntity,GeneralApiResponse<CompanyModel>>> call(){
    return homeRepository.getCompanyId();

  }

}