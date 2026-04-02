import 'package:dio/dio.dart';
import 'package:krp/coresss/network/auth_interceptor.dart';
import 'package:krp/coresss/storage/token_repository.dart';

class DioClient {
  late Dio dio;

  DioClient(TokenRepository tokenRepo) {
    dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

    dio.interceptors.add(AuthInterceptor(tokenRepo));
  }
}
