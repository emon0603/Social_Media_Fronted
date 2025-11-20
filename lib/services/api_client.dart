import 'package:dio/dio.dart';
import '../constants.dart';

class ApiClient {
  late Dio dio;
  ApiClient({String? token}) {
    dio = Dio(BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: token != null ? {
        'Authorization': 'Bearer \$token',
        'Accept': 'application/json'
      } : {'Accept': 'application/json'},
    ));
  }
}
