import 'package:second_project/constant/endpoints.dart';
import 'package:second_project/core/network/dio/handle_dio.dart';
import '../models/branch_model.dart';

class BranchesRemoteDataSource {
  final DioClient dioClient;

  BranchesRemoteDataSource({required this.dioClient});

  Future<List<BranchModel>> getBranches() async {
    final response = await dioClient.get(Endpoint.getBranches);
    final List<dynamic> data = response.data['data'];
    return data.map((json) => BranchModel.fromJson(json)).toList();
  }
}
