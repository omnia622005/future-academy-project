

import 'package:either_dart/either.dart';
import 'package:second_project/core/model/general_api_response.dart';

import 'package:second_project/core/network/dio/error/failure_intite.dart';

import 'package:second_project/home/data/models/category_model.dart';
import 'package:second_project/sections/data/data_source/section_remote_ds.dart';

import '../../domain/repositories/sections_repository.dart';

class SectionsRepositoryImpl implements SectionsRepository {
  SectionRemoteDs sectionRemoteDs;
  SectionsRepositoryImpl({required this.sectionRemoteDs});
  @override
  Future<Either<FailureEntity, GeneralApiResponse<List<CategoryModel>>>> getCategory()async {

      try{
        final res=await sectionRemoteDs.getSection();
        if(res.statusCode==200){
          var apiResponse = GeneralApiResponse<List<CategoryModel>>.fromJson(
            res.data,
            (res.data["data"] == null
                ? []
                : res.data["data"] as List)
                .map((i) => CategoryModel.fromJson(i))
                .toList(),
          );
          return Right(apiResponse) ;
        }
        else{
          return  Left(ErrorResponse(res.data["message"]));
        }
      }
      catch(e){
        rethrow;

      }


    }

  }

