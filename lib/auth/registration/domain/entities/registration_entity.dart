class RegistrationResponseEntity {
  final RegistrationDataEntity? data;
  final int? statusCode;
  final String? message;

  const RegistrationResponseEntity({
    this.data,
    this.statusCode,
    this.message,
  });
}

class RegistrationDataEntity {
  final int? id;
  final bool? isSuccess;
  final num? clinetCurrentBalance;

  const RegistrationDataEntity({
    this.id,
    this.isSuccess,
    this.clinetCurrentBalance,
  });
}
