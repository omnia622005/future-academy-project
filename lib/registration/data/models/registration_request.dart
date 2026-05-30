class RegistrationParams {
  final String name;
  final String mobile;
  final String email;
  final String password;
  final  String  deviceId;
 final String deviceIdentityfie;
 final num companyID;
 final String branchID;

  RegistrationParams({
    required this.name,
    required this.mobile,
    required this.email,
    required this.password,
    required this.deviceId,
    required this.deviceIdentityfie,
    required this.companyID,
    required this.branchID
  });

  Map<String, dynamic> toJson() => {
    "clientName": name,
    "password": password,
    "mobileNumber": mobile,
    "email": email,
    "deviceId": deviceId,
    "deviceIdentityfie": deviceIdentityfie,
    "companyID": companyID,
    "branchID": branchID
  };
}