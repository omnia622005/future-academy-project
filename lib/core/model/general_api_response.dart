import 'dart:convert';

class GeneralApiResponse<T> {
  int? statusCode;
  T? data;
  String? message;

  GeneralApiResponse({this.statusCode, this.data, this.message});

  factory GeneralApiResponse.fromJson(Map<String, dynamic> json, T data) {
    return GeneralApiResponse(
        statusCode: json['statusCode'], message: json['message'], data: data);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = this.statusCode;
    data['message'] = this.message;
    try {
      data['data'] = jsonEncode(this.data);
    } catch (e) {
      print('catch parsing error : ${e.toString()}');
    }

    return data;
  }
}

// enum ApiStatus {
//   success,
//   Fail,
// }