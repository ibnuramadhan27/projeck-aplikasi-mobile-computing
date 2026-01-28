import 'package:dio/dio.dart';

class Api {
  static const String baseUrl = "https://ibnu.bersama.cloud/api-ibnu";
  static final Dio dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
}
