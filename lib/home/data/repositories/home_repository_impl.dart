import 'package:either_dart/either.dart';
import 'dart:developer';
import 'package:flutter/foundation.dart';

import '../../../core/model/general_api_response.dart';
import '../../../core/network/dio/error/failure_intite.dart';
import '../../domain/entities/item_entity.dart';
import '../../domain/entities/item_detail_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../data_source/home_remote_data_source.dart';
import '../models/category_model.dart';
import '../models/company_model.dart';
import '../models/home_slider_model.dart';
import '../models/item_model.dart';
import '../models/item_detail_model.dart';
import '../models/section_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource homeRemoteDataSource;
  HomeRepositoryImpl({required this.homeRemoteDataSource});

  @override
  Future<Either<FailureEntity, GeneralApiResponse<List<CategoryModel>>>> getCategory() async {
    try {
      final res = await homeRemoteDataSource.getCategory();
      if (res.statusCode == 200 && res.data != null) {
        final List<dynamic> dataList = res.data["data"] is List ? res.data["data"] : [];
        var apiResponse = GeneralApiResponse<List<CategoryModel>>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: dataList.map((i) => CategoryModel.fromJson(i)).toList(),
        );
        return Right(apiResponse);
      }
      return Left(ErrorResponse(res.data?["message"] ?? "Error"));
    } catch (e) {
      log("Error in getCategory: $e");
      return Left(ExceptionCatcher());
    }
  }

  @override
  Future<Either<FailureEntity, GeneralApiResponse<List<HomeSliderModel>>>> getHomeSlider() async {
    try {
      final res = await homeRemoteDataSource.getHomePageSlade();
      if (res.statusCode == 200 && res.data != null) {
        final List<dynamic> dataList = res.data["data"] is List ? res.data["data"] : [];
        var apiResponse = GeneralApiResponse<List<HomeSliderModel>>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: dataList.map((i) => HomeSliderModel.fromJson(i)).toList(),
        );
        return Right(apiResponse);
      }
      return Left(ErrorResponse(res.data?["message"] ?? "Error"));
    } catch (e) {
      return Left(ExceptionCatcher());
    }
  }

  @override
  Future<Either<FailureEntity, GeneralApiResponse<List<SectionModel>>>> getHomeCategory() async {
    try {
      final res = await homeRemoteDataSource.getHomeCategory();
      if (res.statusCode == 200 && res.data != null) {
        final List<dynamic> dataList = res.data["data"] is List ? res.data["data"] : [];
        var apiResponse = GeneralApiResponse<List<SectionModel>>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: dataList.map((i) => SectionModel.fromJson(i)).toList(),
        );
        return Right(apiResponse);
      }
      return Left(ErrorResponse(res.data?["message"] ?? "Error"));
    } catch (e) {
      return Left(ExceptionCatcher());
    }
  }

  @override
  Future<Either<FailureEntity, GeneralApiResponse<List<ItemEntity>>>> getItems(num sectionId) async {
    try {
      final res = await homeRemoteDataSource.getItems(sectionId);
      if (res.statusCode == 200 && res.data != null) {
        final dynamic dataField = res.data["data"];
        List<ItemEntity> itemsList = [];
        if (dataField is Map && dataField["result"] is List) {
          itemsList = (dataField["result"] as List).map((i) => ItemModel.fromJson(i)).toList();
        } else if (dataField is List) {
          itemsList = dataField.map((i) => ItemModel.fromJson(i)).toList();
        }
        return Right(GeneralApiResponse<List<ItemEntity>>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: itemsList,
        ));
      }
      return Left(ErrorResponse(res.data?["message"] ?? "Error"));
    } catch (e) {
      return Left(ExceptionCatcher());
    }
  }

  @override
  Future<Either<FailureEntity, GeneralApiResponse<ItemDetailEntity>>> getItemDetails(num itemId) async {
    try {
      final res = await homeRemoteDataSource.getItemDetails(itemId);
      if (res.statusCode == 200 && res.data != null) {
        final dynamic detailJson = res.data["data"] ?? res.data;
        if (detailJson == null) return Left(ErrorResponse("لا توجد تفاصيل متاحة"));
        
        return Right(GeneralApiResponse<ItemDetailEntity>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: ItemDetailModel.fromJson(detailJson),
        ));
      }
      return Left(ErrorResponse(res.data?["message"] ?? "حدث خطأ في جلب تفاصيل الكتاب"));
    } catch (e, stack) {
      debugPrint("Parsing Error in getItemDetails: $e \n $stack");
      return Left(ExceptionCatcher());
    }
  }

  Future<Either<FailureEntity, GeneralApiResponse<CompanyModel>>> getCompanyId() async {
    try {
      final res = await homeRemoteDataSource.getCompanyId();
      if (res.statusCode == 200 && res.data != null) {
        final dynamic detailJson = res.data["data"] ?? res.data;

        var apiResponse = GeneralApiResponse<CompanyModel>(
          statusCode: res.data["statusCode"] ?? 200,
          message: res.data["message"],
          data: CompanyModel.fromJson(detailJson),
        );
        return Right(apiResponse);
      }
      return Left(ErrorResponse(res.data?["message"] ?? "Error"));
    } catch (e) {
      log("Error in getCompanyId: $e");
      return Left(ExceptionCatcher());
    }
  }
}
