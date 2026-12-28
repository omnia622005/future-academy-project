class LoginResponseEntity {
  final LoginDataEntity? data;
  final int? statusCode;
  final String? message;

  const LoginResponseEntity({
    this.data,
    this.statusCode,
    this.message,
  });

  List<Object?> get props => [data, statusCode, message];
}

class LoginDataEntity  {
  final String? userName;
  final int? clinetID;
  final String? token;
  final bool? needOtpVerfiy;

  const LoginDataEntity({
    this.userName,
    this.clinetID,
    this.token,
    this.needOtpVerfiy,
  });

  List<Object?> get props => [userName, clinetID, token, needOtpVerfiy];
}
