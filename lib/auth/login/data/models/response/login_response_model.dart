import '../../../domain/entities/login_entity.dart';

class LoginResponseModel extends LoginResponseEntity {
  const LoginResponseModel({
    super.data,
    super.statusCode,
    super.message,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      data: json['data'] != null ? LoginDataModel.fromJson(json['data']) : null,
      statusCode: json['statusCode'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': (data as LoginDataModel?)?.toJson(),
      'statusCode': statusCode,
      'message': message,
    };
  }
}

class LoginDataModel extends LoginDataEntity {
  const LoginDataModel({
    super.userName,
    super.clinetID,
    super.token,
    super.needOtpVerfiy,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      userName: json['userName'],
      clinetID: json['clinetID'],
      token: json['token'],
      needOtpVerfiy: json['needOtpVerfiy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'clinetID': clinetID,
      'token': token,
      'needOtpVerfiy': needOtpVerfiy,
    };
  }
}
