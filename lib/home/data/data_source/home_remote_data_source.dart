import 'package:dio/dio.dart';
import '../../../../core/constant/endpoints.dart';
import '../../../../core/network/dio/handle_dio.dart';

class HomeRemoteDataSource {
  final DioClient dioClient;
  HomeRemoteDataSource({required this.dioClient});

  Future<Response> getHomeCategory() async {
    try {
      final Response response = await dioClient.get(Endpoint.homeCategory);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getHomePageSlade() async {
    try {
      final Response response = await dioClient.get(Endpoint.homePageSlade);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getCategory() async {
    try {
      final Response response = await dioClient.get(Endpoint.getCategory);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getItems(num sectionId) async {
    try {
      final Response response = await dioClient.get(
        Endpoint.getItem,
        queryParameters: {'sectionId': sectionId},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getItemDetails(num itemId) async {
    try {
      final Response response = await dioClient.post(
        Endpoint.getPrice,
        data: {
          'itemId': itemId,
          'onlinBranchID': 5,
          'onlinStorID': 5,
        }, 
        options: Options(
          contentType: Headers.jsonContentType,
        ),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<Response> getCompanyId() async {
    try {
      final Response response = await dioClient.get(
        Endpoint.company,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

}
