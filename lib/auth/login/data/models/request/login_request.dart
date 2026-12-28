class LoginParameters {
  final String userName;
  final String password;
  final String deviceId;
  final String deviceIdentityfie;

  LoginParameters({
    required this.userName,
    required this.password,
    required this.deviceId,
    required this.deviceIdentityfie,
  });

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'password': password,
      'deviceId': deviceId,
      'deviceIdentityfie': deviceIdentityfie,
    };
  }
}
