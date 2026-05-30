import 'package:dio/dio.dart';

import '../../../constant/endpoints.dart';
import '../../../core/network/dio/handle_dio.dart';

class SectionRemoteDs {
  final DioClient dioClient;
  SectionRemoteDs({required this.dioClient});
Future<Response> getSection() async {
    try {
      final Response response = await dioClient.get(Endpoint.getCategory);
      return response;
  }

    catch (e) {
      rethrow;
    }
  }
}

