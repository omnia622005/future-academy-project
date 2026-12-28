class ForgetPasswordParameters {
  final String userName;
  final String password;
  final String otp;

  ForgetPasswordParameters({
    required this.userName,
    required this.password,
    required this.otp,
  });

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'password': password,
      'otp': otp,
    };
  }
}
