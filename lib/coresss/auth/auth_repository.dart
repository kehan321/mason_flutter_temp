import 'package:dio/dio.dart';
import 'package:krp/coresss/storage/token_repository.dart';

class AuthRepository {
  final Dio dio;
  final TokenRepository tokenRepo;

  AuthRepository(this.dio, this.tokenRepo);

  Future<void> login(String email, String password) async {
    final response = await dio.post(
      '/login',
      data: {'email': email, 'password': password},
    );

    await tokenRepo.saveTokens(
      response.data['accessToken'],
      response.data['refreshToken'],
    );
  }
}
