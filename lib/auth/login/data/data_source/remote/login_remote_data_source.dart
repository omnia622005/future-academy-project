import '../../../../../core/constant/endpoints.dart';
import '../../../../../core/network/dio/handle_dio.dart';
import '../../models/request/forget_password_request.dart';
import '../../models/request/login_request.dart';
import '../../models/response/login_response_model.dart';

class LoginRemoteDataSource {
  final DioClient dioClient;
  LoginRemoteDataSource({required this.dioClient});

  Future<LoginResponseModel> login(LoginParameters params) async {
    try {
      final response = await dioClient.post(
        Endpoint.login,
        data: params.toJson(),
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponseModel> removeAccount() async {
    try {
      final response = await dioClient.post(
        Endpoint.removeAccount,
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }


  Future<LoginResponseModel> sendOtp(String userName) async {
    try {
      final response = await dioClient.post(
        Endpoint.resetPassword, 
        data: {
          'userName': userName,
        },
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponseModel> forgetPassword(ForgetPasswordParameters params) async {
    try {
      final response = await dioClient.post(
        Endpoint.forgetPassword,
        data: params.toJson(),
      );
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
