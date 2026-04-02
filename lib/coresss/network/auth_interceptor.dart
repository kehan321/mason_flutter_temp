import 'package:dio/dio.dart';
import 'package:krp/coresss/storage/token_repository.dart';

class AuthInterceptor extends Interceptor {
  final TokenRepository tokenRepo;

  AuthInterceptor(this.tokenRepo);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = tokenRepo.accessToken;

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
