
import '../../../../constant/endpoints.dart';
import '../../../../core/network/dio/handle_dio.dart';
import '../models/registration_model.dart';
import '../models/registration_request.dart';

class RegistrationRemoteDataSource {
  final DioClient dioClient;
  RegistrationRemoteDataSource({required this.dioClient});

  Future<RegistrationResponseModel> register(RegistrationParams params) async {
    try {
      final response = await dioClient.post(
        Endpoint.register,
        data: params.toJson(),
      );
      return RegistrationResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
