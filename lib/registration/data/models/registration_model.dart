import '../../domain/entities/registration_entity.dart';

class RegistrationResponseModel extends RegistrationResponseEntity {
  const RegistrationResponseModel({
    super.data,
    super.statusCode,
    super.message,
  });

  factory RegistrationResponseModel.fromJson(Map<String, dynamic> json) {
    return RegistrationResponseModel(
      data: json['data'] != null ? RegistrationDataModel.fromJson(json['data']) : null,
      statusCode: json['statusCode'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': (data as RegistrationDataModel?)?.toJson(),
      'statusCode': statusCode,
      'message': message,
    };
  }
}

class RegistrationDataModel extends RegistrationDataEntity {
  const RegistrationDataModel({
    super.id,
    super.isSuccess,
    super.clinetCurrentBalance,
  });

  factory RegistrationDataModel.fromJson(Map<String, dynamic> json) {
    return RegistrationDataModel(
      id: json['id'],
      isSuccess: json['isSuccess'],
      clinetCurrentBalance: json['clinetCurrentBalance'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isSuccess': isSuccess,
      'clinetCurrentBalance': clinetCurrentBalance,
    };
  }
}
